# Integration brief for [feature and revision]

- Baseline, approved change and invariants
- Entry scene and integration owner
- Decision and reason for the smallest required boundary

| State | Sole writer | Readers | Lifetime and reset | Stable identity |
|---|---|---|---|---|
| Example health | Health component | HUD, death handler | Spawn to despawn | Run and actor ID |

| Contract and owner | Input with units | Output and timing | Failure or repeat policy | Fixture |
|---|---|---|---|---|
| Example apply_loss | Sequence, positive resolved HP loss | HP after commit, same tick | Reject stale or duplicate in one ordered stream | 20 − 3 twice with same sequence gives 17 and one update |

| Work package | Sole writer and paths | Read-only dependencies | Start condition | Acceptance check |
|---|---|---|---|---|
| Example integration | Director, root scene and project settings | Actor and display modules | Contract tests pass | Bind twice, verify one notification |

- Consumer changes and merge order
- Save compatibility, active run transition and rollback
- Checks run, build, observed outcomes and remaining risks
