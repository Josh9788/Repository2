clear; clc; close all;

% Time vector for a projectile
t = 0:0.05:4.2;
h = -4.9*t.^2 + 20*t + 2;

% Find peak numerically
[h_max, idx] = max(h);
t_peak = t(idx);

figure;
plot(t, h, 'LineWidth', 2); hold on;
plot(t_peak, h_max, 'rs', 'MarkerSize', 10, 'LineWidth', 2);
grid on;
xlabel('Time (s)'); ylabel('Height (m)');
title('Projectile Motion: Finding the Vertex');
legend('Trajectory', ['Peak: ', num2str(h_max), 'm']);