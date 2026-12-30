function [predictedbits, ys, y] = freceiver(r, h, sps, fc, fs, symbolamount)
t  = (0:length(r)-1) / fs;
v  = r .* (sqrt(2) * cos(2*pi*fc*t));  
y  = conv(v, h);                        
D  = (length(h) - 1) / 2;
ys = y(1 + 2*D + (0:symbolamount-1)*sps);       
predictedbits = double(ys > 0);              
end