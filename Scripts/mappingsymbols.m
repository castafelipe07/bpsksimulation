clear;
rng(1);

Rs = 1000; % symbol rate
sps = 16; % samples per symbol
fs = Rs * sps; % sampling rate
N = 20; % number of bits for time plot
bits = randi([0 1],1,N);
symbol = bpskmap(bits);
disp([bits;symbol])
x = repelem(symbol,sps);
t = (0:length(x)-1)/fs;

Nlong = 2000;
xNew = repelem(bpskmap(randi([0 1], 1, Nlong)), sps);
lengthx = length(xNew);
xFFT = fftshift(fft(xNew)); 
f = (-lengthx/2: lengthx/2 - 1) * fs/lengthx
P  = abs(xFFT).^2 / lengthx;   

figure; 
plot(f, 10*log10(P / max(P))); 
grid on;
xlim([-4000 4000]); ylim([-50 0]);
xlabel('Frequency (Hz)'); ylabel('Power (dB)');
title('Spectrum of BPSK with rectangular pulses');

figure;
stem(0:N-1, symbol, 'filled');
grid on;
xlabel("Symbol Indexed"); ylabel("Symbol Value");
title("BPSK Symbols");
ylim([-1.5 1.5]);

figure;
plot(t,x)
grid on;
xlabel("Sample Indexed"); 
ylabel("Symbol Value");
ylim([-1.5 1.5]);
title("BPSK Symbols");



