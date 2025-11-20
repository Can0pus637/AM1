
clc
clear
close

array=[-2 0 0; -1 0 0; 0 0 0; 1 0 0; 2 0 0];
directions = [30, 0; 35, 0 ; 90, 0];
Z = ic_pattern(array);  
figure(1);
plot2d3d(Z,[0:180],0,'gain in dB','initial pattern');
print(gcf, 'initial_pattern', '-depsc'); 



S = spv(array,directions);

sigma2 = 0.0001; 
Rmm = eye(3);
Rxx_theoretical = S*Rmm*S' + sigma2*eye(5,5) 

eig_theoretical = eig(Rxx_theoretical)