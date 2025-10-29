%% ============================================================
%  Encoder Time Resolution Experiment – Automated Sweep
%  Author: <Your Name> | Date: <Date>
%  Description:
%  Runs the Simulink model multiple times for different sample
%  times (Ts) to determine the smallest Ts capturing all encoder pulses.
%% ============================================================

clc; clear; close all;

% -------------------------------
% User parameters
% -------------------------------
model_name = 'pos_vel_openloop';  % Replace with your Simulink model name (without .slx)
Ttrial = 10;                 % Trial duration in seconds
Ts_list = [0.0200 0.0160 0.0145 0.0135 0.0120 0.0100];   % Sample times to test
pwm_cmd = uint8(128);        % 50% PWM (if used as base workspace constant)
% -------------------------------

fprintf('=== Encoder Resolution Sweep Started ===\n');
fprintf('Model: %s\n', model_name);
fprintf('Trial Duration: %.2f s\n\n', Ttrial);

% Preallocate result table
results_table = table('Size',[numel(Ts_list) 5], ...
    'VariableTypes',{'double','double','double','double','double'}, ...
    'VariableNames',{'SampleTime_s','Trial_s','NumSamples','PulsesDetected','AvgPulseFreq_Hz'});

% Loop through each sample time value
for k = 1:numel(Ts_list)
    Ts = Ts_list(k);
    fprintf('Running with Ts = %.5f s ...\n', Ts);

    % Assign variables to base workspace for Simulink
    assignin('base','Ts',Ts);
    assignin('base','Ttrial',Ttrial);
    assignin('base','pwm_cmd',pwm_cmd);

    % Run Simulink model programmatically
    simOut = sim(model_name, 'StopTime', num2str(Ttrial), ...
        'SaveOutput','on','ReturnWorkspaceOutputs','on');

    % Extract logged data
    if isprop(simOut,'out')
        % If your To Workspace blocks are inside a bus named 'out'
        data = simOut.get('out');
        count_vec = data.count_vec;
        time_vec  = data.time_vec;
    else
        % If saved as plain workspace variables
        count_vec = simOut.get('count_vec');
        time_vec  = simOut.get('time_vec');
    end

    % Compute key metrics
    N_samples  = numel(time_vec);
    pulses     = double(count_vec(end) - count_vec(1));
    avg_freq   = pulses / Ttrial;  % pulses per second

    % Store in table
    results_table(k,:) = {Ts, Ttrial, N_samples, pulses, avg_freq};
    fprintf('→ Pulses detected: %d, Avg freq: %.2f Hz\n', pulses, avg_freq);
end

fprintf('\n=== Sweep Complete ===\n\n');
disp(results_table);

% Save results
save('encoder_resolution_results.mat','results_table');

% -------------------------------
% Plot results
% -------------------------------
figure('Color','w','Name','Encoder Resolution Sweep');
yyaxis left
plot(results_table.SampleTime_s, results_table.PulsesDetected, '-o','LineWidth',1.3);
ylabel('Total Pulses Detected');
yyaxis right
plot(results_table.SampleTime_s, results_table.AvgPulseFreq_Hz, '--s','LineWidth',1.3);
ylabel('Avg Pulse Frequency (Hz)');
xlabel('Sample Time (s)');
grid on;
title('Encoder Time Resolution Sweep');
legend('Pulses Detected','Average Pulse Frequency','Location','best');

% -------------------------------
% Interpretation tip
% -------------------------------
fprintf('\nInterpretation:\n');
fprintf('  → Look for where "PulsesDetected" stops increasing as Ts decreases.\n');
fprintf('  → That Ts value is the minimum sampling time needed to capture all encoder pulses (time resolution).\n');
fprintf('  → Use smaller Ts only if higher-speed tests miss counts.\n');
