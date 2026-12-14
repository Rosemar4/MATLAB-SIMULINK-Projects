% Load Variation Phase
motor = simscape.multibody.InductionMotor('PowerRating', 3.73e3, 'RatedVoltage', 400, 'Frequency', 50);
load_torque = [0, 0.25, 0.5, 0.75, 1] * motor.RatedTorque; % Load torque in steps
efficiency = zeros(size(load_torque));

for i = 1:length(load_torque)
    motor.LoadTorque = load_torque(i);
    sim('InductionMotorModel'); % Simulate the model
    efficiency(i) = calculateEfficiency(motor); % Custom function to calculate efficiency
end

plot(load_torque/motor.RatedTorque, efficiency);
xlabel('Load Torque (% of Rated)');
ylabel('Efficiency (%)');
title('Efficiency vs Load Torque');
