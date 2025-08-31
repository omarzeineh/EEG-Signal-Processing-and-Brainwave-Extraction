clear; clc; format compact; close all;

info = edfinfo("SC4001E0-PSG.edf")
eeg = edfread("SC4001E0-PSG.edf");
%eeg.EEGFpz_Cz is a cell array, to access the values of the cells we use curly brackets
%vertcat means vertical concat then we transpose
EEGFpz_Cz = vertcat(eeg.EEGFpz_Cz{:})';

n = length(EEGFpz_Cz)
fs = 3000/30
t = 0:1/fs:(n/3000)*30-1/fs;

EEGFpz_CzFreq = fftshift(fft(EEGFpz_Cz));
Fd = (fs/length(EEGFpz_Cz))*(-n/2+(1/2):n/2-(1/2));
figure
subplot(2,1,1)
plot(t, EEGFpz_Cz)
title("Original Signal")
xlabel("t")
ylabel("EEG(t)")
subplot(2,1,2)
plot(Fd, abs(EEGFpz_CzFreq))
title("Frequency Domain Of Original Signal")
xlabel("f")
ylabel("EEG(f)")
%preprocessing

%Filter for baseline drift (wander)
[b, a] = butter(6, 0.5/(fs/2), 'high');
EEGFpz_CzFiltered = filtfilt(b, a, EEGFpz_Cz);

%Filter for powerline interfernce
[b, a] = iirnotch(Fd(n)/(fs/2), Fd(n)/(fs*30));
EEGFpz_CzFiltered = filtfilt(b, a, EEGFpz_CzFiltered);

EEGFpz_CzFilterdFreq = fftshift(fft(EEGFpz_CzFiltered));

figure
subplot(2,1,1)
plot(t, EEGFpz_CzFiltered)
title("Filtered Signal")
xlabel("t")
ylabel("Filtered EEG(t)")
subplot(2,1,2)
plot(Fd, abs(EEGFpz_CzFilterdFreq))
title("Frequency Domain Of Filtered Signal")
xlabel("f")
ylabel("Filtered EEG(f)")

%Delta
[bd, ad] = butter(6, [0.5/(fs/2) 4/(fs/2)], 'bandpass');
Delta = filtfilt(bd, ad, EEGFpz_CzFiltered);

DeltaFreq = fftshift(fft(Delta));
DeltaPower = (abs(DeltaFreq).^2)/n;

figure
subplot(3,1,1)
plot(t(1:500), Delta(1:500))
title("Delta")
xlabel("t")
ylabel("Delta(t)")
subplot(3,1,2)
plot(Fd, abs(DeltaFreq))
xlabel("f")
ylabel("Delta(f)")
title("Frequency Domain Of Delta")
subplot(3,1,3)
plot(Fd, DeltaPower)
title("Power Spectral Density Of Delta")
xlabel("f")
ylabel("|Delta(f)|^2/n")

%Theta
[bt, at] = butter(9, [4/(fs/2) 8/(fs/2)], 'bandpass');
Theta = filtfilt(bt, at, EEGFpz_CzFiltered);

ThetaFreq = fftshift(fft(Theta));
ThetaPower = (abs(ThetaFreq).^2)/n;

figure
subplot(3,1,1)
plot(t(1:500), Theta(1:500))
title("Theta")
xlabel("t")
ylabel("Theta(t)")
subplot(3,1,2)
plot(Fd, abs(ThetaFreq))
xlabel("f")
ylabel("Theta(f)")
title("Frequency Domain Of Theta")
subplot(3,1,3)
plot(Fd, ThetaPower)
title("Power Spectral Density Of Theta")
xlabel("f")
ylabel("|Theta(f)|^2/n")


%Alpha
[ba, aa] = butter(10, [8/(fs/2) 12/(fs/2)], 'bandpass');
Alpha = filtfilt(ba, aa, EEGFpz_CzFiltered);

AlphaFreq = fftshift(fft(Alpha));
AlphaPower = (abs(AlphaFreq).^2)/n;

figure
subplot(3,1,1)
plot(t(1:500), Alpha(1:500))
title("Alpha")
xlabel("t")
ylabel("Alpha(t)")
subplot(3,1,2)
plot(Fd, abs(AlphaFreq))
xlabel("f")
ylabel("Alpha(f)")
title("Frequency Domain Of Alpha")
subplot(3,1,3)
plot(Fd, AlphaPower)
title("Power Spectral Density Of Alpha")
xlabel("f")
ylabel("|Alpha(f)|^2/n")

%Beta
[bb, ab] = butter(20, [12/(fs/2) 35/(fs/2)], 'bandpass');
Beta = filtfilt(bb, ab, EEGFpz_CzFiltered);

BetaFreq = fftshift(fft(Beta));
BetaPower = (abs(BetaFreq).^2)/n;

figure
subplot(3,1,1)
plot(t(1:500), Beta(1:500))
title("Beta")
xlabel("t")
ylabel("Beta(t)")
subplot(3,1,2)
plot(Fd, abs(BetaFreq))
xlabel("f")
ylabel("Beta(f)")
title("Frequency Domain Of Beta")
subplot(3,1,3)
plot(Fd, BetaPower)
title("Power Spectral Density Of Beta")
xlabel("f")
ylabel("|Beta(f)|^2/n")

%Gamma
[bg, ag] = butter(20, 35/(fs/2), 'high');
Gamma = filtfilt(bg, ag, EEGFpz_CzFiltered);

GammaFreq = fftshift(fft(Gamma));
GammaPower = (abs(GammaFreq).^2)/n;

figure
subplot(3,1,1)
plot(t(1:500), Gamma(1:500))
title("Gamma")
xlabel("t")
ylabel("Gamma(t)")
subplot(3,1,2)
plot(Fd, abs(GammaFreq))
xlabel("f")
ylabel("Gamma(f)")
title("Frequency Domain Of Gamma")
subplot(3,1,3)
plot(Fd, GammaPower)
title("Power Spectral Density Of Gamma")
xlabel("f")
ylabel("|Gamma(f)|^2/n")