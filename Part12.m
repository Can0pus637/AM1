
clc
clear
close all

array = [-2 0 0; -1 0 0; 0 0 0; 1 0 0; 2 0 0];
load Xaudio/Xaudio.mat
load Ximage/Ximage.mat



Rxx_au = X_au*X_au' / length(X_au(1,:));
Sd = spv(array, [90,0]);
wopt = Rxx_au \ Sd;


Z = ic_pattern(array, wopt);
plot2d3d(Z, 0:180, 0, 'gain in dB', 'Audio W-H array pattern (90°)');

yt = wopt' * X_au;
soundsc(real(yt), 11025);



Rxx_im = X_im*X_im' / length(X_im(1,:));
Sd = spv(array, [90,0]);
wopt = Rxx_im \ Sd;

yt = wopt' * X_im;
yt = abs(yt);
yt = (yt - min(yt)) * 255/(max(yt) - min(yt)); 

figure(202);
displayimage(yt, image_size, 202, 'Image W-H beamformer output (90°)');

Z = ic_pattern(array, wopt);
plot2d3d(Z, 0:180, 0, 'gain in dB', 'Image W-H array pattern (90°)');




directions = [30, 0; 35, 0; 90, 0];
num_dirs = size(directions,1);


S = spv(array, directions);
sigma2 = 0.0001;
Rmm = eye(3);
Rxx_theoretical = S*Rmm*S' + sigma2*eye(5);

image = [];

for k = 1:num_dirs
    S_dir = spv(array, directions(k,:));
    

    wopt = (Rxx_theoretical \ S_dir) / (S_dir' * (Rxx_theoretical \ S_dir));
    

    X_out = wopt' * X_im;
    image = [image; X_out];
end



for k = 1:num_dirs
    angle = directions(k,1);

    fig = figure(300+k); clf;
    displayimage(image(k,:), image_size, 300+k, ...
        ['Output image at ', num2str(angle), '°']);


    filename = ['image_', num2str(angle), 'deg.eps'];
    print(fig, filename, '-depsc');
end
