# ONE CPU 1.1 — potential difference

[![test](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/test.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/test.yaml)
[![gds](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/gds.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/gds.yaml)
[![docs](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/docs.yaml/badge.svg?v=pass)](https://github.com/JLNuijens/ttihp-cpu-1-1-pd/actions/workflows/docs.yaml)

**[Open the tile](https://gds-viewer.tinytapeout.com/?pdk=ihp-sg13cmos5l&model=https://cdn.jsdelivr.net/gh/JLNuijens/ttihp-cpu-1-1-pd@b6e8775a806206e196ca3e4b0b8b75d0e4ea96a4/docs/tinytapeout.oas)**

This is a separate design from the clocked chip at [ttihp-cpu-1-1-uart](https://github.com/JLNuijens/ttihp-cpu-1-1-uart). That repository is not changed by this one.

## What it does

This processor does not require external power. The incoming signals are a potential difference. That difference is collapsed against the hardware configuration, and the collapse is the output.

The clock pin is on the tile because the template includes one. It is not in the computation. Nothing is fetched, nothing is stored, and there is no memory. Change either incoming signal and every output below moves with it. No clock edge is required.

`uio[7:0]` is the positive side. `ui[7:0]` is the negative side. Each bit keeps its place value: 1, 2, 4, 8, 16, 32, 64, 128. The hardware takes the positive weights, takes off the negative weights, and that one difference is the result. The full difference runs from −255 to +255.

## Outputs

`uo[7]` is the left bit. These are the eight pins the tile drives. The other side is held at zero, so each row is one signal on its own.

Positive side in, negative side at zero:

| Signal | Weight | `uo[7:0]` | 512 | 720 |
| --- | --- | --- | --- | --- |
| none | 0 | `00000000` | 0 | 0° |
| `uio[0]` | +1 | `00000001` | 4 | 5.625° |
| `uio[1]` | +2 | `00000010` | 8 | 11.25° |
| `uio[2]` | +4 | `00000100` | 16 | 22.5° |
| `uio[3]` | +8 | `00001000` | 32 | 45° |
| `uio[4]` | +16 | `00010000` | 64 | 90° |
| `uio[5]` | +32 | `00100000` | 128 | 180° |
| `uio[6]` | +64 | `01000000` | 256 | 360° |
| `uio[7]` | +128 | `10000000` | 512 | 720° |

Negative side in, positive side at zero. The pins carry the low 8 bits. The 512 and the 720 keep the sign.

| Signal | Weight | `uo[7:0]` | 512 | 720 |
| --- | --- | --- | --- | --- |
| `ui[0]` | −1 | `11111111` | −4 | −5.625° |
| `ui[1]` | −2 | `11111110` | −8 | −11.25° |
| `ui[2]` | −4 | `11111100` | −16 | −22.5° |
| `ui[3]` | −8 | `11111000` | −32 | −45° |
| `ui[4]` | −16 | `11110000` | −64 | −90° |
| `ui[5]` | −32 | `11100000` | −128 | −180° |
| `ui[6]` | −64 | `11000000` | −256 | −360° |
| `ui[7]` | −128 | `10000000` | −512 | −720° |

`uio[7]` and `ui[7]` both place `10000000` on the pins. The 512 and the 720 still carry the sign: +512 against −512, +720° against −720°.

When more than one bit is on, the weights on a side add. The negative total is taken off the positive total. `uo[7:0]` is the low 8 bits of that one difference. The 512 reading is the full difference times 4. The 720 reading, in eighths of a degree, is the full difference times 45.

Thirty-two bases each return the positive byte plus that base's number. The mix of those thirty-two is computed. It is not driven. `uio` stays an input. While the tile is disabled, `uo[7:0]` is off.

Tile is 1×1. IHP CMOS5L.

Joshua Luke Nuijens, Axiom 1 Technology, LLC.

## License

Apache-2.0
