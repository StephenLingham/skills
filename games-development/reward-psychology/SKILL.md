---
name: reward-psychology
description: Design and evaluate reward pacing, anticipation, discovery, intrinsic motivation, player agency and perceived fairness in games. Audit upgrade choices, long droughts and excessive interruption.
---
# Make rewards understandable and satisfying
For new games use grill-me before development. Respect plan approval. For design or critique only stay within scope. Consult references/research.md for sources and limits and references/design.md for application. Run commands from this folder. Use game-naming for any player-facing names under the approved single tone.
1. Identify the intended player experience and which action earned the reward. Map discovery, anticipation, reveal, decision and visible consequence. Distinguish inherent enjoyment, mastery, experiment, surprise and external incentives. Avoid coercive retention, misleading odds, artificial urgency or loss penalties for taking breaks.
2. Run python3 scripts/rewards.py --self-test and python3 scripts/rewards.py assets/sample.csv. Adapt a copy to the project. Compare opening, peak and ending for gaps and clusters. Include the start and end of exposure, deaths and skipped rewards. A logged menu cannot establish agency or enjoyment.
3. Compare one change such as offering a known upgrade versus a choice between two different tradeoffs. Preserve expected power where possible. Ask players what they expected, what changed and what they would choose next. Capture dissent and neutral responses. No inference about dopamine or mental states from click counts.
4. Deliver a timeline, hypotheses, accessible feedback plan and human playtest questions. Hand probability changes to luck-and-rarity, prices to game-economy and level timing to progression-and-levelling. Keep rewards voluntary and players informed.

## Implementation review
Use creator-critic-loop with the project's selected mode, default Standard. The top-level director assigns a creator and separate independent critic for Standard or higher, consolidates findings and verifies corrections within the mode budget. Economy uses labelled self-review. Assigned workers never delegate or start another loop. If independence is unavailable disclose the limitation.
Inspect eligibility, false choices, low-roll recovery, conflicting cues and overclaimed behavioural evidence. Test an alternative explanation for each central claim.
