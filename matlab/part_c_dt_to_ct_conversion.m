Ts = 0.01;  % Sampling period in seconds
a1 = 0.8581;
b0 = 0.0011;
b1 = 0.0011;

% Define the system using these parameters
num = [b0 + b1, b0 - (b0 + b1)*a1];  % Numerator taking into account the z^-1 term
den = [1, -a1];                     % Denominator
sys_dt = tf(num, den, Ts);          % Create discrete-time transfer function
sys_ct = d2c(sys_dt, 'tustin');  % Convert using Tustin approximation
% Display the continuous-time model
sys_ct
