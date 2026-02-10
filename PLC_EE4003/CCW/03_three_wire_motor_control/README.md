# 03 – Three-Wire Motor Control

Ladder logic implementation of a standard three-wire (start/stop with seal-in) motor control circuit.

**I/O:** Stop PB (NC), Start PB (NO) → Motor, Green pilot light (running), Red pilot light (stopped).

![Three-wire motor control ladder logic](three_wire_motor_control.png)

**Note:** the seal-in (holding) contact — a parallel branch of the Motor output around the Start PB — is what lets the motor stay energized after Start is released. This latch pattern recurs in every later lab that needs memory (sequencing, interlocking, counters).
