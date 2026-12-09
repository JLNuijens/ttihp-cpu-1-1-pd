# ONE CPU 1.1 — potential difference

[![test](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/test.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/test.yaml)
[![gds](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/gds.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/gds.yaml)
[![docs](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/docs.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/docs.yaml)

Separate from the clocked chip at [ttihp-cpu-1-1-uart](https://github.com/JLNuijens/ttihp-cpu-1-1-uart). That repository is not changed by this one.

The clock pin is on the Tiny Tapeout template. It is not in the computation. Nothing is stored. There is no memory.

The positive byte is `uio[7:0]`. The negative byte is `ui[7:0]`. Each bit has its place value: 1, 2, 4, 8, 16, 32, 64, 128. The result is the positive sum minus the negative sum. It changes when the pins change. The clock does not move it.

`uo[7:0]` is the low 8 bits of that difference. The full difference is from −255 to +255. +128 and −128 both put `80` on the eight pins. The full difference still has the sign.

The 512 reading is the difference times 4. The 720 reading, in eighths of a degree, is the difference times 45.

Thirty-two bases return the positive byte plus the base number. That mix is not driven. `uio` stays an input. While `ena` is low, the outputs are off.

Tile is 1×1. IHP CMOS5L.

Joshua Luke Nuijens, Axiom 1 Technology, LLC.

## License

Apache-2.0
