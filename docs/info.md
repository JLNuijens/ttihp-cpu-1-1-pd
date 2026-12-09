## What it is

This is a separate design from the clocked UART chip. The clock pin is on the template. It is not in the logic. Nothing is stored.

`uio[7:0]` is the positive byte. `ui[7:0]` is the negative byte. Each bit is its place value: 1, 2, 4, 8, 16, 32, 64, 128. The result is the positive sum minus the negative sum. `uo[7:0]` is the low 8 bits of that difference. The full difference is from −255 to +255.

The 512 reading is the difference times 4. The 720 reading, in eighths of a degree, is the difference times 45. Those are readings of the same difference. They are not extra pins.

Thirty-two bases return the positive byte plus the base number. That mix is computed and is not driven onto a pin. `uio` stays an input.

While `ena` is low, the outputs are off.
