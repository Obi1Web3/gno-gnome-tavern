package tavern_quest

import (
"chain"
"strings"
"testing"

"gno.land/p/nt/testutils"
)

func TestQuestLifecycle(t *testing.T) {
creator := testutils.TestAddress("creator")
hunter := testutils.TestAddress("hunter")

testing.SetOriginCaller(creator)
testing.SetOriginSend(chain.Coins{chain.NewCoin("ugnot", 5000000)})
id := PostQuest(cross, "Build Gno MCP Adapter")
if id != 0 {
t.Fatalf("expected quest id 0, got %d", id)
}

testing.SetOriginCaller(hunter)
ClaimQuest(cross, 0)

testing.SetOriginCaller(creator)
SubmitAndPayout(cross, 0, "https://github.com")

rendered := Render("")
if !strings.Contains(rendered, "PAID (https://github.com)") {
t.Fatalf("expected PAID status in render output, got:\n%s", rendered)
}
}
