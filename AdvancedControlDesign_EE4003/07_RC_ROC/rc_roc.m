%% Lab II – Introduction to MATLAB for Arduino
clear; clc; close all;

%% Arduino Setup 
a = arduino('COM15', 'Uno');      % Adjust COM port as necessary
outputPin = 'D5';                % Charging/discharging control
inputPin  = 'A0';                % Capacitor voltage measurement
writeDigitalPin(a, outputPin, 0); 
pause(1);

%% Parameters (R=10k, C=10uF -> tau = 0.1 s)
numCycles      = 2;        
chargeTime     = 3;             % seconds (fixed)
dischargeTime  = 3;             % seconds (fixed)
%dt             = 0.05;           % seconds sampling interval

%% Acquire (time-controlled phases)
t = []; v = [];
t0 = tic;                        % global timeline start

for cycle = 1:numCycles
    % --- CHARGE (HIGH)
    writeDigitalPin(a, outputPin, 1);
    seg0 = tic;                  % phase timer
    while toc(seg0) < chargeTime
        v(end+1,1) = readVoltage(a, inputPin);
        t(end+1,1) = toc(t0);
        %pause(dt);
    end

    % --- DISCHARGE (LOW) 
    writeDigitalPin(a, outputPin, 0);
    seg0 = tic;
    while toc(seg0) < dischargeTime
        v(end+1,1) = readVoltage(a, inputPin);
        t(end+1,1) = toc(t0);
        %pause(dt);
    end
end

%% Plot
figure;
plot(t, v, 'LineWidth', 1.8); grid on;
title('RC Charge/Discharge – time-controlled phases');
xlabel('Time (s)'); ylabel('Voltage (V)');
ylim([0 5]); xlim([0 t(end)]);
