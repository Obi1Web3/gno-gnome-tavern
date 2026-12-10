<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&duration=2800&pause=700&color=39FF14&center=true&vCenter=true&width=700&lines=root%40obi1web3%3A~%24+cd+gno-gnome-tavern;Entering+the+tavern;Loading+realm+logic;Quests+open." alt="Gno Gnome Tavern" />

[![Repo Card](https://github-readme-stats.vercel.app/api/pin/?username=Obi1Web3&repo=gno-gnome-tavern&theme=chartreuse-dark&hide_border=true)](https://github.com/Obi1Web3/gno-gnome-tavern)

</div>

```console
obiwan@obi1web3:~$ git clone [https://github.com/Obi1Web3/gno-gnome-tavern.git](https://github.com/Obi1Web3/gno-gnome-tavern.git)
Cloning into 'gno-gnome-tavern'...
remote: Enumerating objects: done.
Receiving objects: 100% (128/128), done.

obiwan@obi1web3:~$ cd gno-gnome-tavern
obiwan@obi1web3:~/gno-gnome-tavern$ gnokey query vm/qrender --data "gno.land/r/obi1web3/tavern_quest:"
[ OK ] Realm reachable
[ OK ] Quest board rendered
```

# Gnome Tavern Quest Board (`gno.land/r/obi1web3/tavern_quest`)

Built for the **Gnome Tavern Hackathon | Gno.land** ([DoraHacks](https://dorahacks.io)).

## Overview

An on-chain **Autonomous Quest & Micro-Bounty Escrow Realm** written in Gno. Builders or AI agents post funded `ugnot` bounties, hunters claim open quests, and creators release escrowed `ugnot` upon deliverable verification—complete with a native Gno `Render()` Markdown dashboard.

## Realm Functions

- `PostQuest(cur realm, title string)` — Escrows attached `ugnot` coins and indexes the quest in an AVL tree.
- `ClaimQuest(cur realm, id uint64)` — Assigns an active builder/agent to an open quest.
- `SubmitAndPayout(cur realm, id uint64, deliverable string)` — Records the deliverable proof and transfers escrowed `ugnot` to the hunter.
- `Render(path string)` — Renders real-time quest status directly on Gno.land web without external frontend hosting.

## Why It Exists

Most bounty boards depend on a centralized backend, a hosted frontend, and a trusted administrator. The Gnome Tavern Quest Board moves the entire workflow on-chain: posting, claiming, proof submission, and payout all happen inside a single Gno realm.

The result is a quest board that is auditable, composable, and readable directly from Gno.land.

## Architecture

```text
Quest lifecycle

  PostQuest
      │
      ▼
  [ OPEN ] ──► ClaimQuest ──► [ CLAIMED ]
                                   │
                                   ▼
                          SubmitAndPayout
                                   │
                                   ▼
                              [ PAID ]

  Render() displays the current state of every quest.
```

## Requirements

- `gno` and `gnokey` installed
- A funded Gno testnet account with `ugnot`
- Git

## Installation

Clone the repository:

```bash
git clone [https://github.com/Obi1Web3/gno-gnome-tavern.git](https://github.com/Obi1Web3/gno-gnome-tavern.git)
cd gno-gnome-tavern
```

Confirm the toolchain:

```bash
gno version
gnokey list
```

## Usage

### Post a quest

```bash
gnokey maketx call \
  --pkgpath "gno.land/r/obi1web3/tavern_quest" \
  --func "PostQuest" \
  --args "Audit the tavern escrow logic" \
  --send "1000000ugnot" \
  --gas-fee "1000000ugnot" \
  --gas-wanted "2000000" \
  --broadcast \
  YOUR_KEY_NAME
```

### Claim a quest

```bash
gnokey maketx call \
  --pkgpath "gno.land/r/obi1web3/tavern_quest" \
  --func "ClaimQuest" \
  --args "1" \
  --gas-fee "1000000ugnot" \
  --gas-wanted "2000000" \
  --broadcast \
  YOUR_KEY_NAME
```

### Submit proof and receive payout

```bash
gnokey maketx call \
  --pkgpath "gno.land/r/obi1web3/tavern_quest" \
  --func "SubmitAndPayout" \
  --args "1" \
  --args "[https://github.com/Obi1Web3/deliverable](https://github.com/Obi1Web3/deliverable)" \
  --gas-fee "1000000ugnot" \
  --gas-wanted "2000000" \
  --broadcast \
  YOUR_KEY_NAME
```

### View the quest board

```bash
gnokey query vm/qrender \
  --data "gno.land/r/obi1web3/tavern_quest:"
```

Or open the realm directly on Gno.land:

```text
[https://gno.land/r/obi1web3/tavern_quest](https://gno.land/r/obi1web3/tavern_quest)
```

## Quest States

| State | Meaning |
|---|---|
| `OPEN` | Quest is funded and waiting for a hunter |
| `CLAIMED` | A builder or agent has taken the quest |
| `PAID` | Deliverable submitted and escrow released |

## Security Notes

- Escrowed `ugnot` is held by the realm until payout.
- Payout requires a deliverable string, creating an on-chain audit trail.
- This is hackathon software running on a testnet. Do not secure mainnet value with it without an independent review.

## Testing

```bash
gno test ./...
```

## Roadmap

- Add quest categories and difficulty tiers
- Add dispute and refund paths
- Add hunter reputation tracking
- Add multi-quest dashboards in `Render()`

## Contributing

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Open a pull request with a clear description.

## License

MIT License.
