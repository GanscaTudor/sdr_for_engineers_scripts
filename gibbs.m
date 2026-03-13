clc
clear

max = 20;
fs = 1000;

for i = 1:2:max
    wave = dsp.SineWave(1/i, i*2*pi,0, 'SamplesPerFrame',1000,'SampleRate',fs);
    y = wave();
    if i == 1
        wavesum = y;
    else 
        wavesum = wavesum + y;
    end
    plot(wavesum());hold;
    pause(.5);
end