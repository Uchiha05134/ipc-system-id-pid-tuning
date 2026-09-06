% Prepare data for regression
time = out.tout;
input = out.inputData;
output = out.outputData;

% Data matrices for regression
Y = output(3:end);         % Current output, from time step 3 to the end
Y1 = output(2:end-1);      % Previous output, from time step 2 to one before the end
U = input(3:end);          % Current input, from time step 3 to the end
U1 = input(2:end-1);       % Previous input, from time step 2 to one before the end
X = [Y1, U, U1];           % Create the regressor matrix

% Regularized least squares estimation
lambda = 1e-3;  % small regularization factor
theta = (X' * X + lambda * eye(size(X, 2))) \ X' * Y;  % Solve for parameters with regularization

% Simulate the model output using the estimated parameters, now correctly aligned
estimated_output = X * theta;  % Calculate estimated output directly without padding

% Adjust 'time' and 'output' to start from the third sample
time_adjusted = time(3:end);
output_adjusted = output(3:end);

% Plot actual vs estimated outputs
figure;
plot(time_adjusted, output_adjusted, 'b', time_adjusted, estimated_output, 'r--');
legend('Actual Output', 'Estimated Output');
title('Comparison of Actual vs Estimated Output');
xlabel('Time (seconds)');
ylabel('Output');
grid on;
