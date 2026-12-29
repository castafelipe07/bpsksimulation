clear; close all; clc;
rng(1);

Rs = 1000;  
sps = 16;  
fs = Rs * sps;
beta = 0.35;  
span = 6;
fc = 4000;                                

bits = randi([0 1], 1, 20);
symbols = bpskmap(bits);
h = rcosdesign(beta, span, sps, 'sqrt');
x = pulseshape(symbols, h, sps);    
t = (0:length(x)-1) / fs;

carriersign= sqrt(2) * cos(2*pi*fc*t);   
passband_signal = x .* carriersign; 

figure; 
plot(t*1e3, passband_signal); 
hold on; 
grid on;
plot(t*1e3,  sqrt(2)*x, '--', 'LineWidth', 1.2);   
plot(t*1e3, -sqrt(2)*x, '--', 'LineWidth', 1.2);   
xlim([3 10]);
xlabel('Time (ms)'); ylabel('Amplitude');
title('BPSK on a 4 kHz carrier');
legend('Passband signal', 'Envelope (±√2 baseband)');

Nlong = 5000;
sl  = bpskmap(randi([0 1], 1, Nlong));
xl  = pulseshape(sl, h, sps);
tl  = (0:length(xl)-1) / fs;
passband_signal2 = xl .* (sqrt(2) * cos(2*pi*fc*tl));
passband_signal2plain = xl .* cos(2*pi*fc*tl);           

fprintf('Energy per symbol, baseband:     %.3f\n', sum(xl.^2)  / Nlong);
fprintf('Energy per symbol, with sqrt(2): %.3f\n', sum(passband_signal2.^2) / Nlong);
fprintf('Energy per symbol, plain cos:    %.3f\n', sum(passband_signal2plain.^2) / Nlong);

[Pbaseband, f] = pwelch(xl,  hamming(1024), 512, 1024, fs, 'centered');
[Ppassband, ~] = pwelch(passband_signal2, hamming(1024), 512, 1024, fs, 'centered');

figure;
plot(f, 10*log10(Pbaseband/max(Pbaseband)), f, 10*log10(Ppassband/max(Ppassband)), 'LineWidth', 1.2); 
grid on;
ylim([-70 3]); xline([-fc fc], '--k');
xlabel('Frequency (Hz)'); ylabel('Power (dB, relative to peak)');
legend('Baseband', 'Passband', '±f_c');
title('Multiplying by the carrier shifts the spectrum to ±4 kHz');