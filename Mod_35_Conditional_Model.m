clear; clc; close all;

% 1. Define experimental data
time = 0:0.1:10;
stress = 5 * exp(0.2 * time); % Growth model

% 2. Find indices where stress exceeds a safety threshold (e.g., 25 MPa)
threshold = 25;
danger_idx = find(stress > threshold);

% 3. Extract the specific time and stress values
time_at_risk = time(danger_idx);
stress_at_risk = stress(danger_idx);

% 4. Visualization
figure;
plot(time, stress, 'k', 'LineWidth', 2); hold on;
plot(time_at_risk, stress_at_risk, 'r.', 'MarkerSize', 10); % Highlight danger zone

yline(threshold, 'r--', 'Safety Threshold');
grid on;
xlabel('Time (s)'); ylabel('Stress (MPa)');
title('Safety Analysis: Identifying Over-Stress Conditions');
legend('System Stress', 'Danger Zone', 'Location', 'northwest');

fprintf('System exceeds threshold at t = %.1f seconds.\n', time_at_risk(1));