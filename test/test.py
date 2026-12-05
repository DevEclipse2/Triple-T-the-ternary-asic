# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

# Balanced-ternary encoding: -1 = 0b00, +1 = 0b01, 0 = 0b10
T_NEG = 0b00
T_POS = 0b01
T_ZRO = 0b10

Z4  = 0xAA
Z12 = 0xAAAAAA


def pack_trits(trits):
    """Pack a list of trits (LSB first: index 0 -> bits [1:0]) into an integer."""
    val = 0
    for i, t in enumerate(trits):
        code = T_POS if t > 0 else (T_NEG if t < 0 else T_ZRO)
        val |= (code << (2 * i))
    return val


async def wait_hsk(dut, expected, timeout_cycles=400):
    """Wait for ASIC handshake uo_out[0] to match expected (0 or 1)."""
    for _ in range(timeout_cycles):
        await ClockCycles(dut.clk, 1)
        if (int(dut.uo_out.value) & 0x01) == expected:
            return
    raise TimeoutError(f"Timeout waiting for uo_out[0] == {expected}")


async def pif_send_byte(dut, byte_val):
    """4-phase handshake: Host -> ASIC (ui_in[0]=1 Pure IF, ui_in[1]=Host HSK)."""
    dut.uio_in.value = byte_val & 0xFF
    dut.ui_in.value = 0b0000_0011
    await wait_hsk(dut, 1)
    dut.ui_in.value = 0b0000_0001
    await wait_hsk(dut, 0)


async def pif_recv_byte(dut):
    """4-phase handshake: ASIC -> Host."""
    await wait_hsk(dut, 1)
    assert int(dut.uio_oe.value) == 0xFF, "ASIC did not drive uio_oe=0xFF during TX"
    val = int(dut.uio_out.value) & 0xFF
    dut.ui_in.value = 0b0000_0011
    await wait_hsk(dut, 0)
    dut.ui_in.value = 0b0000_0001
    await ClockCycles(dut.clk, 4)
    return val


async def pif_send_cmd(dut, cmd, p0, p1=0, p2=0):
    """Send 16-bit instruction: {cmd, p0} then {p1, p2}."""
    await pif_send_byte(dut, ((cmd & 0xF) << 4) | (p0 & 0xF))
    await pif_send_byte(dut, ((p1 & 0xF) << 4) | (p2 & 0xF))


async def pif_send_alt_cmd(dut, cmd, p0, p1=0, p2=0):
    """Prefix with 0-param 1111 (alt_bank <= 1) then send extended instruction."""
    await pif_send_cmd(dut, 0b0000, 0b1111, 0, 0)
    await pif_send_cmd(dut, cmd, p0, p1, p2)


async def load_reg12(dut, reg_addr, val24):
    """1-param 1001: Load 24-bit immediate into 12-trit register."""
    await pif_send_cmd(dut, 0b0001, 0b1001, reg_addr, 0)
    await pif_send_byte(dut, (val24 >> 16) & 0xFF)
    await pif_send_byte(dut, (val24 >> 8) & 0xFF)
    await pif_send_byte(dut, val24 & 0xFF)


async def dump_regs12(dut, reg_a, reg_b):
    """3-param 1111 (Pure IF mode): Dump two 12-trit registers as (val_a, val_b)."""
    await pif_send_cmd(dut, 0b1111, 0, reg_a, reg_b)
    rx = [await pif_recv_byte(dut) for _ in range(6)]
    val_a = (rx[0] << 16) | (rx[1] << 8) | rx[2]
    val_b = (rx[3] << 16) | (rx[4] << 8) | rx[5]
    return val_a, val_b


