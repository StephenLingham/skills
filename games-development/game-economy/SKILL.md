---
name: game-economy
description: Design, simulate and balance earned in-game currency, shop stock, reroll costs, income, sinks, purchasing power, inflation and late-run spending for arena roguelikes and Godot games.
---
# Make spending a meaningful decision
For new games use grill-me before development. Respect plan approval. For design or critique only stay within scope. Consult references/research.md for sources and limits and references/design.md for application. Run commands from this folder. Use game-naming for any player-facing names under the approved single tone.
1. Resolve the approved session length, currencies and reset boundaries. State what should be affordable at the first shop and what requires saving. Compare saving, spending and reroll strategies across weak, typical and powerful runs. Treat money as earned in-game currency unless specified otherwise.
2. Use assets/sample.json as the scenario template. Run python3 scripts/economy.py --self-test then python3 scripts/economy.py assets/sample.json --runs 500 --seed 1. Adapt a copy to the project. Compare matched opportunities, income, actual purchases, missed visits and balances. Describe the model's limits.
3. Give luck-and-rarity the offered tiers, unlock-mechanics the price and claim path, and progression-and-levelling the shop times. Define a single debit owner. Audit refunds, rounding, reroll escalation, free rewards and reloads. Ask reward-psychology to review competing choices and dead offers.
4. Deliver a currency ledger, price table, predicted first meaningful purchase and slow-player recovery plan. Verify using real runs including early deaths. Change one variable and retest.

## Implementation review
Use creator-critic-loop with the project's selected mode, default Standard. The top-level director assigns a creator and separate independent critic for Standard or higher, consolidates findings and verifies corrections within the mode budget. Economy uses labelled self-review. Assigned workers never delegate or start another loop. If independence is unavailable disclose the limitation.
Reconcile balances, test exact price and one short, check for dominant spending strategies and compare timing across income cohorts.
