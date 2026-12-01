# Validation and limitations

## Repository edition

The package preserves the existing Gen audio graph and exported DSP. The Max wrapper has its captions and nonfunctional button labels removed. The standalone application's physical RGB output is limited to one cyan module. Generated-code and runtime licensing notices remain intact.

The build and host-check results are recorded in `tests/results.json`. The firmware checksum and source provenance are stored under `firmware/`. Repository validation checks Max/Gen JSON, patch-cord endpoints, missing local documentation links and unwanted files. Host DSP tests exercise six solo voices, all 63 non-empty touch masks, the 16 four-knob corners and light-filter endpoints.

These are software checks. They do not establish that the newly packaged binary has been flashed, that every electrode is stable, or that the hardware meets the audio callback deadline under every condition. The on-board firmware retains a computation-overload mute and invalid-output checks.

## Development observations

- The standalone prototype produced sound; touch and knob response was reported during development.
- Large background noise remained after the contacts were released. A test that forced the final audio samples to zero changed it only slightly. The external analog/recording chain therefore remains relevant; a precise cause was not confirmed.
- The sound was recorded through a microphone input. This is not a verified line-level recording setup.
- Power-bank operation was attempted but did not yield a confirmed successful audio test.
- Light-controlled tone is implemented, but was not shown in the final demonstration recording.
- Black Hole is an independent voice in the source. Its silence or low audibility in a particular recorded gesture is not evidence of a required two-contact mode.

## Embedded and desktop differences

The embedded configuration runs at 32 kHz, giving a 16 kHz Nyquist frequency. Single-precision arithmetic and lookup tables differ from the desktop implementation. Smoothing specified in samples changes duration with sample rate, while delay lengths explicitly derived from time behave differently. Listening comparisons should account for these differences and the recording chain.

## Hardware archive

The schematic, PCB, BOM and placement documents represent earlier development. They are not approved fabrication or procurement files for the current six-contact instrument.
