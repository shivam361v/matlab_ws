% Control Systems Stability Analysis Program
% Solves for Systems 1, 2, and 3 with K = 1000, 100, and 0.01
% Displays Nyquist Plots and prints Stability Margins

clear; clc; close all;

% Define the K values to test
K_values = [1000, 100, 0.01];

% Define Systems (Numerator and Denominator structure without K)
% System 1: G(s) = K / [(s+2)(s+4)(s+6)]
sys1.num = 1; 
sys1.den = conv([1 2], conv([1 4], [1 6]));
sys1.name = 'System 1: K / (s+2)(s+4)(s+6)';

% System 2: G(s) = K(s^2 - 4s + 13) / [s(s+2)(s+4)]
sys2.num = [1 -4 13];
sys2.den = conv([1 0], conv([1 2], [1 4]));
sys2.name = 'System 2: K(s^2 - 4s + 13) / s(s+2)(s+4)';

% System 3: G(s) = K(s-1)(s-2) / [(s+1)(s+2)]
sys3.num = conv([1 -1], [1 -2]);
sys3.den = conv([1 1], [1 2]);
sys3.name = 'System 3: K(s-1)(s-2) / (s+1)(s+2)';

% Group systems into a cell array for iteration
systems = {sys1, sys2, sys3};

% Loop through each system
for s_idx = 1:length(systems)
    current_sys = systems{s_idx};
    
    % Create a new figure for each system
    figure('Name', current_sys.name, 'NumberTitle', 'off');
    sgtitle(current_sys.name);
    
    fprintf('\n--------------------------------------------------\n');
    fprintf('Analysis for %s\n', current_sys.name);
    fprintf('--------------------------------------------------\n');
    fprintf('%-10s | %-15s | %-15s | %-10s\n', 'K Value', 'Gain Margin', 'Phase Margin', 'Status');
    fprintf('--------------------------------------------------\n');
    
    for k_idx = 1:length(K_values)
        K = K_values(k_idx);
        
        % Construct Transfer Function
        num = K * current_sys.num;
        den = current_sys.den;
        G = tf(num, den);
        
        % Calculate Margins
        [Gm, Pm, Wcg, Wcp] = margin(G);
        Gm_dB = 20*log10(Gm);
        
        % Determine Stability (Basic check based on margins for stable open-loop poles)
        % Note: System 2 and 3 require careful interpretation of Nyquist, 
        % but margin() gives a good standard indicator for negative feedback.
        isStable = 'Unstable';
        
        % Stability Logic for Printout
        if s_idx == 3
            % System 3 is special (Unit circle magnitude). 
            % Stable if K < 1.
            if K < 1
                isStable = 'Stable';
            else
                isStable = 'Unstable';
            end
            % Fix infinite PM display for System 3
            if K < 1
                Pm = Inf; 
            end
        else
            % Standard Margin Logic (simplified)
            if (Gm_dB > 0) && (Pm > 0)
                isStable = 'Stable';
            elseif isinf(Gm_dB) && Pm > 0 % Case where it never crosses -180
                 isStable = 'Stable';
            else
                isStable = 'Unstable';
            end
        end

        % Print Results
        if isinf(Gm_dB)
            Gm_str = 'Inf dB';
        else
            Gm_str = sprintf('%.2f dB', Gm_dB);
        end
        
        if isinf(Pm)
            Pm_str = 'Inf deg';
        else
            Pm_str = sprintf('%.2f deg', Pm);
        end
        
        fprintf('%-10.2f | %-15s | %-15s | %-10s\n', K, Gm_str, Pm_str, isStable);
        
        % Plot Nyquist
        subplot(1, 3, k_idx);
        nyquist(G);
        title(sprintf('K = %.2f', K));
        grid on;
        
        % Adjust axis for better visibility if needed
        if K == 0.01
             axis([-2 2 -2 2]); % Zoom in for small K
        end
    end
    fprintf('--------------------------------------------------\n');
end