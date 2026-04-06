# 09 – Two-Direction Traffic Light Control Using Timers

A repeating North/South ↔ East/West traffic light sequence (red/amber/green each direction) built entirely from four chained `TON` timers (30 s, 25 s, 5 s, 25 s) — no counters or explicit state machine.

**I/O:** Red/Amber/Green N-S Light, Red/Amber/Green E-W Light.

![Traffic light sequencing ladder logic](traffic_light_seq.png)

**Note:** each timer's `.Q` (done) bit gates the next timer's enable condition, so the four timers form a self-retriggering ring that free-runs indefinitely — a compact example of building a state machine out of nothing but timer chaining.
