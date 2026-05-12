clear; clc; close all;

% Reference Data
x = 1:5;
y_true = [2.1, 3.9, 6.2, 8.1, 10.2];

% Two competing models
y_model1 = 2 * x;
y_model2 = 2.1 * x - 0.2;

% Calculate RMSE: sqrt(mean((y_true - y_model).^2))
rmse1 = sqrt(mean((y_true - y_model1).^2));
rmse2 = sqrt(mean((y_true - y_model2).^2));

fprintf('Model 1 RMSE: %.4f\n', rmse1);
fprintf('Model 2 RMSE: %.4f\n', rmse2);

if rmse1 < rmse2
    disp('Model 1 is the superior fit.');
else
    disp('Model 2 is the superior fit.');
end