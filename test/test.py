# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


async def wait_hsk(dut, expected, timeout_cycles=200):
    """Wait for ASIC handshake uo_out[0] to match expected (0 or 1)."""
    for _ in range(timeout_cycles):
        await ClockCycles(dut.clk, 1)
        if (int(dut.uo_out.value) & 0x01) == expected:
            return
    raise TimeoutError(f"Timeout waiting for uo_out[0] == {expected}")


async def pif_send_byte(dut, byte_val):
    """4-phase handshake: Host -> ASIC (ui_in[0]=1 stays high, ui_in[1]=host hsk)."""
    dut.uio_in.value = byte_val & 0xFF
    dut.ui_in.value = 0b0000_0011  # ui_0=1 (Pure IF), ui_1=1 (Host HSK)
    await wait_hsk(dut, 1)
    dut.ui_in.value = 0b0000_0001  # ui_0=1, ui_1=0
    await wait_hsk(dut, 0)


async def pif_recv_byte(dut):
    """4-phase handshake: ASIC -> Host."""
    await wait_hsk(dut, 1)
    assert int(dut.uio_oe.value) == 0xFF, "ASIC did not drive uio_oe=0xFF during TX"
    val = int(dut.uio_out.value) & 0xFF
    dut.ui_in.value = 0b0000_0011  # Ack receipt
    await wait_hsk(dut, 0)
    dut.ui_in.value = 0b0000_0001  # Deassert host handshake
    await ClockCycles(dut.clk, 4)  # Let 2-FF sync_ui1 propagate 0 before next cmd
    return val

async def pif_send_cmd(dut, cmd, p0, p1=0, p2=0):
    """Send a 16-bit instruction as 2 bytes: {cmd, p0} then {p1, p2}."""
    await pif_send_byte(dut, ((cmd & 0xF) << 4) | (p0 & 0xF))
    await pif_send_byte(dut, ((p1 & 0xF) << 4) | (p2 & 0xF))


@cocotb.test()
async def test_pure_interface_and_brains(dut):
    dut._log.info("Starting 50 MHz Pure Interface & Brains Test")

    # 50 MHz master clock (20 ns period)
    clock = Clock(dut.clk, 20, unit="ns")
    cocotb.start_soon(clock.start())

    # Reset with ui_in[0] = 1 (Pure Interface Mode)
    dut.ena.value = 1
    dut.ui_in.value = 0b0000_0001
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 10)

    # 1. Load 24-bit immediate 0x55AA01 into gp_reg_6 (1-param 1001)
    dut._log.info("Loading gp_reg_6 = 0x55AA01")
    await pif_send_cmd(dut, 0b0001, 0b1001, 6, 0)
    for b in [0x55, 0xAA, 0x01]:
        await pif_send_byte(dut, b)

    # 2. Load 24-bit immediate 0x123456 into gp_reg_7 (1-param 1001)
    dut._log.info("Loading gp_reg_7 = 0x123456")
    await pif_send_cmd(dut, 0b0001, 0b1001, 7, 0)
    for b in [0x12, 0x34, 0x56]:
        await pif_send_byte(dut, b)

    # 3. Dump gp_reg_6 and gp_reg_7 via 3-param 1111 (6 bytes)
    dut._log.info("Dumping gp_reg_6 and gp_reg_7 via 3-param 1111")
    await pif_send_cmd(dut, 0b1111, 0, 6, 7)
    rx_bytes = [await pif_recv_byte(dut) for _ in range(6)]
    dut._log.info(f"Received: {[hex(x) for x in rx_bytes]}")
    assert rx_bytes == [0x55, 0xAA, 0x01, 0x12, 0x34, 0x56], f"Mismatch: {rx_bytes}"

    # 4. Execute brains 12-trit copy: gp_reg_6 -> gp_reg_8 (2-param 0000)
    dut._log.info("Executing brains 12t copy: gp_reg_6 -> gp_reg_8")
    await pif_send_cmd(dut, 0b0010, 0b0000, 6, 8)

    # 5. Dump gp_reg_8 and gp_reg_7 to verify brains executed cleanly
    await pif_send_cmd(dut, 0b1111, 0, 8, 7)
    rx_bytes2 = [await pif_recv_byte(dut) for _ in range(6)]
    dut._log.info(f"After copy: {[hex(x) for x in rx_bytes2]}")
    assert rx_bytes2 == [0x55, 0xAA, 0x01, 0x12, 0x34, 0x56], f"Copy failed: {rx_bytes2}"

    dut._log.info("All Pure Interface & Brains checks passed!")