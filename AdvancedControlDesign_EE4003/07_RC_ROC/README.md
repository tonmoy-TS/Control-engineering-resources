# RC Circuit Charge/Discharge — Rate-of-Change Event Detection

Turns an Arduino Uno into a MATLAB-controlled signal source and data logger to capture the transient response of a series RC circuit, using the rate of change of the measured voltage — not just a fixed time window — to recognize when the capacitor has settled.

## Hardware

- Arduino digital pin `D5` drives the network through `R = 100 kΩ` into `C = 10 µF` (τ = RC = 1 s)
- RC node sampled on analog input `A0`
- Capacitor's other terminal tied to ground

![RC circuit breadboard wiring](RC_Arduino_schematic.png)

## Implementation

- `rc_roc.m` opens a MATLAB `arduino` hardware object
- Drives `D5` high, then low, for fixed-duration charge/discharge phases over several cycles
- Samples `readVoltage(A0)` in a free-running loop (no fixed `dt`) so sample density is highest where the curve moves fastest
- Plots the full time/voltage trace at the end — a back-to-back sequence of exponential charge and discharge curves that lines up against the theoretical model `H(s) = 1/(RCs + 1)`

## Running It

- Wire the circuit as shown above
- Set the COM port and pin names at the top of `rc_roc.m`
- Run the script in MATLAB with the board connected — it drives the cycles and plots the result automatically

`rc_roc_v0.m` is an earlier version of the same experiment, kept here for reference.

## Note

There's no `pause()` in the sampling loop, so samples land whenever the serial round trip allows rather than on a fixed clock. Any downstream time-constant or rate-of-change calculation has to use the recorded timestamps directly — the spacing between samples isn't constant.
