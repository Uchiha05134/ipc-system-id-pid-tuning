% Define the range of Kp values to test for finding Ku
Kp_test = 0:500:2000;  % Test Kp values from 0 to 200 with increments of 10

% Loop over each Kp value to determine the response
for Kp = Kp_test
    % Create the closed-loop system with current Kp
    sys_cl = feedback(Kp * sys_ct, 1);
    
    % Open a new figure for each step response
    figure;

    step(sys_cl);
    title(['Step Response for Kp = ', num2str(Kp)]);
    
    % Use 'pause' to manually inspect the response for oscillation
    % Press any key to continue after each inspection
    disp('Press any key to continue to the next Kp value...');
    pause;
    
    % Optional: Implement a method to detect oscillation automatically
    % (e.g., check for multiple zero crossings, amplitude, etc.)
    % For now, we rely on manual inspection to proceed.
    
    % Add a break condition if continuous oscillation is observed
    % This step requires your interaction or an oscillation detection algorithm
    % Example (pseudo): if detected_oscillation
    %     Ku = Kp;  % Assume the current Kp is approximately Ku
    %     disp(['Oscillation detected at Kp = ', num2str(Kp)]);
    %     break;  % Exit the loop if oscillation is found
    % end
end

% Output the last Kp value tested (you should replace this logic with the detection of Ku)
disp(['Last Kp tested: ', num2str(Kp)]);
