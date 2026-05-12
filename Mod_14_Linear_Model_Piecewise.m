clear; clc; close all;

x = 0:0.1:10;
% Logical masking approach:
% (x <= 5) returns 1 or 0. Multiplying it by the function applies it only to that range.
y = (x <= 5).*(2*x) + (x > 5).*10;

figure;
plot(x, y, 'g', 'LineWidth', 2);
grid on;
xlabel('Input (x)');
ylabel('Output (y)');
title('Piecewise Linear Sensor Model');