# Jabato - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Jabato** (Aventuras AD / Dinamic, 1989) for the MSX, a two-sided tape.

- **100 %** of the binary explained: 8,126 bytes of code and 88,523 of named data; not one byte unassigned.
- **39.8 %** of the instructions commented, 630 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- **A map of each part to move around**, with every screen: [PART ONE](https://antxiko.github.io/Jabato-disassembly/PART-ONE.html) and [PART TWO](https://antxiko.github.io/Jabato-disassembly/PART-TWO.html).
- The whole solution, played order by order by the tests: [THE SOLUTION](docs/THE-SOLUTION.md).
- Every picture comes from running the tape on our own emulator.

The site: <https://antxiko.github.io/Jabato-disassembly/>
(in Spanish: <https://antxiko.github.io/Jabato-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `jabato_a.tsx` (sha1 `275be701...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
