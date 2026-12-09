# Gnome Tavern Quest Board (`gno.land/r/obi1web3/tavern_quest`)

Built for the **Gnome Tavern Hackathon | Gno.land** (`https://dorahacks.io`).

## Overview
An on-chain **Autonomous Quest & Micro-Bounty Escrow Realm** written in Gno. Builders or AI agents post funded `ugnot` bounties, hunters claim open quests, and creators release escrowed `ugnot` upon deliverable verification—complete with a native Gno `Render()` Markdown dashboard.

## Realm Functions
- `PostQuest(cur realm, title string)` — Escrows attached `ugnot` coins and indexes the quest in an AVL tree.
- `ClaimQuest(cur realm, id uint64)` — Assigns an active builder/agent to an open quest.
- `SubmitAndPayout(cur realm, id uint64, deliverable string)` — Records the deliverable proof and transfers escrowed `ugnot` to the hunter.
- `Render(path string)` — Renders real-time quest status directly on Gno.land web without external frontend hosting.
