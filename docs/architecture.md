# Sound and sensing architecture

## Signal flow

```mermaid
flowchart TD
    T[Six RC touch measurements] --> C[Control smoothing and participation]
    K[Pitch · Material · Motion · Coupling] --> C
    C --> V[Six interacting voices]
    V --> S[Shared feedback and spatial memory]
    S --> E[Motion and echo]
    E --> F[Tone and output processing]
    L[Light sensor] --> F
    F --> A[Stereo audio]
    F --> R[Sound-level envelope → cyan RGB]
    S --> V
```

The diagram describes the musical organisation of the engine. The complete implementation is `max/emor_core.gendsp`, including the embedded Gen patchers. Its DSP graph is preserved in this edition; only nonfunctional captions and the unused indicator interface were removed from the Max wrapper.

## Gen modules

The main embedded patchers have stable IDs in the JSON file, although their visible boxes simply display `gen`:

| Patcher ID | Function |
|---|---|
| `controls` | Smooths and distributes touch and performance parameters |
| `network` | Contains `voice_0` through `voice_5` and their interactions |
| `field` | Shared delay/feedback space |
| `motion_echo` | Derives echo behaviour from Motion |
| `echo` | Echo processing |
| `output_stage` | Tone, level and output conditioning |

Six voices combine oscillators, filtered noise, nonlinear shaping and slow or irregular modulation in different proportions. Their names describe the intended character, not a claim to physical instrument modelling. The Black Hole voice is generated inside Gen; it does not load a sample or depend on an external spectral-reverb plugin.

Touch values affect the degree of participation. Shared history and delay states allow sound to continue after a touch ends. Increasing Coupling changes interactions within this network. Signal Disorder uses irregular pitch and gating behaviour, while the Noise voice supplies a broader continuous noise texture.

## RC sensing

![Equivalent circuit and discharge-time comparison](../media/rc-touch.png)

Each contact shares a node with one GPIO and a discharge resistance to ground. Electrode, wiring, body and environmental coupling contribute to the effective capacitance. The GPIO briefly drives the node high, switches to input mode without an internal pull resistor, then measures how long the node takes to fall below the digital-input threshold. Increased capacitance generally lengthens this interval.

The firmware charges for 100 microseconds and limits each timing observation to 1,000 microseconds. It takes nine observations per measurement, sorts them and averages the central three. Startup calibration collects 100 measurements per contact, derives a median baseline and uses median absolute deviation to estimate a threshold. Filtering, hysteresis and three consecutive observations stabilise the touch state; a slow baseline adjustment is permitted only near the untouched state.

The resulting positive timing difference is mapped to participation strength. It is a relative interaction signal, influenced by grounding, geometry, wiring and the surrounding environment. It does not separately measure contact area, skin resistance, current or pressure. The illustration is an equivalent circuit and conceptual curve, not a wiring diagram or a measured waveform.

## Embedded implementation

`EMOR.cpp` handles GPIO timing, five ADC channels, calibration, the cyan lamp and the audio callback. `dsp.cpp` maps control names to the exported engine parameters. `gen/emor_dsp.cpp` contains the exported DSP. `gen_runtime.cpp` provides a fixed SDRAM allocation arena, and `emor_math.cpp` supplies lookup tables used by the embedded adaptation.

The application renders stereo audio plus two internal telemetry outputs. Only the sound-level envelope drives the lamp; the remaining internal signal is not mapped to another physical indicator. Volume is held at 0.42 and Drive at zero by the standalone wrapper. There are no volume or drive knobs on the instrument.

The embedded build uses single-precision arithmetic, 32 kHz audio and blocks of 48 samples. Some trigonometric and saturation operations use lookup tables to reduce computation. These adaptations mean the embedded output is not expected to be bit-identical to desktop Max. Sample-count-based smoothing also has different durations at different sample rates.
