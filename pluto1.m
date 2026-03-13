
rx = sdrrx('Pluto');


%% Template 1

framesToCollect = 2^7;
frameSize = 20000;

data = zeros(frameSize, framesToCollect);

for frame = 1:framesToCollect
    [d,valid,of] = rx();
    if ~valid
        warning('Data invalid');
    elseif of 
        warning('Overflow');
    else
        data(:,frame) = d;
    end
end

sa1 = spectrumAnalyzer;

for frame = 1:framesToCollect
    sa1(data(:,frame));
end

bfw = comm.BasebandFileWriter('PlutoData.bb', rx.BasebandSampleRate,rx.CenterFrequency);
% Save data as a column
bfw(data(:));
bfw.release();

%% Template 2

bfr = comm.BasebandFileReader(bfw.Filename, 'SamplesPerFrame', frameSize);

sa2 = spectrumAnalyzer;
for frame = 1:framesToCollect
    sa2(bfr());
end
