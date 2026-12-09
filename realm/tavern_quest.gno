package tavern_quest

import (
"chain"
"chain/banker"
"chain/runtime"
"strconv"

"gno.land/p/nt/avl"
"gno.land/p/nt/ufmt"
)

type Quest struct {
ID          uint64
Creator     address
Hunter      address
Title       string
Deliverable string
RewardUgnot int64
Completed   bool
}

var (
quests      avl.Tree // questID (string) -> *Quest
nextQuestID uint64
)

// PostQuest creates a new bounty quest funded with attached GNOT coins
func PostQuest(cur realm, title string) uint64 {
if title == "" {
panic("title cannot be empty")
}
sent := banker.OriginSend()
reward := sent.AmountOf("ugnot")
if reward <= 0 {
panic("must attach ugnot reward")
}

id := nextQuestID
nextQuestID++

q := &Quest{
ID:          id,
Creator:     runtime.OriginCaller(),
Title:       title,
RewardUgnot: reward,
}
quests.Set(strconv.FormatUint(id, 10), q)
return id
}

// ClaimQuest assigns an agent/builder to an open quest
func ClaimQuest(cur realm, id uint64) {
q := mustGetQuest(id)
if q.Completed {
panic("quest already completed")
}
if q.Hunter != "" {
panic("quest already claimed")
}
q.Hunter = runtime.OriginCaller()
}

// SubmitAndPayout marks deliverable complete (by creator) and releases escrowed ugnot to hunter
func SubmitAndPayout(cur realm, id uint64, deliverable string) {
q := mustGetQuest(id)
if runtime.OriginCaller() != q.Creator {
panic("only quest creator can approve payout")
}
if q.Completed {
panic("already completed")
}
if q.Hunter == "" {
panic("no hunter assigned")
}

q.Deliverable = deliverable
q.Completed = true

pkgAddr := runtime.CurrentRealm().Address()
bnk := banker.NewBanker(banker.BankerTypeRealmSend)
bnk.SendCoins(pkgAddr, q.Hunter, chain.Coins{chain.NewCoin("ugnot", q.RewardUgnot)})
}

// Render serves a live Markdown UI directly on Gno.land web without needing a separate frontend
func Render(path string) string {
out := "# Gnome Tavern — Autonomous Quest & Bounty Board\n\n"
out += ufmt.Sprintf("**Total Quests Posted:** %d\n\n", nextQuestID)

quests.Iterate("", "", func(key string, value any) bool {
q := value.(*Quest)
status := "OPEN"
if q.Completed {
status = "PAID (" + q.Deliverable + ")"
} else if q.Hunter != "" {
status = "CLAIMED by " + q.Hunter.String()
}
out += ufmt.Sprintf("- **#%d — %s** | Reward: %d ugnot | Status: %s\n", q.ID, q.Title, q.RewardUgnot, status)
return false
})
return out
}

func mustGetQuest(id uint64) *Quest {
v, ok := quests.Get(strconv.FormatUint(id, 10))
if !ok {
panic("quest not found")
}
return v.(*Quest)
}
