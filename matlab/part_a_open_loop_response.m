
time = out.tout;          % Time data
input = out.inputData;    % Input data
output = out.outputData;  % Output data
% Ensure the data is all aligned and ready for regression analysis
Y = output(3:end);        % Current output, from time step 3 to the end
Y1 = output(2:end-1);     % Previous output, from time step 2 to one before the end
U = input(3:end);         % Current input, from time step 3 to the end
U1 = input(2:end-1);      % Previous input, from time step 2 to one before the end

X = [Y1, U, U1];          % Create the regressor matrix

theta = (X' * X) \ X' * Y;  % Solve the normal equation for least squares

% Display the estimated parameters
disp('Estimated parameters (a1, b0, b1):');
disp(theta);

% Simulate the model output using the estimated parameters
estimated_output = [0; 0; X * theta];  % Include two initial zeros to align with actual data

% Plot actual vs estimated outputs
figure;
plot(time, output, 'b', time(3:end), estimated_output, 'r--');
legend('Actual Output', 'Estimated Output');
title('Comparison of Actual vs Estimated Output');
xlabel('Time (seconds)');
ylabel('Output');
grid on;
