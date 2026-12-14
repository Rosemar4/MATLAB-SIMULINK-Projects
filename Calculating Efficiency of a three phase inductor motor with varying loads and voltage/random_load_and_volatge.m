% Date: 4th August 2025
% Author: Rosey
% Aim: Plot a graph of randomly generated voltage and load values

% Generate 10 random voltage values between 300V and 500V
voltage = randi([300, 500], 1, 10);

% Generate 10 random load values (in Nm) between 0 and 24.74
Torque = 24.74;
load_values = rand(1, 10) * Torque;

% Display generated data
disp('Random Voltages (V):')
disp(voltage)
disp('Random Load values (Nm):')
disp(load_values)

% Plotting
plot(voltage, load_values, '-o', 'LineWidth', 1.5, 'MarkerFaceColor','b')
xlabel('Voltage (V)')
ylabel('Load (Nm)')
title('Random Voltage vs Random Load')
grid on
