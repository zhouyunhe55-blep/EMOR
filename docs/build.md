# Build and flash

## Prebuilt firmware

`firmware/releases/EMOR.bin` is the standalone, single-cyan-indicator build for Daisy Seed3. `SHA256SUMS` records its checksum. This edition has been compiled after removing the unused lamp output; it has not been flashed to the physical instrument as part of repository packaging.

Use the [Daisy firmware programmer](https://flash.daisy.audio/) or `dfu-util`. Enter the board's built-in DFU mode by holding BOOT, pressing and releasing RESET, then releasing BOOT. Select the binary and program the internal flash at **0x08000000**. This is not a QSPI/bootloader-targeted binary.

With a compatible `dfu-util` installation, the equivalent command from the repository root is:

```sh
dfu-util -a 0 -s 0x08000000:leave -D firmware/releases/EMOR.bin
```

Restart with the electrodes untouched and allow startup calibration to finish. USB can supply power and perform flashing; no computer is needed to calculate the sound during standalone use.

## Build from source

Requirements:

- Arm GNU Toolchain **13.2.Rel1**, providing `arm-none-eabi-gcc` and `arm-none-eabi-g++`.
- GNU Make and Git.
- libDaisy at commit **1289a000bc29dae1bc0ed4129cfa2df40ef71574**, including its submodules.

From the repository root:

```sh
mkdir -p firmware/vendor
git clone https://github.com/daisyaudio/libDaisy.git firmware/vendor/libDaisy
git -C firmware/vendor/libDaisy checkout 1289a000bc29dae1bc0ed4129cfa2df40ef71574
git -C firmware/vendor/libDaisy submodule update --init --recursive
make -C firmware/vendor/libDaisy -j4
make -C firmware/EMOR -j4
```

The output is `firmware/EMOR/build/EMOR.bin`. If the compiler is not on PATH, pass `GCC_PATH=/path/to/toolchain/bin` to both Make commands. An existing libDaisy installation can be selected with `LIBDAISY_DIR=/absolute/path/to/libDaisy` when building EMOR.

The Makefile selects `GENLIB_USE_FLOAT32`, `GENLIB_NO_JSON` and `EMOR_RATE_32K`. The application configures 48-sample blocks. The generated DSP and its support files are included, so rebuilding this version does not require re-exporting from Max.

## Editing the sound

Open `max/EMOR.maxproj` in Max and edit `emor_core.gendsp` using Gen operators. Its exported interface contains the parameters used by `firmware/EMOR/dsp.cpp`, with stereo audio and internal telemetry outputs. Keep this interface consistent when updating the firmware.

The checked-in C++ has an embedded adaptation around the original Gen export, including namespace/header integration, single-precision configuration, runtime allocation and lookup-table substitutions. A fresh raw Gen export is therefore not a drop-in replacement for `gen/emor_dsp.cpp`. Compare and reapply those integration changes, rebuild, then repeat the DSP checks and test on the board. Preserve Cycling '74's export-license notices.

## Checks

```sh
python3 tests/check_repository.py
python3 tests/run_dsp.py
```

The second command needs a host C++ compiler (`c++` or `clang++`). It runs the exported DSP at 32 kHz without connecting or flashing a board. It checks finite output, memory use, six solo voices, all non-empty touch combinations and the control extremes. These checks cannot establish real-time CPU headroom or electrical behaviour on the physical instrument.
