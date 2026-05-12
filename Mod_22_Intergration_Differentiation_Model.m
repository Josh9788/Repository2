clear; clc; close all;

% --- Integration (Area under Curve) ---
x_int = 0:0.1:6;
y_int = exp(-0.5*x_int);
area_est = trapz(x_int, y_int);

% --- Differentiation (Velocity from Position) ---
t = 0:0.5:10;
s = 0.5*t.^2 + 2*t;
v = diff(s) ./ diff(t); % Velocity calculation
t_mid = t(1:end-1) + diff(t)/2; % Midpoints for plotting derivative

figure;
subplot(2,1,1);
plot(t, s, 'b-o'); ylabel('Position (m)'); grid on;
title(['Total Area (Integration) = ', num2str(area_est)]);

subplot(2,1,2);
plot(t_mid, v, 'r-s'); ylabel('Velocity (m/s)'); xlabel('Time (s)'); grid on;