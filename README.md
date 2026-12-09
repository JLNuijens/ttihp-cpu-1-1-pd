# ONE CPU 1.1 — potential difference

[![test](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/test.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/test.yaml)
[![gds](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/gds.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/gds.yaml)
[![docs](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/docs.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/docs.yaml)

**[Open the tile](https://gds-viewer.tinytapeout.com/?pdk=ihp-sg13cmos5l&model=https://cdn.jsdelivr.net/gh/JLNuijens/ttihp-cpu-1-1-pd@b6e8775a806206e196ca3e4b0b8b75d0e4ea96a4/docs/tinytapeout.oas)**

This is a separate design from the clocked chip at [ttihp-cpu-1-1-uart](https://github.com/JLNuijens/ttihp-cpu-1-1-uart). That repository is not changed by this one.

## What it does

It does not run from the clock. The clock pin is on the tile because the Tiny Tapeout template includes one. It is not connected to the computation. Nothing is fetched, nothing is stored, and there is no memory.

The computation is the potential difference of the two incoming signals. `uio[7:0]` is the positive side. `ui[7:0]` is the negative side. Each bit keeps its place value: 1, 2, 4, 8, 16, 32, 64, 128. The hardware collapses those two weights into one difference, and that difference is the output. Change either incoming signal and the output moves with it. No clock edge is required.

`uo[7:0]` carries the low 8 bits of the difference. The full difference runs from −255 to +255. A positive 128 and a negative 128 both place `80` on the eight pins. The sign stays in the full difference.

The same difference is read two further ways. On the 512 seat it is the difference times 4. On the 720 seat, in eighths of a degree, it is the difference times 45. Those are readings of the one result. They are not extra pins.

Thirty-two bases each return the positive byte plus that base's number. Those results stay inside the tile. `uio` remains an input. While the tile is disabled, the outputs are off.

Tile is 1×1. IHP CMOS5L.

Joshua Luke Nuijens, Axiom 1 Technology, LLC.

## License

Apache-2.0
