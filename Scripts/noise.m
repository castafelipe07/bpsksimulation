clear; close all; clc;
rng(1);
Rs = 1000;
sps = 16;
fs = Rs * sps;
fc = 4000;
beta = 0.35;  
span = 6;

symbolamount = 5000;
bits = randi([0 1], 1, symbolamount);
h    = rcosdesign(beta, span, sps, 'sqrt');
x    = pulseshape(bpskmap(bits), h, sps);
t    = (0:length(x)-1) / fs;
passbandsignal   = x .* (sqrt(2) * cos(2*pi*fc*t));

EbN0_dB = 6;
[r, sigma] = addnoise(passbandsignal, EbN0_dB, symbolamount);

rnoise   = r - passbandsignal;                               
Eb      = sum(passbandsignal.^2) / symbolamount;
N0_meas = 2 * var(rnoise);        
fprintf('Target Eb/N0: %.2f dB   Measured: %.2f dB\n', EbN0_dB, 10*log10(Eb / N0_meas));
fprintf('Per-sample SNR: %.2f dB\n', 10*log10(mean(passbandsignal.^2) / sigma^2));

figure; plot(t*1e3, r, 'Color', [0.6 0.6 0.6]); 
hold on; 
grid on;
plot(t*1e3, passbandsignal, 'LineWidth', 1.2);
xlim([3 10]);
xlabel('Time (ms)'); ylabel('Amplitude');
legend('Received (signal + noise)', 'Transmitted');
title('BPSK at Eb/N0 = 6 dB');