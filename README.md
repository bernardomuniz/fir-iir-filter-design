# FIR & IIR Filter Design

![MATLAB](https://img.shields.io/badge/MATLAB-Filter%20Designer-0076A8?logo=mathworks&logoColor=white)
![Typst](https://img.shields.io/badge/Report-Typst-239DAD?logo=typst&logoColor=white)

Design and comparison of digital band-pass filters to isolate three close tones (**750, 850 and 900 Hz**) from a signal sampled at **8 kHz**. Each tone was isolated with **7 different filters**, 4 FIR and 3 IIR, designed in MATLAB's Filter Designer (fdatool) and tested in MATLAB.

Final project of the **Digital Signal Processing** course of the Telecommunications Engineering program at IFSC São José.

## The problem

The input is the sum of three sinusoids only 50 to 100 Hz apart:

$$s(t) = \sin(2\pi \cdot 750\,t) + \sin(2\pi \cdot 850\,t) + \sin(2\pi \cdot 900\,t), \qquad F_s = 8\ \text{kHz}$$

![Input signal in time and frequency](report/plotdosinal.png)

The pass band of each filter is centered on its tone using the geometric mean $f_c = \sqrt{f_i \cdot f_s}$. Fixing the lower edge $f_i$, the upper edge is $f_s = f_c^2 / f_i$:

| Tone | Band |
|:---:|:---:|
| 750 Hz | 725 – 775 Hz |
| 850 Hz | 825 – 875 Hz |
| 900 Hz | 875 – 925 Hz |

The same band was used for all 7 filters of each tone, so the designs can be compared under the same conditions. For the 750 Hz tone, for example, the specification was a 740–760 Hz pass band (1 dB ripple) with 40 dB of attenuation below 725 Hz and above 775 Hz.

## Results

Filter order needed for each design:

| Filter | Type | 750 Hz | 850 Hz | 900 Hz |
|---|:---:|:---:|:---:|:---:|
| Blackman window | FIR | 240 | 670 | 640 |
| Hamming window | FIR | 175 | 490 | 465 |
| Kaiser window | FIR | 790 | 485 | 795 |
| Rectangular window | FIR | 630 | 795 | 790 |
| Butterworth | IIR | 12 | 12 | 12 |
| Chebyshev | IIR | 8 | 8 | 8 |
| **Elliptic** | IIR | **6** | **6** | **6** |

- The **elliptic** filter met the specification with **order 6** for all three tones, the lowest of all designs.
- The best FIR design (**Hamming** window) needed order **175 to 490**, 29 to 82 times higher than the elliptic filter.
- Among the IIR filters, Chebyshev needed order 8 and Butterworth order 12.

The IIR orders are the minimum computed by Filter Designer (*Minimum order*). The FIR orders were set manually (*Specify order*) until each filter isolated its tone.

**Elliptic filter for the 750 Hz tone:** order 6, and only the 750 Hz component remains after filtering.

![Elliptic filter design in Filter Designer](report/750/Ellip/fig3.png)

![Spectrum before and after the elliptic filter](report/750/Ellip/fig2.png)

## Repository structure

```
matlab/
  signal_analysis.m    builds the test signal and plots it in time and frequency
  fir_filter_test.m    applies an exported FIR filter and plots the spectra
  iir_filter_test.m    applies an exported IIR filter and plots the spectra
report/
  report.pdf           full report (Portuguese), with every design and plot
  report.typ           Typst source of the report
  750/ 850/ 900/       figures of each design, by tone and filter
```

## How to run

1. Run `matlab/signal_analysis.m` to generate and plot the test signal.
2. Open Filter Designer (`filterDesigner`, formerly `fdatool`) and design a band-pass filter for one of the bands above.
3. Export the coefficients with **File > Export > Workspace**: `Num_FDATOOL` for FIR filters, or `Num_FDATOOL` and `Den_FDATOOL` for IIR filters.
4. Run `matlab/fir_filter_test.m` or `matlab/iir_filter_test.m` to filter the signal and compare the spectra.

To rebuild the report, install [Typst](https://typst.app) and run `typst compile report/report.typ`.

## License

[MIT](LICENSE)
