% PID parameters based on Ziegler-Nichols
Kp = 6;
Ti = 0.15;  % Integral time
Td = 0.0375;  % Derivative time
Ki = Kp / Ti;  % Integral gain
Kd = Kp * Td;  % Derivative gain

% Create the PID controller using MATLAB's pid function
PID = pid(Kp, Ki, Kd);

% Define the system's transfer function, if not already defined
sys_ct = tf([0.001608, 0.152], [1, 15.27]);

% Form the closed-loop system with the PID controller
sys_cl = feedback(PID * sys_ct, 1);

% Simulate the closed-loop response
figure;
step(sys_cl);
title('Closed-Loop Step Response with PID Control');
xlabel('Time (seconds)');
ylabel('Amplitude');

% Optionally, show more information
info = stepinfo(sys_cl);
disp(info);  % Display step response characteristics like rise time, settling time, etc.
