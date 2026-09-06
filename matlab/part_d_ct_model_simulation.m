% Define the continuous-time transfer function
sys_ct = tf([0.001608, 0.152], [1, 15.27]);

% Simulate the step response
figure;
step(sys_ct);
title('Step Response of the Continuous-Time Model');
xlabel('Time (seconds)');
ylabel('Output');
grid on;
% Simulate the impulse response
figure;
impulse(sys_ct);
title('Impulse Response of the Continuous-Time Model');
xlabel('Time (seconds)');
ylabel('Output');
grid on;
