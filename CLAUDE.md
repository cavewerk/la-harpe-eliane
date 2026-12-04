# CLAUDE.md

- **Tasks and schedule** (code, building, printing, writing, performing) live in
  the Notion Gantt "Thesis Roadmap", not in this repo. Read
  [other/TASKS.md](other/TASKS.md) before adding, scheduling or finishing work.
- **Patch work** is tracked in detail in [other/ROADMAP.md](other/ROADMAP.md);
  decisions in [docs/adr/](docs/adr/).
- **Project identity and thesis material:** [docs/README.md](docs/README.md) is the
  source of truth. Public name is always *la harpe Éliane*.
- **docs/ is an Obsidian vault.** Link with relative markdown links, never
  `[[wikilinks]]`; journal entries are `docs/journal/YYYYMMDD_journal.md`.
- **KiCad boards** are in [kicad/](kicad/README.md) (KiCad 10). Keep token use low:
  - Run ERC/DRC/netlist checks with `kicad-cli` directly and print only counts and
    failing lines. The kicad MCP's `run_erc`/`run_drc` repeat every finding 3–4×.
  - Use the kicad MCP for live board work (PCB editor open, API enabled) and its
    DFM/BOM tools. It can't move schematic symbols or draw wires, so edit
    `.kicad_sch` files directly.
  - Before editing a `.kicad_sch`, have the user close the schematic editor (or not
    save from it), then reopen it to reload.
  - Render schematics only to check a layout change, cropped to the changed area.