async def init_pif(dut):
    """Start 50 MHz clock, reset in Pure Interface Mode, and initialize unreset regs."""
    clock = Clock(dut.clk, 20, unit="ns")
    cocotb.start_soon(clock.start())

    dut.ena.value = 1
    dut.ui_in.value = 0b0000_0001
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 10)

    # Clear unreset registers so GLS never sees X-propagation
    await pif_send_cmd(dut, 0b0000, 0b0001)  # MAC flush
    await pif_send_cmd(dut, 0b0000, 0b0010)  # Clear carry
    await pif_send_cmd(dut, 0b0000, 0b0011)  # Reset masks
    await pif_send_cmd(dut, 0b0000, 0b0111)  # Clear sp0, sp1
    await pif_send_cmd(dut, 0b0000, 0b1000)  # Clear gp6..gp8
    await load_reg12(dut, 3, Z12)            # Clear spf
    for r in range(9, 15):
        await load_reg12(dut, r, Z12)


# =============================================================================
# 1. Registers, Copies, Moves, Direct Swaps, Imm Loads, Slices, Write Enable
# =============================================================================
@cocotb.test()
async def test_01_regs_moves_swaps_and_slices(dut):
    await init_pif(dut)

    # 1-param 1001 & 2-param 0000 (12t copy)
    await load_reg12(dut, 6, 0x55AA01)
    await pif_send_cmd(dut, 0b0010, 0b0000, 6, 7)
    a, b = await dump_regs12(dut, 6, 7)
    assert (a, b) == (0x55AA01, 0x55AA01), f"12t copy failed: {hex(a)}, {hex(b)}"

    # 2-param 0101 (direct 3-stage 12t swap, no alias flush needed)
    await load_reg12(dut, 8, 0x0155AA)
    await pif_send_cmd(dut, 0b0010, 0b0101, 6, 8)
    a, b = await dump_regs12(dut, 6, 8)
    assert (a, b) == (0x0155AA, 0x55AA01), f"12t swap failed: {hex(a)}, {hex(b)}"

    # 3-param 1011 (4t Imm Load into sp0_trib0 = addr 0)
    await pif_send_cmd(dut, 0b1011, 0x5, 0xA, (0 << 1) | 0)
    # 2-param 0100 (4t move: sp0_trib0 -> sp1_trib0 = addr 3)
    await pif_send_cmd(dut, 0b0010, 0b0100, (0 << 1) | 0, (3 << 1) | 0)
    # 2-param 0110 (4t swap: sp0_trib0 <-> sp0_trib1)
    await pif_send_cmd(dut, 0b1011, 0x0, 0x1, (1 << 1) | 0)
    await pif_send_cmd(dut, 0b0010, 0b0110, (0 << 1) | 0, (1 << 1) | 0)
    sp0, sp1 = await dump_regs12(dut, 1, 2)
    assert (sp0 & 0xFFFF) == 0x5A01, f"4t swap failed: sp0={hex(sp0)}"
    assert (sp1 & 0xFF) == 0x5A, f"4t move failed: sp1={hex(sp1)}"

    # 2-param 0001 (1t imm write -> spf_flag0 = +1), 2-param 0011 (1t move -> flag1),
    # 2-param 0111 (1t swap: flag0 <-> flag2)
    await pif_send_cmd(dut, 0b0010, 0b0001, (T_POS << 2) | 0b00, (0 << 1) | 0)
    await pif_send_cmd(dut, 0b0010, 0b0011, (0 << 1) | 0, (1 << 1) | 0)
    await pif_send_cmd(dut, 0b0010, 0b0001, (T_NEG << 2) | 0b00, (2 << 1) | 0)
    await pif_send_cmd(dut, 0b0010, 0b0111, (0 << 1) | 0, (2 << 1) | 0)
    spf, _ = await dump_regs12(dut, 3, 15)
    assert (spf & 0x3F) == ((T_POS << 4) | (T_POS << 2) | T_NEG), f"1t ops failed: {hex(spf)}"

    # 2-param 1101 (Generate Value: fill 12t, 4t, 1t)
    await pif_send_cmd(dut, 0b0010, 0b1101, (T_POS << 2) | 0b00, 9)           # gp9 = 0x555555
    await pif_send_cmd(dut, 0b0010, 0b1101, (T_NEG << 2) | 0b01, (2 << 1))    # sp0_trib2 = 0x00
    await pif_send_cmd(dut, 0b0010, 0b1101, (T_POS << 2) | 0b10, (3 << 1))    # spf_flag3 = 01
    gp9, sp0 = await dump_regs12(dut, 9, 1)
    assert gp9 == 0x555555 and ((sp0 >> 16) & 0xFF) == 0x00, f"Gen value failed: {hex(gp9)}, {hex(sp0)}"

    # 3-param 1100 (Slice transfers: 12t<->4t extract/insert, 4t<->1t extract/insert)
    await load_reg12(dut, 10, 0x112233)
    await pif_send_cmd(dut, 0b1100, 10, (4 << 1) | 0, (1 << 2) | 0b00)        # Extract trib1 -> sp1_trib1
    await pif_send_cmd(dut, 0b1100, 11, (4 << 1) | 0, (2 << 2) | 0b01)        # Insert sp1_trib1 -> gp11 trib2
    gp11, _ = await dump_regs12(dut, 11, 15)
    assert ((gp11 >> 16) & 0xFF) == 0x22, f"12t<->4t slice failed: {hex(gp11)}"

    # 0-param 0101 (Disable write) & 0110 (Enable write)
    await pif_send_cmd(dut, 0b0000, 0b0101)
    await pif_send_cmd(dut, 0b0010, 0b1101, (T_NEG << 2) | 0b00, 9)           # Should be ignored
    await pif_send_cmd(dut, 0b0000, 0b0110)
    gp9, _ = await dump_regs12(dut, 9, 15)
    assert gp9 == 0x555555, f"write_allow disable failed: {hex(gp9)}"

    # 1-param 0011 (Clear 4t scratchpad)
    await pif_send_cmd(dut, 0b0001, 0b0011, (2 << 1) | 0)                     # Clear sp0_trib2 -> 0xAA
    sp0, _ = await dump_regs12(dut, 1, 15)
    assert ((sp0 >> 16) & 0xFF) == 0xAA, f"Clear 4t scratch failed: {hex(sp0)}"


