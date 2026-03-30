# 08 – Programming Timers (TON)

Implements an IEC Timer On-Delay (`TON`, 10 s preset) and reconstructs its EN/TT/DN status bits as separate output rungs.

**I/O:** Input A (timer input) → Output B (EN), Output C (TT), Output D (DN).

![Timer on-delay ladder logic](timer_on_delay.png)

**Note:** CCW's `TON` block only exposes `Q` (done) and `ET` (elapsed) directly — there's no built-in EN/TT bit like in RSLogix 500. They have to be built manually: `EN = Input`, `TT = Input AND NOT Q`, `DN = Q`.
