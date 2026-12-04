# KiCad sources

PCB projects (KiCad 10), brought over from the archived
[schizophonic_remediation](https://github.com/cavewerk/schizophonic_remediation) repo.

```
TMi-3/printed-june-2026/   driver board v1.0, as fabricated (June 2026 order)
TMi-3/current/             driver board v1.1: v1.0 re-spaced, tighter jack pads, barrel jack
driver-board/v2.0/         driver board v2.0: 3.5 mm TS inputs, XLR outputs
MagnetPCB/                 magnet board (MagnetPCB + NewMagnetPCB schematic)
```

The **driver board** (formerly TMi-3, "Texatron module") switches 12 V through four
electromagnets, one channel per voice. `TMi-3/` will move to `driver-board/v1.0` and
`driver-board/v1.1`.

## driver-board/v2.0

Copied from v1.1 on 2026-11-17. Same circuit; only the connectors change:

| | v1.1 | v2.0 |
|---|---|---|
| Inputs J5–J8 | Neutrik NMJ4HFD3 (¼") | MJ-3536NG 3.5 mm TS: tip (2) → input, sleeve (1) → GND, tip switch (3) unused |
| Outputs J1–J4 | MJ-3536NG 3.5 mm: tip + switch → +12V, sleeve → drain | Neutrik NC3MAH male XLR: pin 2 → +12V, pin 3 → drain, pin 1 and shell unused |

Schematic is done (ERC clean). On the board the connectors are swapped and placed: 3.5 mm
inputs on the left edge, XLRs on the right edge, one per channel. The board is 15 mm wider
than v1.1 (70 × 165 mm) so the XLR pins clear the +12V bus. Routed:
- The input tips go to R1/R3/R5/R7 on F.Cu (0.3 mm).
- XLR pin 2 goes to the bus on F.Cu (1 mm).
- XLR pin 3 goes straight to the MOSFET drain on B.Cu (1 mm), passing under the bus.

DRC: nothing unrouted and schematic parity is clean. The remaining warnings are the connector
silkscreen running past the board edge and J9 differing from the library. Both are expected.

## v1.0 output wiring bug

MJ-3536NG pins are 1 = sleeve, 2 = tip, 3 = tip switch (datasheet). v1.0 put +12V on the tip
switch only and left the tip unconnected, so a plugged-in cable opens the switch and the coil
gets no supply. v1.1 ties tip and switch together.

## TMi-3/printed-june-2026

Taken from `TMi-3 June PCB Order.zip` in Google Drive (`KiCadArchives/PCBArchives`).
`gerbers/` is the set that was sent to the fab (exported 2026-06-19). Exporting copper and
edge cuts from this folder's `TMi-3.kicad_pcb` gives the same geometry as those gerbers.

The unzipped `TMi-3 June PCB Order` folder next to that zip has a *later* `TMi-3.kicad_pcb`,
saved in July: the board was moved on the page and one copper pour was deleted. That file is
not the printed board, so it isn't included here. `pcbmk1step.step` is a 3D export from that
folder.

## TMi-3/current

The state of `KiCAD/TMi-3` in the old repo. `TMi-3.csv` is the BOM, and `TMi-3.kicad_pcb.zip`
is a PCBWay export (gerbers, drill, BOM, positions) from 2026-10-20. Its gerbers are newer than
those in `printed-june-2026/gerbers`.

## Library paths

`sym-lib-table` / `fp-lib-table` point at symbol and footprint libraries in
`~/Downloads`, so they only resolve on Austin's machine. The parts are cached inside each
schematic and board, so the projects still open elsewhere. Copies of the MJ-3536NG and
NMJ4HFD3 parts are in `TMi-3/*/ProjectSymbols/`.

Left out on purpose: `.history/`, `*-backups/`, `_restore_backup_*`, `*.kicad_prl`, lock files.