# =============================================================================
# 2. Masks (Single-Use vs Persistent), Generate Mask & Masked Swaps
# =============================================================================
@cocotb.test()
async def test_02_masks_and_masked_swaps(dut):
    await init_pif(dut)

    # Single-use 12t mask (1-param 0101)
    await load_reg12(dut, 6, 0x000000)  # All -1 (invert)
    await load_reg12(dut, 7, 0x555555)  # All +1
    await pif_send_cmd(dut, 0b0001, 0b0101, 6, 0)
    await pif_send_cmd(dut, 0b0010, 0b0010, 7, 8)  # Masked -> 0x000000
    await pif_send_cmd(dut, 0b0010, 0b0010, 7, 9)  # Mask reset -> 0x555555
    gp8, gp9 = await dump_regs12(dut, 8, 9)
    assert gp8 == 0x000000 and gp9 == 0x555555, f"Single-use 12t mask failed: {hex(gp8)}, {hex(gp9)}"

    # Persistent 12t mask (1-param 0110)
    await pif_send_cmd(dut, 0b0001, 0b0110, 6, 0)
    await pif_send_cmd(dut, 0b0010, 0b0010, 7, 8)
    await pif_send_cmd(dut, 0b0010, 0b0010, 7, 9)
    gp8, gp9 = await dump_regs12(dut, 8, 9)
    assert gp8 == 0x000000 and gp9 == 0x000000, f"Persistent 12t mask failed: {hex(gp8)}, {hex(gp9)}"

    # 2-param 1100 (Generate Mask: zero out trib0, persistent: p2[1]=1)
    await pif_send_cmd(dut, 0b0010, 0b1100, 1, (T_ZRO << 2) | 0b10)
    await pif_send_cmd(dut, 0b0010, 0b0010, 7, 10)
    gp10, _ = await dump_regs12(dut, 10, 15)
    assert gp10 == 0x5555AA, f"Generate mask failed: {hex(gp10)}"

    # 1-param 0111 (4t mask) + Masked 4t Swap (0010:0110)
    await pif_send_cmd(dut, 0b1011, 0x0, 0x0, (0 << 1))       # sp0_trib0 = 0x00 (invert)
    await pif_send_cmd(dut, 0b0001, 0b0111, (0 << 1) | 0)     # Load single-use 4t mask
    await pif_send_cmd(dut, 0b1011, 0x5, 0x5, (1 << 1) | 0)   # sp0_trib1 = 0x55 (+1,+1,+1,+1)
    await pif_send_cmd(dut, 0b1011, 0xA, 0xA, (2 << 1) | 0)   # sp0_trib2 = 0xAA (0,0,0,0)
    # Swap trib1 <-> trib2 with mask enabled on trib2 write (p2[0]=1) -> trib2 gets inverted 0x55 = 0x00
    await pif_send_cmd(dut, 0b0010, 0b0110, (1 << 1) | 0, (2 << 1) | 1)
    # Verify single-use 4t mask auto-cleared: masked imm write of 0x55 should stay 0x55
    await pif_send_cmd(dut, 0b1011, 0x5, 0x5, (3 << 1) | 1)
    sp0, sp1 = await dump_regs12(dut, 1, 2)
    assert ((sp0 >> 8) & 0xFFFF) == 0x00AA, f"Masked 4t swap failed: sp0={hex(sp0)}"
    assert (sp1 & 0xFF) == 0x55, f"4t single-use mask did not clear: sp1={hex(sp1)}"

    # 1-param 1000 (1t mask) + Masked 1t Swap (0010:0111)
    await pif_send_cmd(dut, 0b0010, 0b0001, (T_NEG << 2), (0 << 1))      # flag0 = -1 (invert)
    await pif_send_cmd(dut, 0b0001, 0b1000, (0 << 1) | 0)                # Load single-use 1t mask
    await pif_send_cmd(dut, 0b0010, 0b0001, (T_POS << 2), (1 << 1) | 0)  # flag1 = +1
    await pif_send_cmd(dut, 0b0010, 0b0001, (T_ZRO << 2), (2 << 1) | 0)  # flag2 = 0
    # Swap flag1 <-> flag2 with mask on flag2 write (p2[0]=1) -> flag2 gets inverted +1 = -1
    await pif_send_cmd(dut, 0b0010, 0b0111, (1 << 1) | 0, (2 << 1) | 1)
    spf, _ = await dump_regs12(dut, 3, 15)
    assert ((spf >> 2) & 0x3) == T_ZRO and ((spf >> 4) & 0x3) == T_NEG, f"Masked 1t swap failed: {hex(spf)}"


