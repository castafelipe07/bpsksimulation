# BPSK Communication Link Simulation (MATLAB)

Building a BPSK digital radio link built from scratch in MATLAB and checking each result checked against theory. Currently a work in progress.

## What is does so far (12/16/26)

**Bits to symbols:** Random bits are mapped to BPSK symbols: 0 becomes -1 and 1 becomes +1.  Opposite values keeps the symbols as far apart as possible for the energy spent, and the receiver can decide with a threshold at 0.

**Pulse shaping:** Each symbol is turned into a smooth root-raised-cosine (RRC) pulse instead of a rectangle. Due to rectangular pulses having sharp edges, it spread power into neighboring channels. The RRC pulse keeps the signal inside a defined band.

**Matched filtering:** The receiver applies the same RRC filter allowing the two filters to form a raised cosine, which is zero at every other symbol's sampling time and allowing neighboring symbols to not interfere.

## Parameters

| Parameter | Value |
|---|---|
| Symbol rate | 1,000 symbols/s |
| Samples per symbol | 16 |
| Sample rate | 16,000 samples/s |
| Roll-off factor (beta) | 0.35 |
| Filter span | 6 symbols (97 taps) |

## Results

| Measurement | Result |
|---|---|
| Power outside the band, rectangular pulses | 12.8% |
| Power outside the band, RRC pulses | 0.038% |
| Worst symbol error, transmitter only | 0.259 |
| Worst symbol error, after matched filter | 0.0086 |

RRC pulse shaping cut out-of-band power by about 340x. The matched filter cut interference between symbols by about 30x.

I also compared the roll-off factors and found that a smaller beta ends up using less bandwidth but needs a longer filter to keep interference low.

## Files

| File | What it does |
|---|---|
| `bpskmap.m` | Maps bits to +1/-1 symbols |
| `pulseshape.m` | Upsamples symbols and applies the pulse-shaping filter |
| `RRCshape.m` | Runs the transmitter, matched filter check, and spectrum comparison |
