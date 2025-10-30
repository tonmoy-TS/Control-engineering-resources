# DC Motor Position & Velocity Measurement — Open Loop (Encoder Feedback)

Measures a DC gearmotor's shaft angle and speed from quadrature encoder feedback while running it open loop, and first works out the encoder sampling time needed to trust those measurements before using them for anything else.

## Hardware

- DFRobot FIT0450 gearmotor: 120:1 gearbox, 8 pulses/rev/channel, 4× quadrature decoding → 3840 counts/rev at the output shaft
- L293D drives the motor: `EN1` (PWM) on `D9`, `IN1`/`IN2` fixed HIGH/LOW for a single direction, motor on `OUT1`/`OUT2`
- Encoder channels A/B on `D3`/`D2`, encoder `Vcc`/`GND` to Arduino `5V`/`GND`

![Arduino + L293D + encoded motor wiring](circuit_schematic.png)

## Implementation

Two parts share the same wiring:

**Sampling-time resolution.** A constant-plus-gain block drives a fixed PWM duty cycle on `D9` while an Arduino Encoder block (Pin A: `3`, Pin B: `2`) logs raw tick counts and a Clock logs time, both to workspace. `pos_vel_openloop.m` (and its earlier version, `encoder_res.m`) re-runs this model programmatically across a sweep of candidate `Ts` values with `sim()`, extracting total pulses and average pulse frequency at each one and plotting both against `Ts` — the sampling time to use is wherever detected pulses stop increasing as `Ts` shrinks further.

![Simulink model: PWM drive + encoder tick/time logging](sampling_time_resolution_simulink.png)

**Position and velocity measurement.** `pos_vel_openloop.slx` converts the same encoder ticks to shaft angle in degrees and radians (gain `1/3840`, then ×360 or ×2π) and to RPM through a Derivative block scaled by `60/3840`, logging all three to workspace. `postprocess.m`/`postprocessv2.m` then compute the steady-state RPM (mean of the last 40% of the run), save the run to `motor_data.mat`, and plot speed and position against time.

![Simulink model: encoder ticks converted to angle and RPM](motor_pos_vel_openloop_simulink.png)

## Running It

- `preprocess.m` sets `Ts` and the trial duration in the base workspace before the model runs
- the sweep script calls `sim()` directly against `pos_vel_openloop`, so finding the resolution limit doesn't need re-running the model by hand for each `Ts`
- once `Ts` is fixed, open and run `pos_vel_openloop.slx`, then run `postprocessv2.m` against whatever is left in the workspace

## Note

The motor is driven at a fixed voltage throughout, so this experiment is really only validating the measurement chain — correct `Ts`, tick-to-angle/RPM scaling — rather than controlling anything. That chain is exactly what the closed-loop speed and position controllers in the next two experiments depend on.
