# DC Motor Position Control — Closed Loop (Proportional Control)

Extends the previous experiment's speed loop to control shaft angle instead, using proportional gain alone. Integrating velocity to get position already puts a free integrator in the plant, so plain proportional control is enough to drive steady-state position error to zero — no integral term needed, unlike the speed loop.

## Hardware

Same bidirectional wiring as the previous experiment: L293D `IN1`/`IN2` on `D7`/`D8` (Dir1/Dir2), `EN1` (PWM) on `D9`, encoder channels on `D2`/`D3`.

![Arduino + L293D + encoded motor wiring, bidirectional](arduino_motor_encoder_vel_pos.png)

## Implementation

`pcontrol.slx` closes the loop on shaft angle: encoder ticks are converted to radians (gain `2π/3840`) and compared against a step position reference, with the error scaled by `Kp` and split into sign (driving `Dir1`/`Dir2` through `IsPositive`/`IsNegative` comparisons) and magnitude (through an Absolute Value block into the PWM converter) — the same actuation structure as the previous experiment's bidirectional integral controller, but with proportional-only control acting on position error directly.

![Simulink model: position error -> Kp -> sign/magnitude -> PWM + direction](sim_motor_position_control.png)

This is the standard unity-feedback structure the model implements: reference and measured position are compared, the error is scaled by `Kp`, and the result drives the plant.

![Closed-loop position control block diagram](position_control.png)

## Analysis

`measurements.m` processes the logged reference/measured-position/error signals into step-response metrics — steady-state value, steady-state error, and `stepinfo` transient metrics — for each tested `Kp`.

## Note

`G(s) = K/(τs + 1)` here is the motor's velocity response, and position is its integral, so the plant the position loop actually sees is `K/(s(τs + 1))` — already type 1. That's why proportional control, which left a persistent steady-state error in the speed-control experiment, drives position error to zero here: the integrator needed for zero steady-state error comes from the physics of velocity-to-position, not from the controller.
