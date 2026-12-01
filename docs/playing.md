# Playing guide

## Physical instrument

Power the instrument with all six contacts untouched. The firmware spends a short period measuring their resting discharge times. Once calibration finishes, a short startup tone is generated. The on-board user LED follows detected touches, with a brief heartbeat when idle.

Start with Pitch around the middle, Material around one third, Motion around one quarter and Coupling low. Touch a single pad, hold it long enough for its gradual attack, then release it and listen to the tail. Add a second pad before raising Coupling. The six physical pad assignments are in the [pin map](hardware.md).

| Control | Role |
|---|---|
| Pitch | Changes the pitch relationships of the main pitched layers. Individual voices respond differently. |
| Material | Changes spectral composition and excitation, including the balance of harmonics and noise. |
| Motion | Changes internal motion and the shared echo behaviour. |
| Coupling | Increases modulation and feedback between the active sources. |
| Light / Tone | Moves through low-pass, open and high-pass filtering. Sensor polarity determines which direction follows brighter light. |

The cyan RGB indicator follows the engine's signal-level envelope. It is not a calibrated acoustic-energy meter. The red LED on the Daisy board is part of the board's own status indication.

Black Hole has its own source and does not require another contact to be held. Its low, slowly developing sound may be difficult to hear in the demonstration because of the recording noise and the current filter settings.

## Max patch

Open `max/EMOR.maxproj`, then its `EMOR.maxpat` patch. The project was saved with Max 9.1.2. Gen is required to edit and run the sound engine.

The top-level patch has deliberately been left without explanatory labels:

- The six toggle-and-slider pairs, read from left to right, are A through F. A toggle holds a voice on; its neighbouring slider sets participation strength.
- The four dials, left to right, are Pitch, Material, Motion and Coupling.
- The separate horizontal slider is Tone. Its centre is the open-filter position.
- The speaker object enables audio. The round reset button releases the voices, resets the engine and stops audio.
- The one coloured LED is the sound-level indicator. Two meters show the stereo outputs.
- Computer keys A, S, D, F, G and H address contacts A through F while the patch has focus. Lock the patch before playing.

The additional calibration controls belong to the optional raw-controller input in the desktop patch. They are not used by the standalone firmware, which calibrates its electrodes automatically at startup. Their captions have also been removed. Inside that calibration subpatch, each channel has a pair of blank buttons: the first captures the low reference and the second captures the high reference.

Open the `gen~ emor_core` object to inspect the complete engine. The file in `max/excerpts/` contains only the harmonic voice for inspection; it is not the full playable instrument and has no audio-output wrapper.

## Recording

The Daisy audio output is intended for a suitable line-level input or correctly designed output stage. A microphone input can introduce excessive gain, distortion or bias incompatibility. The existing recording chain was not fully resolved, so this repository does not present its noise floor as a measurement of the DSP.

The demonstration is a compressed copy of the final edited video. Compression does not remove the recorded background noise. Light-sensor behaviour was not demonstrated in that recording.
