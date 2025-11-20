


array=[-2 0 0; -1 0 0; 0 0 0; 1 0 0; 2 0 0];
directions = [30, 0; 35, 0 ; 90, 0];


S = spv(array,directions);

sigma2 = 0.0001;
sigma2_alt = 0.1; 
SNR_dB = 10*log10(1 / sigma2);
SNR_dB_alt = 10*log10(1 / sigma2_alt);
Rmm = eye(3);
Rxx_theoretical = S*Rmm*S' + sigma2*eye(5,5);
Rxx_theoretical_alt = S*Rmm*S' + sigma2_alt*eye(5,5);

load Xaudio/Xaudio.mat
load Ximage/Ximage.mat



Rxx_au = X_au*X_au' / length(X_au(1,:));
Rxx_im = X_im*X_im' / length(X_im(1,:));


directions = [];
Rmm = [];
S = [];
sigma2 = [];


Sd = spv(array, [90,0]);
wopt = inv(Rxx_theoretical) * Sd;
Z = ic_pattern(array, wopt);
plot2d3d(Z,[0:180],0,'gain in dB',['Theoretical W-H array pattern, SNR=',num2str(SNR_dB),'dB']);


wopt = inv(Rxx_theoretical_alt) * Sd;
Z = ic_pattern(array, wopt);
plot2d3d(Z,[0:180],0,'gain in dB',['Theoretical W-H array pattern, SNR=',num2str(SNR_dB_alt),'dB']);
print(gcf, 'figure_name.eps', '-depsc');

