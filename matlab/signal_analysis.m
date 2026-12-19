% signal_analysis.m
% Builds the test signal s(t) = sin(2*pi*750t) + sin(2*pi*850t) + sin(2*pi*900t),
% sampled at Fs = 8 kHz for 2 s, and plots it in time and frequency (FFT).

clear all


%Ordem do sinal
M=71;


tmin=0;
tmax=2;
Fs=8000; %Frequencia de amostragem
Ts= 1/Fs; %Período de amostragem


L=(tmax-tmin)/Ts;
t=0:Ts:tmax-Ts;
s=sin(2*pi*750*t)+ sin(2*pi*850*t) + sin(2*pi*900*t);
S=fft(s);
S=abs(2*S/L);
S=fftshift(S);
freq= Fs*(-(L/2):(L/2)-1)/L;



%Graficos do sinal
figure(1)
subplot(3,1,1),plot(t,s);
title('Sinal')
xlabel('t')
ylabel('s(t)')
subplot(3,1,2),plot(freq,S)
title('Espectro de Amplitude de s(t)')
xlabel('f (Hz)')
ylabel('|S(f)|')
