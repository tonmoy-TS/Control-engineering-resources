clc;
fprintf('=== Encoder Post-Processing (FIT0450) ===\n');

% -------------------------------------------------------------------------
% Encoder time-resolution analysis (using hardware encoder block)
% -------------------------------------------------------------------------
Ttrial  = time_vec(end) - time_vec(1);

N_expected = floor(Ttrial / Ts) + 1;
N_actual   = numel(rpm_vec);

fprintf('\n=== Time-Resolution Test (Encoder Block) ===\n');
fprintf('Ts = %.4f s | Expected samples = %d | Actual = %d | Difference = %d\n', ...
        Ts, N_expected, N_actual, N_expected - N_actual);

%% Part 2: Motor Velocity and Position (Using Workspace Data)
fprintf('=== Motor Velocity and Position (From Simulink Workspace) ===\n');

% Load saved data if needed:
% load('motor_data.mat');

% Ensure correct variable orientation
time_vec = double(time_vec(:));
rpm_vec  = double(rpm_vec(:));
pos_deg  = double(pos_deg(:));
pos_rad  = double(pos_rad(:));

% Compute steady-state RPM average
avg_rpm = mean(rpm_vec(round(length(rpm_vec)*0.6):end));
fprintf('Average Steady-State Speed: %.2f RPM\n', avg_rpm);

% Save data (optional)
save('motor_data.mat','time_vec','pos_deg','pos_rad','rpm_vec');
fprintf('Data saved to motor_data.mat\n');

% -------------------------------------------------------------------------
% Plot results
% -------------------------------------------------------------------------
figure('Name','Motor Velocity and Position','Color','w');

subplot(2,1,1);
plot(time_vec, rpm_vec, 'r','LineWidth',1.2);
xlabel('Time (s)'); ylabel('Speed (RPM)');
title('Instantaneous Motor Speed');
grid on;

subplot(2,1,2);
plot(time_vec, pos_deg, 'b','LineWidth',1.2);
xlabel('Time (s)'); ylabel('Angular Position (°)');
title('Motor Shaft Position');
grid on;