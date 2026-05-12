clear; clc; close all;

% 1. Inverse Algebra Verification
% P = 50V + 10  => V = (P - 10) / 50
P_target = 10:10:110;
V_calc = (P_target - 10) / 50;

% 2. Vector generation and searching
x = 0:1:12; 
y = 2.5*x + 4; 

% Find index where y equals 29
idx = find(y == 29);

fprintf('Verification: For y=29, x is calculated as %d\n', x(idx));

% Plotting the inverse relationship
figure;
plot(P_target, V_calc, 'm-s', 'LineWidth', 1.5);
grid on;
xlabel('Pressure (psi)'); ylabel('Voltage (V)');
title('Inverse Model: Voltage vs Pressure');