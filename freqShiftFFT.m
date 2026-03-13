clc
clear

fs = 1e6;
samplesPerSymbol = 1;
frameSize = 2^8;
modulationOrder = 2;
filterOversample = 4;
filterSymbolSpan = 8;

frequencyOffsetHz = 1e5;

data = randi([0 samplesPerSymbol], frameSize, 1);
mod = comm.BPSKModulator();
modulatedData = mod(data);

TxFlt = comm.RaisedCosineTransmitFilter('OutputSamplesPerSymbol',...
filterOversample, 'FilterSpanInSymbols', filterSymbolSpan);
filteredData = TxFlt(modulatedData);
% Shift signal in frequency
t = 0:1/fs:(frameSize*filterOversample-1)/fs;
freqShift = exp(1i.*2*pi*frequencyOffsetHz*t.');
offsetData = filteredData.*freqShift;
plot(real(offsetData)+imag(offsetData));hold;plot(real(filteredData));

