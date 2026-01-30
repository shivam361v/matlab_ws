
s = tf('s');

G_core = ((s - 1) * (s - 2) ) / (s * (s + 1));

figure;
rlocus(-G_core);
title('Root Locus for G(s)');
grid on;
set(gca, 'XLim', [-5, 5], 'YLim', [-10, 10]);


% K1 = 1;
% G1 = -K1 * G_core;        
% T1 = feedback(G1, 1);     
% poles_K1 = pole(T1);
% fprintf('Poles for K = 1:\n');
% disp(poles_K1);
% 
% 
% K2 = 2;
% G2 = -K2 * G_core;        
% T2 = feedback(G2, 1);    
% poles_K2 = pole(T2);
% fprintf('Poles for K = 2:\n');
% disp(poles_K2);