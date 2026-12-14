% Date: 4th August 2025
% Author: Rosey
% Aim: Plot random voltages assigned to defined load percentages

% Torque constant
Torque = 24.74;

% Define load percentages
load_percent = [0, 0.25, 0.5, 0.75, 1.0];

% Compute actual load in Nm
load_Nm = load_percent * Torque;

% Assign a random voltage to each load percentage (within 300V–500V)
voltage = randi([300, 500], 1, length(load_percent));

% Display data
disp('Load Percentages:')
disp(load_percent * 100)  % in %
disp('Load (Nm):')
disp(load_Nm)
disp('Random Voltage (V):')
disp(voltage)

% Plot Voltage vs Load (Nm)
plot(voltage, load_Nm, '-o', 'LineWidth', 1.5, 'MarkerFaceColor','g')
xlabel('Voltage (V)')
ylabel('Load (Nm)')
title('Random Voltage vs Load')
grid on
