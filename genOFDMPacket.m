clc
clear

NumFrames = 1;
FFTLength = 64;
NumGuardBandCarriers = [6;5];
NumDataCarriers = 48;
CyclicPrefixLength = 16;
PilotCarrierIndices = [12;26;40;54];
NumOFDMSymInPreamble = 5;
NumBitsPerCharacter = 7;

msgInBits = repmat(randi([0 1], NumDataCarriers, 1),10,1);
PayloadBits = msgInBits(:);

NumOFDMSymbols = ceil(length(PayloadBits)/NumDataCarriers);
NumPadBits = NumDataCarriers * NumOFDMSymbols - length(PayloadBits);

Preamble = double(getOFDMPreambleAndPilot('Preamble', FFTLength, NumGuardBandCarriers));
Pilots = double(getOFDMPreambleAndPilot('Pilot', NumOFDMSymbols));

BPSKMod = comm.BPSKModulator;
DataOFDMMod = comm.OFDMModulator(...
'FFTLength' , FFTLength, ...
'NumGuardBandCarriers', NumGuardBandCarriers, ...
'InsertDCNull', true, ...
'PilotInputPort', true, ...
'PilotCarrierIndices', PilotCarrierIndices, ...
'CyclicPrefixLength', CyclicPrefixLength, ...
'NumSymbols', NumOFDMSymbols);

symPostBPSK = BPSKMod.step([PayloadBits; randi([0 1], NumPadBits, 1)]);
symPostOFDM = DataOFDMMod.step(reshape(symPostBPSK, ...
NumDataCarriers, NumOFDMSymbols), Pilots);
y = repmat([Preamble; symPostOFDM], NumFrames, 1);

%%
%% Generate OFDM Waveform
genOFDMPacket;
% Add random offset
offset = randi([0 1e2]);
y = [zeros(offset,1);y];

%% Schmidl and Cox: Coarse Packet Detection
L = 16; % Short sync field length
m = L; % Distance between fields
N = 300; % Autocorrelation samples
offset = randi([0 1e2]);
M = zeros(N,1);
SNR = [0,5,10];
for SNRindx = 1:length(SNR)
    r = awgn(y,SNR(SNRindx),'measured');
    % Determine timing metric
    for k=1:N
        P = r(k:k+m)' * r(k+L:k+m+L);
        a = abs(y(k+L:k+m+L));
        R = a'*a;
        M(k) = abs(P)^2/(R^2);
    end
    % Plot
    subplot(length(SNR),1,SNRindx);stem(M);
    hold on; stem(offset+1,M(offset+1),'r*'); hold off;
    grid on;xlabel('k');ylabel('M');
    legend('Autocorrelation','True Start');
    title(['SNR: ',num2str(SNR(SNRindx)),'dB']);
end