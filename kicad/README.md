# KiCad sources

PCB projects (KiCad 10), brought over from the archived
[schizophonic_remediation](https://github.com/cavewerk/schizophonic_remediation) repo.

```
TMi-3/printed-june-2026/   the 4-channel TMi board as fabricated (June 2026 order)
TMi-3/current/             TMi-3 with the changes made since that order
MagnetPCB/                 magnet board (MagnetPCB + NewMagnetPCB schematic)
```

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
