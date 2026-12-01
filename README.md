# EMOR

An experimental touch and light-controlled synthesizer built with Max/Gen~ and Daisy Seed3.

![EMOR breadboard prototype](media/prototype.jpg)

EMOR brings six metal touch contacts, four knobs and a light sensor into a shared sound system. Oscillation, filtering, delay and feedback generate the sound in real time. Holding a contact allows a sound to emerge; combining contacts changes how the sources influence one another. Their resonances and echoes continue after release.

The project draws on my interest in the universe, the historical idea of celestial music, and planetary sonifications. Distant signals, low resonances and unstable harmonics suggested a sound environment whose scale and behaviour remain uncertain. The curiosity and solitude of *Outer Wilds* also informed this direction. These references guided the synthesis rather than supplying audio samples.

**[Watch the demonstration](media/EMOR-demo.mp4)** · [Playing guide](docs/playing.md) · [Hardware connections](docs/hardware.md) · [Build and flash](docs/build.md)

## Playing EMOR

| Contact | Sound |
|---|---|
| A | Low Bowed Strings — low resonances with a bowed character |
| B | Black Hole / Descending Soundscape — a dark, drifting layer |
| C | Ethereal Breath — a light, pitched, airy texture |
| D | Noise — a broad, filtered noise source |
| E | Signal Disorder — irregular frequency changes and interruptions |
| F | Harmonics — interacting partials with slow movement |

The four knobs control **Pitch**, **Material**, **Motion** and **Coupling**. Pitch changes pitch relationships; Material changes harmonic and noise balance; Motion combines internal movement with echo; Coupling increases interaction between sources. Combining two or three contacts changes the relationships within the sound, rather than simply adding independent parts.

The light sensor moves the overall tone between low-pass, open and high-pass filtering. A single cyan RGB indicator follows the sound-level envelope and its decay. Touch strength is derived from changes in capacitive discharge time; it is an expressive control value, not a calibrated pressure measurement.

## Sound engine

The engine is built from native Gen operators and patch cords, with embedded modules for control smoothing, six voices, shared feedback, echo and output filtering. There are no Codebox objects in the supplied Gen patches. The patch files intentionally omit explanatory captions; the accompanying documentation describes their structure and controls.

![Harmonics module in Gen](media/gen-harmonics.png)

The exported C++ engine runs on Daisy Seed3. In the standalone firmware, Daisy reads the sensors and calculates the audio itself. Max is included as the editable sound-design environment and a way to audition the engine on a computer; it is not required during standalone performance.

## Files

| Folder | Contents |
|---|---|
| [max](max/) | Main Max project, complete Gen engine and a harmonic-voice excerpt |
| [firmware/EMOR](firmware/EMOR/) | Standalone C++ application, exported DSP and Gen runtime support |
| [firmware/releases](firmware/releases/) | Compiled standalone firmware and checksum |
| [hardware](hardware/) | Current pin map, vendor references and earlier schematic/PCB work |
| [docs](docs/) | Playing, implementation, build instructions and development history |
| [media](media/) | Prototype photograph, explanatory figures and demonstration |
| [tests](tests/) | Host-side DSP checks and repository integrity checks |

To audition the project, open **[max/EMOR.maxproj](max/EMOR.maxproj)** in Max 9, open its main patch and turn on the speaker object. The six contacts can be played with the computer keys **A S D F G H**. Keep Tone at its centre for the first audition. See the [playing guide](docs/playing.md) for the unlabeled control layout.

For the physical instrument, use **[EMOR.bin](firmware/releases/EMOR.bin)** with the [current wiring](docs/hardware.md). The distributed build uses a 32 kHz sample rate and 48-sample audio blocks. The source and prebuilt binary belong to the standalone, single-indicator edition.

## Development and current state

The first hardware design used MPR121, eight electrodes and eight knobs. Breadboard tests led to separate investigations of grounding, power, wiring and detection. The project then moved to six contacts, four controls and single-pin RC discharge timing. The earlier schematic and PCB files remain here as process records; they are not fabrication-ready files for the current instrument.

The standalone prototype has produced audio, and touch and knob response was reported during development. The recording contains substantial background noise from an unresolved hardware/audio-chain issue. A zero-output test changed that noise very little, so it should not be treated as an intentional property of the synthesis. The packaged single-indicator build is compiled and checked on the host; it has not been re-tested on the physical instrument after packaging. See [validation and limitations](docs/validation.md).

EMOR explores a synthesizer as a set of relationships that can be disturbed and sustained. A gesture changes the conditions under which the whole system evolves, and the next gesture meets what remains of the previous one.

## References and credits

- [Cycling '74 Max and Gen](https://cycling74.com/products/max): patching environment and generated DSP runtime.
- [Daisy Seed3](https://daisy.audio/) and [libDaisy](https://github.com/daisyaudio/libDaisy): embedded audio platform and hardware library.
- [NASA sonifications](https://science.nasa.gov/mission/hubble/multimedia/sonifications/): a reference for translating astronomical phenomena and data into sound, rather than literal sound travelling through a vacuum.
- [Outer Wilds](https://www.mobiusdigitalgames.com/outer-wilds.html): an imaginative reference for curiosity, distance and uncertainty.
- [Black-hole sound demonstration in Max/MSP](https://www.bilibili.com/video/BV1qTSaBrE6e/): an early timbral reference. EMOR uses its own Gen synthesis structure; it is not an identical reconstruction of the video's spectral-processing patch.

Third-party notices are preserved in the source files and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
