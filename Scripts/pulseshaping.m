clear; 
addpath('Source');
rng(1);

Rs = 1000; % symbol rate
sps = 16; % samples per symbol
fs = sps * Rs; % samples per second
N = 20; % symbols for time plot
beta = 0.35; % roll off factor
span = 6; % filter length (symbols)

h = rcosdesign(beta, span, sps, 'sqrt'); % RRC 
fprintf("Taps: %d Energy: %.4f Peak: %.4f\n", length(h), sum(h.^2), max(h))

delay = (length(h)-1) / 2;
time = (-delay : delay) / sps;

figure;
plot(time, h ,'.-');
grid on; 
xlabel('Time(Symbols)');
ylabel("h[n]");
title("RRC Pulse with Beta = 0.35, span = 6");

rc = conv(h,h)
c = (length(rc)+1) / 2;
timerc = ((1:length(rc))-c) / sps;
k = -span:span;
idx = c + k*sps;

figure; 
plot(timerc, rc); 
hold on; 
grid on;
stem(k, rc(idx), 'filled');
xlabel('Time (symbols)'); ylabel('Amplitude');
title('RRC * RRC = raised cosine: zero at every other symbol time');