%Date: 31st July 2025
% Author: Rosey
%Aim: matalb codes to plot and calulate grapgh of a varying load of
%0%,25%,50%.75% and 100% with voltage of 400V and torque of 24.74Nm.
% 0% - o.1 * 24.74
% 25% - 0.25 * 24.74.....etc, then plot graph of voltage against loads.
% Project status: Finished.

%State your parameters
voltage = [300,350,400,450,480];
Torque = 24.74;

%load at 0%,25%,50%,75%,100%
load = [0,0.25,0.50,0.75,1.00];
varying_loads = load * Torque;
disp(varying_loads)

%plot graph of load against voltage
plot(voltage, varying_loads, '-s')
%stairs(voltage, varying_loads,'LineWidth',0.5)...gives a step graph
%stairs(voltage, varying_loads,'-o','LineWidth',0.5)....gives a ramp func
ylabel('Load (%)')
xlabel('Voltage (V)')
title('Voltage vs Load Percentage')
grid on