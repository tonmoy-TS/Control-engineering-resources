# DC Motor Speed Control — Closed Loop (Proportional and Integral Control)

Closes the loop around the encoder feedback from the previous experiment, driving motor speed to a setpoint with proportional control and then integral control, each first validated in simulation against the identified plant model before being deployed to the real motor.

## Hardware

- Part A (proportional control) reuses the previous experiment's wiring unchanged: encoder feedback through the L293D driving the motor in a single direction.
- Part B (integral control) moves the L293D's `IN1`/`IN2` off fixed `5V`/`GND` and onto Arduino digital outputs `D7` (Dir1) and `D8` (Dir2), so the controller can reverse the motor.

![Part A wiring — single-direction motor + encoder](Lab10_motor_encoder.png)
![Part B wiring — bidirectional motor + encoder](ard_motor_encoder_bidirectional.png)

## Design Progression

- `tfmodel_pcontrol.slx` / `tfmodel_icontrol.slx` simulate the closed loop against the plant model identified in the previous experiment (`K = 1.36 rad/s/V`, `τ = 0.23 s`), paired with `root_locus_pcontrol.m` / `root_locus_pIcontrol.m` to choose `Kp` and `K_I` by root locus before touching hardware.
- `pcontrol.slx` deploys proportional control to the real motor on the single-direction wiring, closing the loop through the encoder-derived speed.
- `icontrol_unidirectional.slx` is the first hardware pass at integral control — a saturated discrete integrator — still on the single-direction wiring.
- `icontrol_bidirectional.slx` is the complete controller: it adds the direction logic (sign of the control effort switches `Dir1`/`Dir2`, magnitude drives the PWM) that the rewiring above exists for.
- `icontrol_bidirectional_cont_integrator.slx` swaps the discrete integrator for a continuous one on the same bidirectional structure, for comparison.
- `pidcontrol_bidirectional.slx` extends the same structure with a full PID block, past what the assignment asked for.

## Analysis

`measurements.m` and `speed_i_control_measurements.m` post-process the logged reference/measured-speed/error signals into step-response metrics — peak time, percent overshoot, 2%-band settling time, and steady-state error — for the proportional and integral runs respectively. `sim_P_control.png`, `sim_I_control.png`, `speedcontrol_p.pdf`, and `speedcontrol_i.pdf` capture the corresponding block diagrams.

## Note

A plain integrator can't reverse a motor on its own, so the bidirectional models split the control effort into sign (drives `Dir1`/`Dir2`) and magnitude (drives PWM through an Absolute Value block) — that split is the actual reason the L293D's direction pins had to come off fixed logic levels and onto Arduino outputs for Part B.
