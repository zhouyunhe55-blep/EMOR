# Hardware connections

This is the pin map for the **six-contact, four-knob standalone breadboard instrument**. Numbers in the physical-pin column refer to the Daisy Seed3 header, not the printed breadboard row number. `GetPin()` indices are different.

| Function | Physical pin | `GetPin()` index |
|---|---:|---:|
| Contact A — Low Bowed Strings | 7 | 6 |
| Contact B — Black Hole | 8 | 7 |
| Contact C — Ethereal Breath | 9 | 8 |
| Contact D — Noise | 5 | 4 |
| Contact E — Signal Disorder | 11 | 10 |
| Contact F — Harmonics | 12 | 11 |
| Pitch wiper | 23 | 16 |
| Material wiper | 24 | 17 |
| Motion wiper | 25 | 18 |
| Coupling wiper | 26 | 19 |
| Light sensor OUT | 28 | 21 |
| RGB R | 34 | 27 |
| RGB G | 33 | 26 |
| RGB B | 29 | 22 |

## Ground, power and controls

The [Seed3 datasheet](../hardware/reference/Daisy-Seed3-datasheet.pdf) specifies an external connection between **AGND, physical 20**, and **DGND, physical 40**. Use this common reference for the control circuit and audio connection. Do not mistake the 3.3 V supply pins for ground.

Each potentiometer has its two outer terminals connected to 3.3 V and ground; the centre wiper goes to the assigned ADC input. The board provides analog 3.3 V at physical 21 and digital 3.3 V at physical 38. They are distinct supply outputs, not interchangeable ground connections, and should not be bridged together. The historical tests used different control-supply arrangements; confirm the assembled wiring against the board documentation rather than inferring a supply from a breadboard row number.

The light module has OUT, VCC and GND. Its OUT connects to physical 28, VCC to the digital 3.3 V supply at physical 38, and GND to the common reference. Although the module is labelled 3.3–5 V, the signal sent to the Daisy ADC must remain within its 3.3 V input range.

## Touch contacts

For each channel, connect the assigned GPIO and its electrode to the same sensing node, with a resistance from that node to ground. The initial single-pin test used three 100 kΩ resistors in series, giving 300 kΩ. The final assembled resistance was not independently measured and is not fixed by the firmware; verify the actual value and response on the instrument.

Keep sensing wires short and away from rapidly switching signals. The breadboard design does not include a complete external ESD-protection stage. An insulating surface over the electrodes can retain capacitive interaction while avoiding direct contact with bare GPIO-connected metal. Change wiring with power disconnected.

## RGB indicator

One common-cathode RGB module is used. Its onboard resistors are marked **221** (220 Ω). Connect GND to the common ground, and R/G/B to physical 34/33/29 respectively. The firmware holds R off and varies G and B to produce cyan. This software mapping assumes an active-high module with onboard current limiting.

## Audio

The standalone engine outputs audio through the Seed3 analog audio outputs, physical **18 (left)** and **19 (right)**, with physical **20 (AGND)** as the audio reference. Use the output coupling/buffering and load guidance in the Seed3 datasheet. A jack breakout labelled LIN/RIN/GND is a connector, not a headphone amplifier.

The prototype's microphone-input recording chain produced significant unwanted noise. Its exact cause was not isolated. A power-bank trial also did not establish successful standalone operation with that supply. These observations should not be replaced by an assumed single diagnosis.

## Earlier PCB and schematic

The files in [hardware/development](../hardware/development/) document an earlier MPR121/eight-contact/eight-knob design. They do **not** implement the pin map above and are not approved for fabrication or assembly. See the [development record](development.md) for their status.
