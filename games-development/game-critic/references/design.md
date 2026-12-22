# Independent critique cycle

## 1. Define the decision

Choose one question that could change the next build. Example: can a first-time player find the safe lane during a boss charge after collecting a reward? State intended difficulty and a strength to preserve, such as a dramatic impact. Scope the build, scenario, target players, camera, controller, progression and access settings. Agree on an observable acceptance check before seeing outcomes.

Ask automated-playtesting for the relevant seed, loadout, unedited normal-speed video with audio, timestamped inputs, physics ticks, damage events and performance trace. Include lead-in and aftermath. Sample ordinary successes and failures, early decisions, a crowded peak, a quiet stretch and a restart. Keep the full sample denominator. Avoid selecting only dramatic deaths. Use anonymised material and obtain consent before recording human sessions.

## 2. Inspect independently

Only a top-level director may assign reviewers using assets/brief.md, within the selected creator-critic-loop mode and user permissions. A worker reviews its assigned evidence directly and returns findings without delegating. Give each the same raw evidence, neutral goal and one lens below. Withhold the patch narrative, author's preferred result, other verdicts and suspected cause. Randomise variant labels and alternate presentation order across reviewers. Preserve the key outside the brief. If working alone, label passes as a single review.

1. **First run and exploration.** Identify the first meaningful decision, distinguish reachable goals from decoration, and follow one route from landmark to reward. Can someone explain the cost before choosing? Look for spent markers, obscured prompts, unreadable tooltips, confusing exits and missed opportunities for discovery. Check both map and world.
2. **Combat and fairness.** At normal speed predict the attack, direction and possible counter. Then inspect frames and logs. Mark first intelligible cue, targeting lock, last legal dodge, contact and damage. Account for acceleration, camera, collision, active hazards, body blocking, cooldowns and input lock. Reproduce with the slowest legal starter, then remove adds. One failed dodge cannot establish inevitability. Distinguish an earlier positioning mistake from an unavoidable overlap.
3. **Presentation and access.** Inspect silhouettes, depth at slopes, UI scale, non-colour cues, controller focus, audio priorities and reduced effects. Compare muted and full mix, normal and reduced shake, sparse and crowded play. Check whether hit confirmation, damage direction and imminent danger compete. Verify rumble or remapping on compatible hardware before claiming either works. Flag potentially uncomfortable effects without asking sensitive users to endure them.
4. **Progression and replay.** Compare two credible builds and follow the next decision after an upgrade. Look for a change in route, target selection or combat rhythm. Preserve intentional power spikes. Distinguish a poor roll, a misleading tooltip and a structurally weak build. Hand rate and selection questions to game-balancing.

## 3. Match conclusions to evidence

| Material | Can support | Still unresolved |
|---|---|---|
|Design or code|Proposed behaviour, implementation risks, conditions to reproduce|Actual perception, executed branch, fun|
|Screenshot|Visible layout, contrast risks, crowding in that frame|Cue duration, audio, responsiveness|
|Video and audio|Sequence, occlusion, heard mix, visible response|Physical input latency without timestamps, unrecorded channels|
|Input and game traces|Order, simulated timing, registered damage and repeatability|Whether a human saw, understood or enjoyed the event|
|Human session|Observed actions, reported expectations and reactions in that session|Population prevalence without appropriate sampling|

Use source presentation timestamps for variable-rate footage. For constant-rate capture, frame interval equals frame difference divided by recording FPS. Align trace and capture on shared events and check drift across pauses and hit-stop. Report uncertainty from frame granularity or missing data. Do not equate internal tick delay with end-to-end latency. If footage or audio cannot be inspected, identify that gap and supply a capture plan.

## 4. Check the experience with people

Invite relevant novices and experienced players separately when human testing is available. Give a goal without teaching the intended answer. Let demanding action play uninterrupted. Afterwards replay a moment and ask “What did you think was happening?”, “What did you consider doing next?”, “Which moment would you repeat or skip, and why?” and “What would you try on another run?” Record voluntary retry, stated reasons and observed success separately. Avoid inferring boredom from inactivity or excitement from survival. Keep optional formal questionnaires distinct from custom prompts.

## 5. Reconcile, verify, improve

Collect reports before discussion. Group duplicate observations by shared event and symptom. Preserve dissent, positive exceptions and separate causes. Distinguish incident count, exposed opportunities, unique players and number of reviewers. Keep impact and evidence confidence separate. A potential blocker with weak evidence warrants urgent reproduction. Do not treat agreement as prevalence. Use SKILL.md for the machine-readable handoff.

For each priority finding list evidence locator, observed behaviour, consequence, alternative explanation, smallest reversible change, owner, acceptance test and preserved strength. Example, hypothetical: a pickup banner masks the boss lane for the first 12 frames of a 60 fps recording. That is 0.20 seconds of visual occlusion. Check whether the audio warning still works and whether any route remains. Move the banner alone. Retest the same seed, a fresh seed, a new resolution and a muted run. Preserve visible reward confirmation. Avoid immediately reducing boss damage.

Return the most actionable findings first. Assign scenario capture to automated-playtesting, estimates and comparisons to game-balancing, and implementation to the relevant specialist. Repeat the blind check after the change. Mark fixed, unresolved, regressed or insufficient evidence. If no fault is substantiated, report strengths, tested coverage and the most consequential untested question.
