model = 'inductors_motor_model';
open_system(new_system(model));

% Set parameters for the high-value resistor
set_param([model '/High_Value_Resistor'], 'Resistance', '1e6'); % 1 MΩ