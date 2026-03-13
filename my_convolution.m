clc
clear

t = 0:70;
T = 20;
sinus = sin(1/T*2*pi*t);
ramp = linspace(0,3.5,length(t));
subplot(3,2,1);
input_signal = sinus + ramp - 0.7;
plot(input_signal,'-o');grid;
xlim([10 70]);

tfiltru = 0:30;
T = 60;
lpf_signal = fir1(90, 0.1, 'low');
subplot(3,2,2);
plot(lpf_signal,'-o');grid;

lpf = fir1(30, 0.1, 'low');
hpf_signal = -lpf;
hpf_signal(30/2+1) = hpf_signal(30/2 + 1) + 1;
subplot(3,2,3);
plot(hpf_signal,'-o');grid;

conv1 = simple_conv(input_signal,lpf_signal);
subplot(3,2,4);
plot(conv1,'-o');grid;

conv2 = simple_conv(input_signal,hpf_signal);
subplot(3,2,5);
plot(conv2,'-o');grid;


function conv = simple_conv(f, g)
    F = [f, zeros(1,length(g))];
    G = [g, zeros(1,length(f))];
    
    for i=1:length(g)+length(f)-1
        C(i)=0;
        for j=1:length(f)
            if(i-j+1>0)
                C(i)=C(i)+F(j)*G(i-j+1);
            end
        end
    end
    conv = C;
end
