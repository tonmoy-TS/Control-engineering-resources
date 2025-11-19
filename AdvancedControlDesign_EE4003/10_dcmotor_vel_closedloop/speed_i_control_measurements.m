
Ts = 0.1;                % sample time
ref  = omega_ref(:);     % reference (rad/s)
y    = omega_meas(:);    % measured speed (rad/s)
err  = ess(:);           % error signal recorded from Simulink (rad/s)
N  = length(y);          % total number of samples
t  = (0:N-1) * Ts;       % time vector

%% Steady-state estimation using last 60% of samples
idx_start = round(0.40 * N);   % first 40% ignored, use only last 60%
ref_ss = mean(ref(idx_start:end));   % steady-state reference
y_ss   = mean(y(idx_start:end));     % steady-state measured value
ess_ss = mean(err(idx_start:end));   % steady-state error

%% Peak time and percent overshoot
[y_peak, idx_peak] = max(y);         % maximum value in the response
tp  = t(idx_peak);                   % peak time (seconds)
Mp  = ((y_peak - ref_ss) / ref_ss) * 100;   % percent overshoot (%)

%% Settling time using 2% criterion
tolerance = 0.02 * ref_ss;    % 2% of final value
% find last time the signal leaves the ±2% band
idx_ts = find(abs(y - ref_ss) <= tolerance, 1, 'last');
ts = t(idx_ts);         % settling time (seconds)

fprintf('Peak time (tp):           %.3f s\n', tp);
fprintf('Percent overshoot (Mp):   %.2f %%\n', Mp);
fprintf('Settling time (ts):       %.3f s\n', ts);
fprintf('Steady-state error (ess): %.4f rad/s\n', ess_ss);

%  Plots
figure;
plot(t, ref, 'Color', [0.9 0.7 0]); hold on;
plot(t, y, 'Color', [0 0.45 0.75]);
plot(t, err, 'Color', [0.85 0 0]);

grid on;
xlabel('Time (s)');
ylabel('Speed (rad/s)');
title('Reference vs Measured Speed vs Error');
legend('Reference', 'Measured Speed', 'Error','Location', 'best');

