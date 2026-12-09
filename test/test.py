# SPDX-FileCopyrightText: © 2026 Axiom 1 Technology, LLC
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


def diff8(pos, neg):
    d = 0
    for b in range(8):
        if (pos >> b) & 1:
            d += 1 << b
        if (neg >> b) & 1:
            d -= 1 << b
    return d & 0xFF


def base_mix(pos):
    mix = 0
    for k in range(32):
        mix ^= (pos + k) & 0xFF
    return mix


@cocotb.test()
async def test_project(dut):
    clock = Clock(dut.clk, 20, unit="ns")
    cocotb.start_soon(clock.start())

    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 4)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 2)

    cases = [(0, 0)]
    for b in range(8):
        cases.append((1 << b, 0))
        cases.append((0, 1 << b))
    cases.extend([(0b00011000, 0), (0x01, 0x01), (0x04, 0x01), (0xFF, 0x0F)])

    for neg, pos in cases:
        dut.ui_in.value = neg
        dut.uio_in.value = pos
        await ClockCycles(dut.clk, 1)
        got = int(dut.uo_out.value)
        assert got == diff8(pos, neg), f"neg={neg:02x} pos={pos:02x} got={got:02x}"
        assert int(dut.uio_oe.value) == 0
        assert int(dut.uio_out.value) == base_mix(pos)
        held = got
        await ClockCycles(dut.clk, 5)
        assert int(dut.uo_out.value) == held

    dut.ena.value = 0
    dut.ui_in.value = 0xFF
    dut.uio_in.value = 0xFF
    await ClockCycles(dut.clk, 2)
    assert int(dut.uo_out.value) == 0
    assert int(dut.uio_out.value) == 0
    assert int(dut.uio_oe.value) == 0
