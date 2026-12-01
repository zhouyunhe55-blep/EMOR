# Development record

## From the first board to the breadboard instrument

The early plan used MPR121, eight touch electrodes and eight knobs. Schematic, PCB and panel-layout work proceeded around that configuration. Repeated breadboard tests then revealed unstable touch recognition and interactions between the touch circuit and potentiometer wiring.

Instead of treating each failure as a faulty sensor, the investigation separated supply voltage, ground reference, wiring continuity and detection software. The Seed3 requirement for an external AGND–DGND connection was an important correction to the wiring instructions. The records do not establish a single confirmed cause for every failure.

Direct RC discharge timing reduced the peripheral hardware and made the measurements more accessible. A single GPIO per electrode could supply both the brief charge and the subsequent timing measurement. Baseline calibration, filtering and hysteresis were added to turn that measurement into a usable performance signal.

Listening tests also narrowed the interaction to six contacts and four knobs. The airy voice was given a more distinct pitch character; the disorder voice moved toward irregular signals rather than simply more noise. Slower entry, common feedback and retained delay states were used to make the layers feel connected. Motion took on the echo control, while light provided the overall filter movement.

## Hardware archive

| File | Meaning |
|---|---|
| `schematic-2026-11-23.pdf` | Earlier schematic export |
| `pcb-development-2026-11-30.eprj2` | Editable EasyEDA project snapshot with restored touch geometry and historical pages |
| `pcb-preview.png` | Earlier board-layout preview |
| `bom-review-2026-11-27.xlsx` | Component list retained for review, not an approved purchasing list |
| `placement-review-2026-11-27.xlsx` | Historical placement export, not an assembly instruction |
| `panel-*.dxf` | Earlier 300 × 200 mm panel studies |

These files retain the labels and data of their original design stage. They are included to show development, not to imply that the final breadboard instrument was manufactured from them.

The November 27 review recorded a passing PCB DRC at that point, but remaining schematic/ERC warnings, inconsistencies between component properties and library selections, and incomplete assembly/electrical validation. Later saved snapshots do not by themselves close those issues. The archive was not revalidated or prepared for production during repository packaging.

## Sound design references

Celestial music and planetary sonifications informed the imagined scale and behaviour of EMOR. The project does not model a specific planet or claim to reproduce a physical recording of sound in space. The Max/MSP black-hole demonstration influenced the desired dark timbre; its FFT processing was not transferred into this Gen engine.

The design question became how a synthesizer could retain the consequences of a gesture. Shared feedback and echo connect the voices over time, so that a new touch meets a changing state instead of always starting from silence.
