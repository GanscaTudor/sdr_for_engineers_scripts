clc
clear

sequenceLength = 13;
hbCode = comm.BarkerCode("Length",7,"SamplesPerFrame",sequenceLength);
seq = hbCode();
gapLen = 100;
gapLenEnd = 200;
gen = @(Len) 2*randi([0 1], Len, 1) - 1;
y = [gen(gapLen);seq;gen(gapLenEnd)];
corr = xcorr(y,seq);
L = length(corr);
[v,i] = max(corr);
plot(corr);