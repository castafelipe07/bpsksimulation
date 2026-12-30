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
symbols = bpskmap(bits);
h    = rcosdesign(beta, span, sps, 'sqrt');
x    = pulseshape(symbols, h, sps);
t    = (0:length(x)-1) / fs;
passband_signal   = x .* (sqrt(2) * cos(2*pi*fc*t));

[bits_hat, ys] = freceiver(passband_signal, h, sps, fc, fs, symbolamount);    
fprintf('No noise: %d errors, worst decision error %.4f\n', sum(bits_hat ~= bits), max(abs(ys - symbols)));

EbN0_dB = 6;
r = addnoise(passband_signal, EbN0_dB, symbolamount);
[bits_hat, ys, y] = freceiver(r, h, sps, fc, fs, symbolamount);
nErr = sum(bits_hat ~= bits);
fprintf('Eb/N0 = %d dB: %d errors out of %d bits (BER = %.4f)\n', ...
    EbN0_dB, nErr, symbolamount, nErr/symbolamount);

D = (length(h) - 1) / 2;
figure; hold on; grid on;
for k = 10:300
    c = 1 + 2*D + (k-1)*sps;          
    plot(-sps:sps, y(c-sps : c+sps), 'b');
end
xline(0, '--r');
xlabel('Samples from the decision moment'); ylabel('Matched-filter output');
title(sprintf('Eye diagram at Eb/N0 = %d dB', EbN0_dB));