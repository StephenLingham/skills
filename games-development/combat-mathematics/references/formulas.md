# A candidate damage contract

The examples are design choices for an original game. Replace them when the project specifies different rules.

## One channel, one live target
Use integer points and basis points (10,000 = 100%). Run python3 scripts/damage.py with no arguments for a traced hit, or give it a path to a JSON object such as

    {"base":100,"flat":0,"add_bp":[2000,3000],"more_bp":[2000],"chance_bp":12500,"tier_bonus_bp":10000,"roll_bp":2499,"armor":100,"k":100,"resist_bp":2500,"shield":20,"hp":150}

1. Floor base plus flat at zero. Multiply by max(0, 1 + sum of additive bonuses) and each independent (1 + more bonus). Two +20% additions yield 1.40 combined. Independent ones yield 1.44. The example gives 180.
2. For tiered crits each full 100% grants one tier. Add one if the supplied uniform roll in [0,9999] falls strictly below the residual basis points. Each tier adds one tier bonus to the multiplier, giving ×3 here. For capped crits clamp chance to 100% before resolution. For luck-modified nonuniform rolls replace the expected weights with their actual probabilities.
3. Multiply by max(0.10, K/(K+armour)) and by (1 − resistance). K is positive and halves incoming damage when armour equals K. Resistance ranges from −100% to 100%. Immunity and dead targets override all damage. For split channels allocate converted base once, apply relevant defences per channel and combine fractions before rounding.
4. Round half up once for a nonnegative hit. Cap at one billion points. Apply shield then health. The example gives 202.5 → 203, absorbs 20, removes 150 HP and wastes 33. Zero damage stays zero. Average each final outcome, including overkill limits, weighted by its probability. Fraction strings are exact. The default roll of zero illustrates a successful nonzero chance, so supply real draws for replay.

## Beyond the calculator
- Choose per-effect snapshot or live stat reads, tick interval, refresh/stack cap, first and last tick and partial-tick policy. For ten points over four ticks, use differences of cumulative rounded totals (3, 2, 3, 2). Test expiry, pause, reapplication and target death. Do not give every fractional tick a minimum point.
- For triggered damage choose base, pre-defence or actual HP loss and record which factors already applied. If a child inherits a critical result avoid multiplying that same bonus twice. Apply its damage coefficient once. Keep probability coefficients separate. Require parent IDs, depth and per-root event budgets from the trigger owner.
- Test 0%, just under, exactly and just above 100%, full absorption, lethal equality, no healing from negative damage, monotonic defences and duplicate delivery. Compare landed damage per active second with health lost per elapsed second including misses and reloads. Use time-to-kill distributions over multiple seeds for actual pacing.
- Python uses exact fractions. Bound intermediate products before porting to engine integers. Guard nonfinite floats, compare half-point boundaries on target and choose an explicit precision policy. Stress at maximum legal stacks. Cap final damage only after mitigation unless the project states otherwise.

## Evidence and limits
- [Blizzard, Season of Blood](https://news.blizzard.com/article/24014289/master-your-power-in-season-of-blood) explains additive and independent damage sources. Distinguish these explicitly in tooltips.
- [Digital Extremes, Jade Shadows](https://www.warframe.com/en/patch-notes/pc/36-0-0) changed enemy armour limits to make partial stripping more useful. Sweep partial removal alongside full removal. The player rules and the formula above are separate.
- [Godot integer type](https://docs.godotengine.org/en/stable/classes/class_int.html) documents signed 64-bit wraparound. [Godot rounding](https://docs.godotengine.org/en/stable/classes/class_@globalscope.html#class-globalscope-method-roundi) specifies ties away from zero. Verify against the project's engine version.