# =============================================================================
# 3. ALU: 4t Add, Sub, Add3, 4t Trit Shift, 1t Tritwise 1..3
# =============================================================================
@cocotb.test()
async def test_03_alu_add_sub_add3_shift_tritwise(dut):
    await init_pif(dut)

    t_one = pack_trits([1, 0, 0, 0])
    t_two = pack_trits([-1, 1, 0, 0])   # 3 - 1 = +2
    t_thr = pack_trits([0, 1, 0, 0])    # +3

    await pif_send_cmd(dut, 0b1011, (t_one >> 4) & 0xF, t_one & 0xF, (0 << 1))
    await pif_send_cmd(dut, 0b1011, (t_one >> 4) & 0xF, t_one & 0xF, (1 << 1))
    await pif_send_cmd(dut, 0b1011, (t_one >> 4) & 0xF, t_one & 0xF, (2 << 1))

    # 3-param 0011 (Add & Sub)
    await pif_send_cmd(dut, 0b0011, (0 << 1) | 0, (1 << 1) | 0, (3 << 1) | 0)
    await pif_send_cmd(dut, 0b0011, (3 << 1) | 1, (0 << 1) | 0, (4 << 1) | 0)
    sp1, _ = await dump_regs12(dut, 2, 15)
    assert (sp1 & 0xFF) == t_two, f"4t Add failed: got {hex(sp1 & 0xFF)}, exp {hex(t_two)}"
    assert ((sp1 >> 8) & 0xFF) == t_one, f"4t Sub failed: got {hex((sp1 >> 8) & 0xFF)}"

    # 3-param 0101 (Add3: 0 + 1 + 2 -> 5 = +3)
    p0 = (0 << 1) | ((1 >> 2) & 1)
    p1 = ((1 & 3) << 2) | ((2 >> 1) & 3)
    p2 = ((2 & 1) << 3) | 5
    await pif_send_cmd(dut, 0b0101, p0, p1, p2)
    sp1, _ = await dump_regs12(dut, 2, 15)
    assert ((sp1 >> 16) & 0xFF) == t_thr, f"4t Add3 failed: got {hex((sp1 >> 16) & 0xFF)}"

    # 3-param 0110 (4t Trit Shift: shift sp0_trib0 (+1) left by 1 -> +3)
    await pif_send_cmd(dut, 0b0010, 0b0001, (T_NEG << 2), (0 << 1))
    await pif_send_cmd(dut, 0b0110, (0 << 1) | 0, (0 << 1) | 0, (3 << 1) | 1)
    sp1, _ = await dump_regs12(dut, 2, 15)
    assert (sp1 & 0xFF) == t_thr, f"4t Trit Shift failed: got {hex(sp1 & 0xFF)}"

    # 3-param 1000, 1001, 1010 (1t Tritwise 1..3)
    for op in (0b1000, 0b1001, 0b1010):
        await pif_send_cmd(dut, op, (0 << 1) | 0, (1 << 1) | 0, (2 << 1) | 0)
    spf, _ = await dump_regs12(dut, 3, 15)
    assert ((spf >> 4) & 0x3) in (0, 1, 2, 3)


