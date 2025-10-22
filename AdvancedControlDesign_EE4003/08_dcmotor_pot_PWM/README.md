# DC Motor Speed Control — Potentiometer-to-PWM (Open Loop)

Deploys a Simulink model directly onto an Arduino Uno in external "run on board" mode to build a fully open-loop analog speed control: a potentiometer position sets a PWM duty cycle that drives a DC motor through an L293D H-bridge, with no feedback from the motor itself.

## Hardware

- Potentiometer wiper on analog input `A0`, outer legs to 5V/GND
- L293D `EN1` (PWM) driven from Arduino `D9`
- L293D `IN1`/`IN2` fixed HIGH/LOW to lock rotation direction
- Motor across L293D `OUT1`/`OUT2`
- Common ground shared across Arduino, driver, and potentiometer

![Arduino + L293D + potentiometer + motor wiring](dcmotor_L293D_pot_arduino_circuit_schematic.png)
![L293D pinout](L293D.png)

## Implementation

- `dcmotor_pot_PWM.slx` reads the potentiometer through an Arduino Analog Input block (raw 0–1023 ADC counts)
- Rescales it to the Arduino PWM range with a `256/1024` gain, then converts to `uint16`
- Drives an Arduino PWM Output block on `D9` into the L293D's enable pin
- A Scope overlays the raw potentiometer trace and PWM output; a Display block shows the live ADC reading

![Simulink block diagram: potentiometer -> gain -> PWM output](dcmotor_PWM_simulink.png)

## Deploying It

- Model Settings → Hardware Implementation → Hardware board: **Arduino Uno**
- Hardware tab → run mode: **Run on board**, Stop Time: `inf`
- **Monitor & Tune** cross-compiles and flashes the model to the Uno

Once flashed, the model runs standalone on the board — turning the knob changes motor speed immediately, with the Scope still live over the same connection for monitoring.

## Note

The L293D is doing two jobs an Arduino pin can't do alone: supplying the current a motor actually draws, and, in general, reversing it. Here `IN1`/`IN2` are hard-wired, so only the current-sourcing role is exercised and direction is fixed — direction control and closed-loop speed/position regulation are what the next experiments in this series build toward.
