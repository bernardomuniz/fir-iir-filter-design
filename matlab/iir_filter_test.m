% iir_filter_test.m
% Applies an IIR band-pass filter (Butterworth, Chebyshev or Elliptic) designed
% in MATLAB's Filter Designer (fdatool) to the test signal and plots the
% original and filtered spectra.
%
% Before running: design the filter in Filter Designer and use
% File > Export > Workspace, exporting the coefficients as
% Num_FDATOOL and Den_FDATOOL (choose "Coefficients", not "Objects").

close all
den_low = Den_FDATOOL;
num_low = Num_FDATOOL;
den_high = Den_FDATOOL;
num_high = Num_FDATOOL;

tmin = 0;             
tmax = 2;
Fs=8000;
Ts=1/Fs;
L=(tmax-tmin)/Ts;

t=0:Ts:tmax-Ts;             
s = sin(2*pi*750*t) + sin(2*pi*850*t) + sin(2*pi*900*t);
S = fft(s);
S = abs(2*S/L);
S = fftshift(S);  

figure,freqz(num_low,den_low);
s_f_low = filter(num_low,den_low,s);
S_F_low = fft(s_f_low);
S_F_low = abs(2*S_F_low/L);
S_F_low=fftshift(S_F_low);      

figure,freqz(num_high,den_high);
 
s_f_high = filter(num_high,den_high,s);
S_F_high = fft(s_f_high);
S_F_high = abs(2*S_F_high/L);
S_F_high=fftshift(S_F_high);      

%% Gráficos
freq = Fs*(-(L/2):(L/2)-1)/L;
subplot(4,1,1),plot(t,s);
title('Sinal')
xlabel('t')
ylabel('s(t)')
subplot(4,1,2),plot(freq,S)
title('Espectro de Amplitude de s(t)')
xlabel('f (Hz)')
ylabel('|S(f)|')
subplot(4,1,3),plot(freq,S_F_low)
title('Espectro de Amplitude do sinal Filtrado - baixa frequência')
xlabel('f (Hz)')
ylabel('|S(f)|')
subplot(4,1,4),plot(freq,S_F_high)
title('Espectro de Amplitude do sinal Filtrado - alta frequência')
xlabel('f (Hz)')
ylabel('|S(f)|')
