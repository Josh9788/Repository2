clear; clc; close all;

% Part A: Intersection
x = 0:0.1:20;
y1 = 0.5*x + 10;
y2 = 1.2*x + 3;

figure;
plot(x, y1, 'b', x, y2, 'g', 'LineWidth', 1.5); hold on;
plot(10, 15, 'rx', 'MarkerSize', 12, 'LineWidth', 2); % Intersection point
grid on;
legend('Sensor 1', 'Sensor 2', 'Intersection (10, 15)');

% Part B: Error Analysis (Residuals)
x_data = [1, 2, 3, 4];
y_actual = [5.1, 6.9, 9.2, 11.0];
y_model = 2*x_data + 3;

error = y_actual - y_model;
mse = mean(error.^2);

fprintf('Mean Squared Error: %.4f\n', mse);