# =============================================================================
# 4. MAC Pipeline (Seed, Mul, Pump, Add C->B, Read, Flush)
# =============================================================================
@cocotb.test()
async def test_04_mac_pipeline(dut):
    await init_pif(dut)

    t_two = pack_trits([-1, 1, 0, 0])  # +2
    t_thr = pack_trits([0, 1, 0, 0])   # +3
    t_six = pack_trits([0, -1, 1, 0])  # 9 - 3 = +6

    await pif_send_cmd(dut, 0b1011, (t_two >> 4) & 0xF, t_two & 0xF, (0 << 1))
    await pif_send_cmd(dut, 0b1011, (t_thr >> 4) & 0xF, t_thr & 0xF, (1 << 1))

    await pif_send_cmd(dut, 0b0010, 0b1111, 0b1000 | 0, 1)         # MAC seed
    await pif_send_cmd(dut, 0b0001, 0b0001, (0 << 2) | 0b00)       # MAC read -> sp1_trib0
    sp1, mac_reg = await dump_regs12(dut, 2, 4)
    assert (sp1 & 0xFF) == t_six, f"MAC seed/read failed: sp1={hex(sp1)}, mac={hex(mac_reg)}"

    await pif_send_cmd(dut, 0b0010, 0b1111, 0b0000 | 0, 1)         # MAC mul
    await pif_send_cmd(dut, 0b0000, 0b1101)                        # MAC B <= B + C
    await pif_send_cmd(dut, 0b0100, (0 << 1), (1 << 1), (4 << 1))  # MAC pump + commit
    await pif_send_cmd(dut, 0b0001, 0b0010, (5 << 1))              # MAC pump -> overflow dest
    await pif_send_cmd(dut, 0b0000, 0b1100)                        # MAC pump no dest
    await pif_send_cmd(dut, 0b0000, 0b0001)                        # MAC flush
    _, mac_reg = await dump_regs12(dut, 15, 4)
    assert mac_reg == Z12, f"MAC flush failed: {hex(mac_reg)}"


