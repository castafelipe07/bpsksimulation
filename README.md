# BPSK Communication Link Simulation (MATLAB)

A complete BPSK digital radio link built from scratch in MATLAB: transmitter, noisy channel, and receiver, with the measured bit-error rate against theory.

## How it works

**Bits to symbols:** Random bits are mapped to BPSK symbols: 0 becomes -1 and 1 becomes +1. Opposite values keep the symbols as far apart as possible allowing the receiver to decide with a threshold at 0, regardless of the received signal strength.

**Pulse shaping:** Each symbol is shaped into a smooth root raised cosine (RRC) pulse instead of a rectangle. Rectangular pulses have sharp edges that spread power into nearby channels while the RRC pulse keeps the signal inside a 675 Hz band (with a roll of factor of 0.35).

**Carrier modulation:** The shaped signal is multiplied by a 4 kHz carrier (scaled by √2 to keep our energy per bit at 1). Every symbol change flips the carrier by 180°, and the signal occupies about 1,350 Hz around the carrier.

**Noise:** Additive white Gaussian noise is added at a chosen Eb/N0. At 6 dB, each individual sample carries more noise than signal (about -3 dB per-sample SNR).

**Receiver:** The receiver multiplies by the carrier to return to baseband, applies the matched RRC filter, samples once per symbol, and finally decides each bit by sign. The matched filter does three jobs: it removes out-of-band noise, cancels intersymbol interference (the two RRC filters together form a raised cosine), and combines 16 samples per symbol for about 12 dB of gain.

## Parameters

| Parameter | Value |
|---|---|
| Symbol rate | 1,000 symbols/s |
| Samples per symbol | 16 |
| Sample rate | 16,000 samples/s |
| Roll-off factor (beta) | 0.35 |
| Filter span | 6 symbols (97 taps) |
| Carrier frequency | 4 kHz |

## Results

### Pulse shaping and matched filtering

| Measurement | Result |
|---|---|
| Power outside the band, rectangular pulses | 12.8% |
| Power outside the band, RRC pulses | 0.038% |
| Worst symbol error, transmitter only | 0.259 |
| Worst symbol error, after matched filter | 0.0086 |

### Bit-error rate vs. theory

| Eb/N0 (dB) | Simulated BER | Theory | Ratio |
|---|---|---|---|
| 0 | 0.0780 | 0.0787 | 0.99 |
| 2 | 0.0378 | 0.0375 | 1.01 |
| 4 | 0.0126 | 0.0125 | 1.01 |
| 6 | 0.00238 | 0.00239 | 1.00 |
| 7 | 0.000764 | 0.000773 | 0.99 |
| 8 | 0.000162 | 0.000191 | 0.85 |

Monte Carlo simulation with 500,000 bits per point. Simulated BER matched the theoretical Q(√(2Eb/N0))
