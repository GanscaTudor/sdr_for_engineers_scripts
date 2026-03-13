clc
clear

h = [0.5; 1 ;-0/6];
mu = 0.01;
trainingSamples = 1000;
x = sign(randn(trainingSamples,1));
r = filter(h,1,x);
L = length(h);
h_hat = zeros(L,1);
for n = L:trainingSamples
    in = x(n:-1:n-L+1);
    y = h_hat'*in;
    e = r(n)-y;
    h_hat = h_hat + mu*conj(e)*in;
end

Fs = 1e6; N = 64;
htrue=freqz(h,1,N,Fs,'whole');
[hb,we]=freqz(h_hat,1,N,Fs,'whole');
semilogy(we,abs(hb),'b')
hold on;semilogy(we,abs(htrue),'bo');hold off
grid on;xlabel('Frequency (Hz)');ylabel('Magnitude');
legend('Channel Est','Channel Actual','Location','Best');