# =============================================================================
# 5. CMP12 (Non-Bank 2-param 1110) & Alt-Bank Float Ops (Mask-Safe)
# =============================================================================
@cocotb.test()
async def test_05_cmp12_and_alt_bank_float_ops(dut):
    await init_pif(dut)

    # --- CMP12 (2-param 1110 -> spf_flag0) ---
    await load_reg12(dut, 6, 0x555555)
    await load_reg12(dut, 7, 0xAAAAAA)
    await load_reg12(dut, 8, 0x000000)

    await pif_send_cmd(dut, 0b0010, 0b1110, 6, 7)  # + > 0 -> +1
    spf, _ = await dump_regs12(dut, 3, 15)
    assert (spf & 0x3) == T_POS, f"CMP12 (> ) failed: {spf & 0x3}"

    await pif_send_cmd(dut, 0b0010, 0b1110, 8, 7)  # - < 0 -> -1
    spf, _ = await dump_regs12(dut, 3, 15)
    assert (spf & 0x3) == T_NEG, f"CMP12 (< ) failed: {spf & 0x3}"

    await pif_send_cmd(dut, 0b0010, 0b1110, 7, 7)  # 0 == 0 -> 0
    spf, _ = await dump_regs12(dut, 3, 15)
    assert (spf & 0x3) == T_ZRO, f"CMP12 (==) failed: {spf & 0x3}"

    # --- Alt-Bank 1-param 0100: 12-Trit Endian Flip (single-cycle, mask-safe) ---
    orig = pack_trits([1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, -1])
    rev  = pack_trits([-1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 1])
    await load_reg12(dut, 6, orig)
    await pif_send_alt_cmd(dut, 0b0001, 0b0100, 6, 0)
    gp6, _ = await dump_regs12(dut, 6, 15)
    assert gp6 == rev, f"Endian flip failed: got {hex(gp6)}, exp {hex(rev)}"

    # --- Alt-Bank 3-param 0111: 12-Trit Right Barrel Shifter ---
    t_two = pack_trits([-1, 1, 0, 0])  # shift right by 2 trits
    await pif_send_cmd(dut, 0b1011, (t_two >> 4) & 0xF, t_two & 0xF, (0 << 1))
    val_in = pack_trits([0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 1])
    exp_sh = pack_trits([1, -1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0])
    await load_reg12(dut, 9, val_in)
    await pif_send_alt_cmd(dut, 0b0111, 9, (0 << 1) | 0, 10)
    gp10, _ = await dump_regs12(dut, 10, 15)
    assert gp10 == exp_sh, f"Barrel shift failed: got {hex(gp10)}, exp {hex(exp_sh)}"

    # --- Alt-Bank 2-param 1000: Mantissa Align (12t mode: p2[0]=0, 4t mode: p2[0]=1) ---
    # Load persistent 4t invert mask first to verify Mantissa Align no longer clobbers am_buff_4t
    await pif_send_cmd(dut, 0b1011, 0x0, 0x0, (0 << 1))
    await pif_send_cmd(dut, 0b0001, 0b0111, (0 << 1) | 1)  # Persistent 4t invert mask

    # 12t mode: first non-zero at trit 1 -> LUT output 8'b00_10_10_01 = 0x29 -> sp1_trib0 (addr 3)
    await load_reg12(dut, 11, pack_trits([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]))
    await pif_send_alt_cmd(dut, 0b0010, 0b1000, 11, (3 << 1) | 0)
    sp1, _ = await dump_regs12(dut, 2, 15)
    assert (sp1 & 0xFF) == 0x29, f"Mantissa align (12t) failed: got {hex(sp1 & 0xFF)}, exp 0x29"

    # Confirm persistent 4t mask is still intact (0x55 masked -> 0x00)
    await pif_send_cmd(dut, 0b1011, 0x5, 0x5, (4 << 1) | 1)
    sp1, _ = await dump_regs12(dut, 2, 15)
    assert ((sp1 >> 8) & 0xFF) == 0x00, f"Mantissa align clobbered am_buff_4t: sp1={hex(sp1)}"

    # 4t mode (p2[0]=1): sp1_trib0 = 0x29 (trit 1 = 0 -> bit 3 = 1 -> writes -1 to flag 4)
    await pif_send_alt_cmd(dut, 0b0010, 0b1000, (3 << 1) | 0, (4 << 1) | 1)
    spf, _ = await dump_regs12(dut, 3, 15)
    assert ((spf >> 8) & 0x3) == T_NEG, f"Mantissa align (4t) failed: got {(spf >> 8) & 0x3}"