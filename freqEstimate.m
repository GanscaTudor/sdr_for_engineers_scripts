clc
clear

fs = 1e3;
fc = 30;
N = 1e3;
t = 0:1/fs:(N-1)/fs; 
r = cos(2*pi*fc*t);
i = sin(2*pi*fc*t);
y = hilbert(r);

phaseEstHib = unwrap(angle(y))*fs/(2*pi); freqEstHib = diff(phaseEstHib);
phaseEstCW = unwrap(atan2(i,r))*fs/(2*pi); freqEstCW = diff(phaseEstCW);
tDiff = t(1:end-1);

plot(phaseEstCW);grid;hold;
plot(phaseEstHib);