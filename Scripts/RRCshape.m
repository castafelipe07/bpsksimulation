clear; close all; clc;
rng(1);

Rs = 1000;  sps = 16;  fs = Rs * sps;
beta = 0.35;  span = 6;

bits    = [1 0 1 1 0 0 1 0 1 1 1 0 0 1 0 1 0 0 1 1];   
symbols = bpskmap(bits);                   
h       = rcosdesign(beta, span, sps, 'sqrt');
x       = pulseshape(symbols, h, sps);     

N  = length(symbols);
D  = (length(h) - 1) / 2;
t  = (0:length(x)-1) / fs;
tk = (D + (0:N-1)*sps) / fs;

figure; plot(t*1e3, x, 'LineWidth', 1.2); hold on; grid on;
stem(tk*1e3, symbols * max(h), 'r');
xlabel('Time (ms)'); ylabel('Amplitude');
title('Your bits -> bpskmap -> pulseshape (RRC)');

xs = x(1 + D + (0:N-1)*sps) / max(h);
fprintf('Transmitter: worst sample error %.3f\n', max(abs(xs - symbols)));

y  = conv(x, h);
ys = y(1 + 2*D + (0:N-1)*sps);
fprintf('After matched filter: worst sample error %.4f\n', max(abs(ys - symbols)));

Nlong  = 2000;
sl     = bpskmap(randi([0 1], 1, Nlong));
x_rect = repelem(sl, sps);
x_rrc  = pulseshape(sl, h, sps);

L  = length(x_rrc);
f  = (-L/2 : L/2-1) * fs / L;
Pr = abs(fftshift(fft(x_rect, L))).^2;
Ps = abs(fftshift(fft(x_rrc,  L))).^2;

figure; plot(f, 10*log10(Pr/max(Pr)), f, 10*log10(Ps/max(Ps))); grid on;
xlim([-4000 4000]); ylim([-70 3]);
legend('Rectangular', 'RRC'); xlabel('Frequency (Hz)'); ylabel('Power (dB)');
title('Rectangular vs RRC (single FFT)');

[Pr, f] = pwelch(x_rect, hamming(1024), 512, 1024, fs, 'centered');
[Ps, ~] = pwelch(x_rrc,  hamming(1024), 512, 1024, fs, 'centered');

figure; plot(f, 10*log10(Pr/max(Pr)), f, 10*log10(Ps/max(Ps)), 'LineWidth', 1.2); grid on;
xlim([-4000 4000]); ylim([-70 3]); xline([-675 675], '--');
legend('Rectangular', 'RRC', '\pm675 Hz'); xlabel('Frequency (Hz)'); ylabel('Power (dB)');
title('Rectangular vs RRC (Welch, averaged)');

outside = @(P, B) sum(P(abs(f) > B)) / sum(P);
fprintf('Rectangular: %5.2f%% outside 1000 Hz, %5.2f%% outside 675 Hz\n', ...
    100*outside(Pr, 1000), 100*outside(Pr, 675));
fprintf('RRC:         %5.3f%% outside 675 Hz\n', 100*outside(Ps, 675));

for b = [0.1 0.35 1]
    hb  = rcosdesign(b, span, sps, 'sqrt');
    rcb = conv(hb, hb);
    cb  = (length(rcb) + 1) / 2;
    isi = max(abs(rcb(cb + (1:span)*sps)));   
    fprintf('beta = %.2f: bandwidth %4.0f Hz, worst ISI %.4f\n', b, (1+b)*Rs/2, isi);
end