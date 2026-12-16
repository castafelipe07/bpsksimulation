function x = pulseshape(symbols, h, sps)
%PULSESHAPE  Upsample symbols by sps, then filter with pulse h.
up = zeros(1, length(symbols) * sps);  
up(1:sps:end) = symbols;                
x = conv(up, h);                      