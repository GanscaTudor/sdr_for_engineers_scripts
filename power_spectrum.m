clc
clear

fs = 500;
t = 0:1/fs:5-1/fs;
freq = 0:fs/length(t):fs-1/fs;
A = [1 4];
f = [100; 110];

xn = A*sin(2*pi*f*t);
N = length(xn);

xk = abs(fft(xn))/N;
xk = xk(1:N/2+1);
xk(2:end-1) = 2*xk(2:end-1);

plot(freq(1:N/2+1),xk, 'LineWidth',3);
grid on;

