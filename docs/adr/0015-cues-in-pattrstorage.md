# 0015. Cues in their own pattrstorage, separate from snapshots

Date: 2026-12-04
Status: accepted; built 2026-12-04 (on-screen UI; Push control to come)

## Context

The patch has one preset mechanism: Max's built-in patcher **snapshots**
(see [ADR 0011](0011-octo-snapshot-baseline.md)). A snapshot recall
restores about 400 values across the whole instrument, including global
tuning, microtuning and the harmonic multipliers.

In performance the author tunes by hand before playing and then wants to
move between amplitude and drone states. Recalling a snapshot at that
point would throw away the tuning. Max snapshots can't recall a subset,
so snapshots alone can't do this.

## Decision

Split the job in two (terms in [CONTEXT.md](../../other/CONTEXT.md)):

- **Snapshots** stay as they are, as the **archival** record of the
  whole instrument and the starting point for a tuning. New ones are
  named `<tuning>_<YYYYMMDD>[_<purpose>]`, for example
  `rsr_20261211_show`. The existing seven keep their old names.
- **Cues** are a new **performance** mechanism: one `pattrstorage` bound
  only to values that leave pitch alone. Those are, for all eight voices,
  the partial amplitudes (the `multislider` in each `MCModule`), voice
  gain, envelope length and slow, and the `drone_<voice>` toggles.

The cue bank:

- has **8 slots**, global (not per piece, not tied to a snapshot), each
  with an optional name
- recalls any slot directly; ◀ ▶ recall the previous or next filled slot
  straight away, skipping empty ones and stopping at the ends
- glides amplitudes and voice gain over a set time (default **20 ms**,
  0 = jump). Envelope and drone switch at once; drone goes through the
  same path as the Push track-below buttons.
- has a **Lock** toggle that disables Store and Delete for the show
- is saved to `data/cues.json` (tracked) on every Store, with a
  timestamped copy in `data/cue-backups/` (ignored by `*-backups/`)
- is loaded when the patch opens, but no cue is recalled; the active
  snapshot still sets the startup state

Fader banks are not moved by a recall. The next touch of a fader jumps
its partial to the fader's position, as now.

The UI comes first. Push control (one button per cue plus the arrows)
follows when the Push is back.

## Alternatives considered

- **Max snapshots for cues too.** Rejected: a recall always writes every
  stored parameter, tuning included.
- **A hand-written `js` and `dict` store.** Rejected: `pattrstorage`
  already saves to JSON, names slots, recalls by number and interpolates
  between slots, which also covers the roadmap's snapshot-interpolation
  item later.

## How it's built (2026-12-04)

- [`code/bank.js`](../../code/bank.js) (`js bank.js cues`; it was
  `cues.js` until the tuning bank, [ADR 0016](0016-tuning-bank.md)) drives a `pattrstorage cues
  @greedy 2 @subscribemode 1 @autorestore 0 @savemode 0` in the main
  patch and the cue
  panel to the right of the soprano panel in presentation.
- The clients are 40 `pattr` objects at the top level, one per value,
  named `cue_<voice>_<amp|gain|envlength|envslow|drone>` and bound with
  `@bindto` to `mod_<voice>::multislider`, `mod_<voice>::slider`,
  `lyra_<voice>::env_length`, `lyra_<voice>::env_slow` and
  `drone_<voice>`. The voice-module bpatchers were given those
  `mod_`/`lyra_` scripting names for this. `@greedy 2` keeps the
  storage from looking inside any subpatcher.
- **Not `autopattr`.** The first build put an `autopattr` in `MCModule`,
  `MCLyra` and the main patch. Max 9.0.7 crashed while opening the patch,
  inside `autopattr_attach`. Explicit `pattr` objects avoid scanning
  every named object.
- The glide stores the current state in `pattrstorage`'s scratch slot 0,
  then a `[line]` sweeps `recall 0 <cue> <0..1>`. Amplitude and gain
  clients interpolate `linear`; envelope and drone use `thresh 0`, so
  they switch at the start.
- The storage's replies reach the script through a `deferlow`. Without
  it, replies to the script's own requests (`getslotlist`,
  `getslotname`) were lost.
- The script had to be added to `LivingStringProject.maxproj`; Max only
  finds scripts listed there.

## Consequences

- Renaming a voice-module bpatcher, or the controls named above, breaks
  its cue binding without an error. Keep the `mod_`/`lyra_` names.
- Two systems can now set the same values. A snapshot recall also
  writes amplitudes, drone, gain and envelope; the last recall wins.
- Max's patcher snapshots and `pattrstorage` must not fight on load:
  the cue `pattrstorage` must not recall a slot at startup.
