close all; clc;

K = 1.36; tau = 0.23; s = tf('s');

% P-control
G_p = K/(s*tau + 1);

% I-control
G_i = K/(s*(s*tau + 1));

% Figure 1: P-control
f1 = figure('Name','Root Locus — P Control','NumberTitle','off');
rlocus(G_p); grid on;
title('Root Locus — P Control'); xlabel('Real'); ylabel('Imag');
drawnow;

% Figure 2: I-control
f2 = figure('Name','Root Locus — I Control','NumberTitle','off');
rlocus(G_i); grid on;
title('Root Locus — I Control'); xlabel('Real'); ylabel('Imag');
drawnow; shg;   % bring figures to front
