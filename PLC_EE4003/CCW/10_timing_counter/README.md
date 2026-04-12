# 10 – Programming Counters (CTU)

Up-counter (`CTU`, preset = 7) incremented by a push button, toggling Red/Green pilot lights once the count reaches the preset, with a separate reset rung.

**I/O:** Count PB1, Reset PB2 → Red PL, Green PL.

![Up-counter ladder logic](timing_counter.png)

**Note:** `RESET` on the `CTU` block is dominant — while Reset PB2 is held on, the counter stays at 0 regardless of how many times Count PB1 is toggled.
