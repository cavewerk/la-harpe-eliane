# 0016. A tuning bank beside the cue bank

Date: 2026-12-04
Status: accepted; built 2026-12-04 (on-screen only, no Push control)

## Context

[ADR 0015](0015-cues-in-pattrstorage.md) split presets into **snapshots**
(everything, archival) and **cues** (performance states that leave
tuning alone). Tunings were left to snapshots. The author wants
tunings stored on their own too, so snapshots can go back to capturing
everything while a tuning can be stored and recalled without touching
amplitudes, drone, gain or envelope.

## Decision

Add a second bank, **tunings**, built the same way as the cue bank:

- The same script, renamed `code/bank.js` and run as `js bank.js cues`
  and `js bank.js tunings`. Each has its own `pattrstorage` (`@greedy 2
  @subscribemode 1`), its own strip in presentation (tunings sits under
  cues), and its own file, `data/tunings.json`, with dated copies in
  `data/tuning-backups/`.
- A tuning holds, for all eight voices: global tuning (the Global Freq
  dial in `MCHelper`, now named `globalfreq`), the 8 microtuning values
  and the 8 harmonic multipliers (`MCModule`'s dials, now named
  `mult1`–`mult8`). That's 136 `pattr`s named
  `tune_<voice>_<global|micro1-8|mult1-8>`.
- Glide defaults to **0** (jump), so recalling a tuning doesn't slide
  the pitch. Global tuning and microtuning interpolate if a glide is
  set; multipliers step at the start.
- No Push control.

### Microtuning is stored from the top-level dials

Microtuning is bound to the 64 top-level `live.dial`s (0–1000, longnames
`2`, `2[n]`, now named `micro_<voice>_<k>`), not to `MCModule`'s -3..+3
dials. The top-level dials sit between the Push encoders and the voices:
each feeds its voice's `pak` (which sends all 8 partials at once) and
sets the encoder's internal `accum`. Recalling them keeps the Push in
step. Recalling `MCModule`'s dials instead would leave the encoders and
the `pak` on the old values, and the next encoder tick would send all
8 old values back.

## Consequences

- Both banks subscribe to their own clients only; the cue bank sees its
  40 and the tuning bank its 136.
- **Microtuning is centred at load.** When the patch opens, Max doesn't
  recall the current snapshot, so the 64 top-level microtuning dials
  would sit at 0 (= −3) while `MCModule`'s dials start at centre. A
  tuning stored then would hold −3 everywhere, and the first encoder
  tick would send −3 to a voice's other seven partials. So the tuning
  bank's `loadbang()` sends 500 through all 64 dials (via its own
  `pattr`s) 100 ms after load. That output re-sends what the voices
  already play, and fills each voice's `pak` and the encoders' `accum`
  with centre. `centre` to `tunings_js` does the same by hand.
- Renaming `helper_<voice>`, `micro_<voice>_<k>`, `globalfreq` or
  `mult<k>` breaks a tuning binding without an error.
