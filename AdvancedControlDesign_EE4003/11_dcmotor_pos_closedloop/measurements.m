Ts = 0.05;               % sample time
%y    = omega_meas(:);    % measured speed (rad/s)
y =  theta_meas(:);    % measured speed (rad)
err  = ess(:);           % error signal recorded from Simulink (rad/s)
N  = length(y);          % total number of samples
t  = (0:N-1) * Ts;       % time vector

%  Plots
figure; plot(t,ss_response); grid on;
legend('Reference', 'Measured Speed', 'Error','Location', 'best');

%% Steady-state estimation
idx_start = round(0.40 * N);    % first 40% ignored, use only last 60%
y_ss   = mean(y(idx_start:end));   % steady-state measured value
ess_ss = mean(err(idx_start:end));             % steady-state error
stepinfo(y, t, y_ss, SettlingTimeThreshold=0.05)  % transient response



