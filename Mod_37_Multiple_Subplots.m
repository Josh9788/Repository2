t = 0:0.01:2;
pos = 4*t.^3 - 2*t.^2 + 5;
vel = diff(pos) ./ diff(t); % Numerical derivative
accel = diff(vel) ./ diff(t(1:end-1)); % Second derivative

% Time vectors for derivatives (adjusting for size change in diff)
t_vel = t(1:end-1);
t_accel = t(1:end-2);

figure;

% Subplot 1: Position
subplot(3, 1, 1);
plot(t, pos, 'b', 'LineWidth', 1.5);
ylabel('Pos (m)'); grid on; title('Kinematic Analysis');

% Subplot 2: Velocity
subplot(3, 1, 2);
plot(t_vel, vel, 'r', 'LineWidth', 1.5);
ylabel('Vel (m/s)'); grid on;

% Subplot 3: Acceleration
subplot(3, 1, 3);
plot(t_accel, accel, 'g', 'LineWidth', 1.5);
ylabel('Acc (m/s^2)'); xlabel('Time (s)'); grid on;