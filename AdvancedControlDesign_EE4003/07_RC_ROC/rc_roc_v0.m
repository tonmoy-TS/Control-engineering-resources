%% Lab II – Introduction to MATLAB for Arduino

clear; clc; close all;

%% --- Arduino Setup ---
% Adjust COM port as necessary
a = arduino('COM15', 'Uno');  
outputPin = 'D5';  % Digital output pin controlling charge/discharge
inputPin  = 'A0';  % Analog input pin measuring capacitor voltage

writeDigitalPin(a, outputPin, 0); % Initialize output LOW
%pause(1);

%% --- Parameters ---
numCycles      = 2;        % Number of charge/discharge cycles
chargeTime     = 3;        % Charging duration in seconds
dischargeTime  = 3;        % Discharging duration in seconds
dt             = 0.05;     % Sampling interval (s)
rateThreshold  = 0.001;   % Voltage change rate threshold for stabilization

% Derive sample counts from durations (so we record the whole phase)
nCharge     = max(1, round(chargeTime/dt));
nDischarge  = max(1, round(dischargeTime/dt));
samplesPerCycle = nCharge + nDischarge;
totalSamples    = numCycles * samplesPerCycle;

% Preallocate continuous buffers
voltage = zeros(totalSamples, 1);
time    = zeros(totalSamples, 1);




%% --- Charge/Discharge with inline sampling each phase ---
fprintf('Starting %d charge-discharge cycles...\n', numCycles);
startTime = tic;   % single continuous time base
idx = 0;

for cycle = 1:numCycles
    % --- Charge phase ---
    %fprintf('Cycle %d: Charging...\n', cycle);
    writeDigitalPin(a, outputPin, 1);   % HIGH -> charge

    for i = 1:nCharge
        idx = idx + 1;
        voltage(idx) = readVoltage(a, inputPin);
        time(idx)    = toc(startTime);

        if idx > 1
            roc = (voltage(idx) - voltage(idx-1)) / (time(idx) - time(idx-1));
            if abs(roc) < rateThreshold
                %fprintf('  CHARGE stabilized at t = %.2f s\n', time(idx));
            end
        end
        pause(dt);
    end

    % --- Discharge phase ---
    %fprintf('Cycle %d: Discharging...\n', cycle);
    writeDigitalPin(a, outputPin, 0);   % LOW -> discharge

    for i = 1:nDischarge
        idx = idx + 1;
        voltage(idx) = readVoltage(a, inputPin);
        time(idx)    = toc(startTime);

        if idx > 1
            roc = (voltage(idx) - voltage(idx-1)) / (time(idx) - time(idx-1));
            if abs(roc) < rateThreshold
                %fprintf('  DISCHARGE stabilized at t = %.2f s\n', time(idx));
            end
        end
        pause(dt);
    end
end

% Trim in case of rounding
voltage = voltage(1:idx);
time    = time(1:idx);

%% --- Plot Results ---
figure;
plot(time, voltage, 'b', 'LineWidth', 1.8);
title('RC Circuit Voltage Monitoring (Charge & Discharge per cycle)');
xlabel('Time (s)'); ylabel('Voltage (V)');
grid on; ylim([0 5]); xlim([0 time(end)]);
