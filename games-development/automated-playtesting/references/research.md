# Evidence for choosing a testing method

Reviewed 19 December 2026. Research below supports the methods in its own test environment. The arena applications are proposed experiments. No study establishes a universal substitute for human play or a universal win target.

## Choose an agent according to the uncertainty

|Question|Primary evidence|Application and limit|
|---|---|---|
|Can different priorities expose different paths?|[Automated Playtesting with Procedural Personas](https://arxiv.org/abs/1802.06881) evolves action selection heuristics in Monte Carlo tree search for distinct preferences.|First compare scripted reward-seeking, damage and safety policies on the same maps. Show that route and draft choices differ. Use search if a cheap, cloneable forward model exists. A label such as beginner has no measured human equivalence.|
|How can bots reach neglected content?|[EA SEED, Improving Playtesting Coverage via Curiosity Driven Reinforcement Learning Agents](https://arxiv.org/abs/2103.13798) explores a 3D scenario by rewarding novelty.|Start by counting visits to region × encounter phase × ability states. Prioritise less-visited transitions under equal run budgets. Compare with random and greedy baselines. Ignore camera jitter, particles and idle clocks in novelty keys. More unique states alone do not prove fewer defects.|
|Why does a successful agent repeatedly miss the same areas?|[Playtesting: What is Beyond Personas](https://arxiv.org/abs/2107.11965) studies changing objectives and encouraging alternative paths while preserving a goal in GVG-AI and VizDoom.|Test shrine first, vault first, then a bot that diverts only when wounded. Compare route overlap and final objective completion. Keep exploration-oriented runs separate from fixed-policy balance trials.|
|What if a scripted route becomes brittle?|[Using Planning for Automated Testing of Video Games, IJCAI 2025](https://ijcai.org/proceedings/2025/1250) demonstrates generating regression actions from explicit states, goals and rules.|Express key obtained → gate opens → boss accessible as a small planner or state machine. Assert reachability within a budget. Retain a fixed input replay for historical regressions. A stale planning model can produce false failures. The authors' integrations concern other engines.|
|How can we afford thousands of candidates?|[Exploring Gameplay with AI Agents](https://arxiv.org/abs/1811.06962) uses a reduced mechanics model outside the client for The Sims Mobile.|Screen economy or cadence changes cheaply, then compare representative seeds in-engine. Quantify disagreement on event counts and outcomes. Treat missing movement, collisions and camera behaviour as untested.|
|When might learned behaviour help?|[EA SEED, imitation learning for design validation](https://media.contentapi.ea.com/content/dam/ea/seed/presentations/seed-imitation-learning-design-validation-games-paper.pdf) studies behaviour learned from examples.|Only pursue with permitted, representative traces and separate validation players. Compare route occupancy, draft choices, deaths and reaction times with held-out humans. A plausible demonstration can still fail on novel maps.|

## Engine evidence

- [Godot command line](https://docs.godotengine.org/en/stable/tutorials/editor/command_line_tutorial.html) and [OS user arguments](https://docs.godotengine.org/en/stable/classes/class_os.html#class-os-method-get-cmdline-user-args) establish headless launch and passing application arguments after --. Confirm options with the installed executable. Pin the actual version, platform and settings in results.
- [RandomNumberGenerator](https://docs.godotengine.org/en/stable/classes/class_randomnumbergenerator.html) describes seeded generators and state restoration. The algorithm can change. Keep the exact build for replay and compare periodic state samples. A matching seed cannot establish identical physics or event ordering.
- [Godot Movie Maker](https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html) supports fixed-rate rendered captures with --write-movie. Capture playback is useful for reviewing telegraphs and HUD legibility. Measure native frame pacing separately without movie mode.

## Escalation decision

Prefer the simplest reproducible policy that reaches the target. Keep deterministic smoke tests even after adding learning agents. Pilot a more expensive method against the same hardware budget and action interface. Compare reproducible unique failures per hour, coverage of specified transitions, false alarms and replay success. Count training and maintenance time. Promote a method only when the additional findings justify its cost.
