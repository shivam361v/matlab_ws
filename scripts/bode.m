% MATLAB Program to Draw Bode Plots for Question 7
% Clears environment
clear; clc; close all;

%% System (a)
% G(s) = (s + 20) / [(s + 1)(s + 7)(s + 50)]
num_a = [1 20];
den_a = conv([1 1], conv([1 7], [1 50]));
sys_a = tf(num_a, den_a);

figure;
bode(sys_a);
grid on;
title('Bode Plot for System (a): (s+20) / (s+1)(s+7)(s+50)');
% Add Asymptotic Slopes info text
annotation('textbox', [0.15, 0.15, 0.3, 0.1], 'String', ...
    {'Corners: 1, 7, 20, 50 rad/s', 'Start Magnitude: -25 dB'}, ...
    'FitBoxToText','on', 'BackgroundColor', 'white');

%% System (b)
% G(s) = K(s + 5) / [s(s^2 + 4s + 25)]
% Assuming K = 10 for visualization (You can change this)
K = 10; 
num_b = K * [1 5];
den_b = conv([1 0], [1 4 25]);
sys_b = tf(num_b, den_b);

figure;
bode(sys_b);
grid on;
title(['Bode Plot for System (b) with K=', num2str(K)]);
% Add Resonance info text
annotation('textbox', [0.15, 0.15, 0.3, 0.1], 'String', ...
    {'Resonance at w = 5 rad/s', 'Damping ratio = 0.4'}, ...
    'FitBoxToText','on', 'BackgroundColor', 'white');

%% System (c)
% G(s) = 1 / [s(s + 2)(s + 4)]
num_c = 1;
den_c = conv([1 0], conv([1 2], [1 4]));
sys_c = tf(num_c, den_c);

figure;
bode(sys_c);
grid on;
title('Bode Plot for System (c): 1 / s(s+2)(s+4)');
annotation('textbox', [0.15, 0.15, 0.3, 0.1], 'String', ...
    {'Corners: 2, 4 rad/s', 'Intersection at w=0.125 rad/s'}, ...
    'FitBoxToText','on', 'BackgroundColor', 'white');

% Print completion message
fprintf('Bode plots generated successfully.\n');