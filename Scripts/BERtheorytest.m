clear; close all; clc;
rng(1);
Rs = 1000;  
sps = 16;  
fs = Rs * sps;  
fc = 4000;
beta = 0.35;  
span = 6;
h = rcosdesign(beta, span, sps, 'sqrt');
EbN0_list = 0:1:8;
ber_sim   = zeros(size(EbN0_list));
N = 500000;

for i = 1:length(EbN0_list)
    bits = randi([0 1], 1, N);
    x    = pulseshape(bpskmap(bits), h, sps);         
    t    = (0:length(x)-1) / fs;
    passbandsignal   = x .* (sqrt(2) * cos(2*pi*fc*t));
    r    = addnoise(passbandsignal, EbN0_list(i), N);            
    bits_hat = freceiver(r, h, sps, fc, fs, N);     
    ber_sim(i) = mean(bits_hat ~= bits);               
    fprintf('Eb/N0 = %d dB: BER = %.2e\n', EbN0_list(i), ber_sim(i));
end

EbN0_fine  = 0:0.1:9;
ber_theory = 0.5 * erfc(sqrt(10.^(EbN0_fine/10)));    

figure;
semilogy(EbN0_fine, ber_theory, 'LineWidth', 1.5); hold on; grid on;
semilogy(EbN0_list, ber_sim, 'o', 'MarkerSize', 8, 'LineWidth', 1.5);
xlabel('E_b/N_0 (dB)'); ylabel('Bit-error rate');
legend('Theory: Q(\surd(2E_b/N_0))', 'Simulation');
title('BPSK bit-error rate: simulation vs. theory');
ylim([1e-5 1]);
