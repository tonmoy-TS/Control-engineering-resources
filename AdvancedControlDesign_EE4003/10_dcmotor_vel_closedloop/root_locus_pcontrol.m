clc; clear all;

K = 1.36;     % motor gain (rad/s per V)
tau = 0.23;   % time constant (s)

s = tf('s');
G = K/(s*tau + 1)   % open-loop plant

Kp = 10;
pole_location = -(1 + Kp*K)/tau

rlocus(G)

% hold on
% rlocus(G)
% plot(real(pole_location), imag(pole_location), 'r*', 'MarkerSize', 10)
% legend('Root Locus','Closed-loop pole (Kp=10)')
% hold off
