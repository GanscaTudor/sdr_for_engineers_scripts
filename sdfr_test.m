clc
clear

deltat = 1e-8;
fs = 1/deltat;
t = 0:deltat:1e-5-deltat;
fundamental = 3959297;
x = 10e-3*sin(2*pi*fundamental*t);
plot(x);
r = sfdr(x,fs);
sfdr(x,fs);

%% 
bits = 2^11;
fundamental = 4e6;
t = 0:deltat:1e-4-deltat;
ran = rand(1,length(t))-0.5;
x = round(bits*sin(2*pi*fundamental*t) + ran)/bits;
sfdr(x,fs);
r = sfdr(x,fs);