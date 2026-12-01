# Standalone firmware

`EMOR.bin` runs the instrument on Daisy Seed3: six RC touch contacts, four knobs, light-controlled tone, stereo synthesis and one cyan RGB indicator.

- Sample rate: 32 kHz
- Audio block: 48 samples
- Flash address: `0x08000000`
- Build compiler: Arm GNU Toolchain 13.2.Rel1
- Board test after this packaging change: not yet performed

Read [the build/flash guide](../../docs/build.md) and [current hardware connections](../../docs/hardware.md). `SHA256SUMS` identifies the packaged binary.
