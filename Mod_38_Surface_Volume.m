clear; clc; close all;

% Create a grid
[X, Y] = meshgrid(-2:0.2:2, -2:0.2:2);

% Define a Gaussian-like surface (e.g., pressure distribution)
Z = exp(-(X.^2 + Y.^2));

% Plotting
figure;
surf(X, Y, Z);
colorbar;
shading interp; % Smooths the color transitions

xlabel('X-axis'); ylabel('Y-axis'); zlabel('Intensity');
title('3D Surface Model of Pressure Distribution');

% Numerical "Volume" estimate (Summing the grid * area of one cell)
dx = 0.2; dy = 0.2;
approx_volume = sum(Z(:)) * (dx * dy);
fprintf('Approximate Volume under surface: %.4f units^3\n', approx_volume);