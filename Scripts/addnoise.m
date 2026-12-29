function [r, sigma] = addnoise(xp, EbN0_dB, symbolamount)
Eb    = sum(xp.^2) / symbolamount;         
N0    = Eb / 10^(EbN0_dB/10);      
sigma = sqrt(N0 / 2);               
r     = xp + sigma * randn(size(xp));
end