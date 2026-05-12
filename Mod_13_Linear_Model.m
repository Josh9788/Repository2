clear; clc; close all;

% Given points
x1 = 2; y1 = 9;
x2 = 6; y2 = 21;

% 1. Compute slope (m = rise/run)
m = (y2 - y1) / (x2 - x1);

% 2. Compute intercept (b = y - mx)
b = y1 - m*x1;

% 3. Plot the line
x = 0:1:10;
y = m*x + b;

figure;
plot(x, y, 'b-', 'LineWidth', 2); hold on;

% 4. Plot markers to verify
plot([x1, x2], [y1, y2], 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 8);

grid on;
xlabel('x'); ylabel('y');
title(['Linear Model: y = ', num2str(m), 'x + ', num2str(b)]);
legend('Linear Model', 'Target Points', 'Location', 'best');