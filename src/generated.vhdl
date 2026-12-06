-- GENERATED FILE -- DO NOT EDIT

-- BEGIN components/ff.pkg.vhdl
-----------------------------------------------------------------
-- Project		: Generic
-- Module		: Collection of Flip Flops and other logical devices
-- Author		: opilitethesmartdev
-----------------------------------------------------------------
-- T-FlipFlop

    library ieee;
    use ieee.std_logic_1164.all;
    entity t_ff is
        port (
            clk : in std_ulogic;

            i : in std_ulogic;
            o : out std_ulogic
        );
    end entity t_ff;

    architecture rtl of t_ff is
        signal p : std_ulogic := '0'; --previous state
    begin
        seq : process(clk)
        begin
            if rising_edge(clk) then
                if i = '1' then p <= not p;
                end if;
            end if;
        end process seq;
        o <= p; 
    end architecture rtl;

-- T-FlipFlop with reset

    library ieee;
    use ieee.std_logic_1164.all;
    entity t_ffr is
        port (
            clk : in std_ulogic;
            rst : in std_ulogic;

            i : in std_ulogic;
            o : out std_ulogic
        );
    end entity t_ffr;

    architecture rtl of t_ffr is
        signal p : std_ulogic := '0'; --previous state
    begin
        seq : process(clk, rst)
        begin
            if rst = '1' then
                p <= '0';
            elsif rising_edge(clk) then
                if i = '1' then p <= not p;
                end if;
            end if;
        end process seq;
        o <= p; 
    end architecture rtl;

-- Multi-bit D-FlipFlop

    library ieee;
    use ieee.std_logic_1164.all;
    entity d_ffn is
        generic(
            W : natural := 8
        );
        port (
            clk : in std_ulogic;
            rst : in std_ulogic;

            i : in std_ulogic_vector(W - 1 downto 0);
            o : out std_ulogic_vector(W - 1 downto 0)
        );
    end entity d_ffn;

    architecture rtl of d_ffn is
    begin
        seq : process(clk)
        begin
            if rst = '1' then
                o <= (others => '0');
            elsif rising_edge(clk) then
                o <= i;
            end if;
        end process seq;
    end architecture rtl;

-- S-R FlipFlop
    library ieee;
    use ieee.std_logic_1164.all;

    entity sr_ff is
        generic(
            PRIORITY : string := "reset";
            POLARITY : string := "rising"
        );
        port(
            clk : in std_ulogic;

            s : in  std_ulogic;
            r : in  std_ulogic;

            o : out std_ulogic := '0'
        );
    end entity sr_ff;

    architecture rtl of sr_ff is
    begin
        seq_p_rst : if PRIORITY = "reset" and POLARITY = "rising" generate
        process(clk)
            begin
                if rising_edge(clk) then
                    if r = '1' then
                        o <= '0';
                    elsif s = '1' then
                        o <= '1';
                    end if;
                end if;
            end process;
        end generate;

        seq_p_set : if PRIORITY = "set" and POLARITY = "rising" generate
        process(clk)
            begin
                if rising_edge(clk) then
                    if s = '1' then
                        o <= '1';
                    elsif r = '1' then
                        o <= '0';
                    end if;
                end if;
            end process;
        end generate;

        
        seq_n_rst : if PRIORITY = "reset" and POLARITY = "falling" generate
        process(clk)
            begin
                if falling_edge(clk) then
                    if r = '1' then
                        o <= '0';
                    elsif s = '1' then
                        o <= '1';
                    end if;
                end if;
            end process;
        end generate;

        seq_n_set : if PRIORITY = "set" and POLARITY = "falling" generate
        process(clk)
            begin
                if falling_edge(clk) then
                    if s = '1' then
                        o <= '1';
                    elsif r = '1' then
                        o <= '0';
                    end if;
                end if;
            end process;
        end generate;
    end architecture rtl;

-- Edge detector
    library ieee;
    use IEEE.STD_LOGIC_1164.all;

    entity edge is
        generic (
            polarity : string := "dual"
        );
        port (
            clk : in  std_ulogic;
            
            i : in  std_ulogic;
            o : out std_ulogic := '0'
        );
    end entity edge;

    architecture Behavioral of edge is
        signal prev : std_ulogic := '0';
    begin
        seq_dual : if polarity = "dual" generate
            process (clk)
            begin
                if rising_edge(clk) then
                    prev <= i;
                    o <= i xor prev;
                end if;
            end process;
        end generate;

        seq_rising : if polarity = "rising" generate
            process (clk)
            begin
                if rising_edge(clk) then
                    prev <= i;
                    o <= i and (not prev);
                end if;
            end process;
        end generate;

        seq_falling : if polarity = "falling" generate
            process (clk)
            begin
                if rising_edge(clk) then
                    prev <= i;
                    o <= (not i) and prev;
                end if;
            end process;
        end generate;
    end architecture Behavioral;


-- Edge detector with reset
    library ieee;
    use IEEE.STD_LOGIC_1164.all;

    entity edger is
        generic (
            polarity : string := "dual"
        );
        port (
            clk : in  std_ulogic;
            rst : in  std_ulogic;
            
            i : in  std_ulogic;
            o : out std_ulogic := '0'
        );
    end entity edger;

    architecture Behavioral of edger is
        signal prev : std_ulogic := '0';
    begin
        seq_dual : if polarity = "dual" generate
            process (rst, clk)
            begin
                if rst = '1' then
                    prev <= '0';
                    o <= '0';
                elsif rising_edge(clk) then
                    prev <= i;
                    o <= i xor prev;
                end if;
            end process;
        end generate;

        seq_rising : if polarity = "rising" generate
            process (rst, clk)
            begin
                if rst = '1' then
                    prev <= '0';
                    o <= '0';
                elsif rising_edge(clk) then
                    prev <= i;
                    o <= i and (not prev);
                end if;
            end process;
        end generate;

        seq_falling : if polarity = "falling" generate
            process (rst, clk)
            begin
                if rst = '1' then
                    prev <= '0';
                    o <= '0';
                elsif rising_edge(clk) then
                    prev <= i;
                    o <= (not i) and prev;
                end if;
            end process;
        end generate;
    end architecture Behavioral;

-- Edge detector delay-less
    library ieee;
    use IEEE.STD_LOGIC_1164.all;

    entity edgend is
        generic (
            polarity : string := "dual"
        );
        port (
            clk : in  std_ulogic;
            
            i : in  std_ulogic;
            o : out std_ulogic := '0'
        );
    end entity edgend;

    architecture Behavioral of edgend is
        signal prev : std_ulogic := '0';
    begin
        -- Dual edge
            seq_dual : if polarity = "dual" generate
                process (clk) begin
                    if rising_edge(clk) then
                        prev <= i;
                    end if;
                end process;
            end generate;

            o_dual : if polarity = "dual" generate
                process (i, prev) begin
                    o <= i xor prev;
                end process;
            end generate;

        -- Rising edge
            seq_rising : if polarity = "rising" generate
                process (clk) begin
                    if rising_edge(clk) then
                        prev <= i;
                    end if;
                end process;
            end generate;

            o_rising : if polarity = "rising" generate
                process (i, prev) begin
                    o <= i and (not prev);
                end process;
            end generate;

        -- Falling edge
            seq_falling : if polarity = "falling" generate
                process (clk) begin
                    if rising_edge(clk) then
                        prev <= i;
                    end if;
                end process;
            end generate;

            o_falling : if polarity = "falling" generate
                process (i, prev) begin
                    o <= (not i) and prev;
                end process;
            end generate;

    end architecture Behavioral;

-- Edge detector delay-less with reset
    library ieee;
    use IEEE.STD_LOGIC_1164.all;

    entity edgendr is
        generic (
            polarity : string := "dual"
        );
        port (
            clk : in  std_ulogic;
            rst : in  std_ulogic;
            
            i : in  std_ulogic;
            o : out std_ulogic := '0'
        );
    end entity edgendr;

    architecture Behavioral of edgendr is
        signal prev : std_ulogic := '0';
    begin
        -- Dual edge
            seq_dual : if polarity = "dual" generate
                process (rst, clk) begin
                    if rst = '1' then
                        prev <= '0';
                    elsif rising_edge(clk) then
                        prev <= i;
                    end if;
                end process;
            end generate;

            o_dual : if polarity = "dual" generate
                process (i, prev) begin
                    o <= i xor prev;
                end process;
            end generate;

        -- Rising edge
            seq_rising : if polarity = "rising" generate
                process (rst, clk) begin
                    if rst = '1' then
                        prev <= '0';
                    elsif rising_edge(clk) then
                        prev <= i;
                    end if;
                end process;
            end generate;

            o_rising : if polarity = "rising" generate
                process (i, prev) begin
                    o <= i and (not prev);
                end process;
            end generate;

        -- Falling edge
            seq_falling : if polarity = "falling" generate
                process (rst, clk) begin
                    if rst = '1' then
                        prev <= '0';
                    elsif rising_edge(clk) then
                        prev <= i;
                    end if;
                end process;
            end generate;

            o_falling : if polarity = "falling" generate
                process (i, prev) begin
                    o <= (not i) and prev;
                end process;
            end generate;

    end architecture Behavioral;

-- Shift n-cycle signal delayer
    library ieee;
    use ieee.std_logic_1164.all;

    entity n_shift is
        generic(
            DELAY : positive := 2;
            WIDTH : positive := 8
        );
        port(
            clk : in std_ulogic;
            rst : in std_ulogic;
            
            i : in  std_ulogic_vector(WIDTH - 1 downto 0);
            o : out std_ulogic_vector(WIDTH - 1 downto 0)
        );
    end entity n_shift;

    architecture bhv of n_shift is
        type arr is array (0 to DELAY-1) of std_ulogic_vector(WIDTH - 1 downto 0);
        signal shift : arr := (others => (others => '0'));
    begin

        seq : if DELAY > 0 generate
            process (clk, rst) begin
                if rst = '1' then
                    shift <= (others => (others => '0'));
                elsif rising_edge(clk) then
                    shift(0) <= i;
                    for k in 1 to DELAY-1 loop
                        shift(k) <= shift(k - 1);
                    end loop;
                end if;
            end process;

            o <= shift(DELAY-1);
        end generate seq;        

        comb : if DELAY = 0 generate
            process (i) begin
                o <= i;
            end process;
        end generate;

    end architecture bhv;

-- Shift n-cycle 1-bit signal delayer
    library ieee;
    use ieee.std_logic_1164.all;

    entity n_shift1b is
        generic(
            DELAY : positive := 2
        );
        port(
            clk : in std_ulogic;
            rst : in std_ulogic;
            
            i : in  std_ulogic;
            o : out std_ulogic
        );
    end entity n_shift1b;

    architecture bhv of n_shift1b is
        type arr is array (0 to DELAY-1) of std_ulogic;
        signal shift : arr := (others => '0');
    begin
        seq : process (clk, rst)
        begin
            if rst = '1' then
                shift <= (others => '0');
            elsif rising_edge(clk) then
                shift(0) <= i;
                if DELAY > 1 then
                    shift(1 to DELAY-1) <= shift(0 to DELAY-2);
                end if;
            end if;
        end process seq;

        o <= shift(DELAY-1);
    end architecture bhv;

-- N-cycle delayless signal extender
    library ieee;
    use ieee.std_logic_1164.all;

    entity n_delay is
        generic(
            DELAY : positive := 2
        );
        port(
            clk : in std_ulogic;
            rst : in std_ulogic;
            
            i : in  std_ulogic;
            o : out std_ulogic
        );
    end entity n_delay;

    architecture bhv of n_delay is
        signal shift : std_ulogic_vector(0 to DELAY) := (others => '0');
    begin
        seq : process (clk, rst)
        begin
            if rst = '1' then
                shift <= (others => '0');
            elsif rising_edge(clk) then
                shift(0) <= i;
                if DELAY > 1 then
                    shift(1 to DELAY-1) <= shift(0 to DELAY-2);
                elsif DELAY = 1 then
                    shift(1) <= i;
                end if;
            end if;
        end process seq;

        o <= (or shift) or i;
    end architecture bhv;
-- Two-stage Synchronizer
    library ieee;
    use ieee.std_logic_1164.all;

    entity sync2 is
        port(
            clk : in std_ulogic;
            rst : in std_ulogic;
            
            i : in  std_ulogic;
            o : out std_ulogic
        );
    end entity sync2;

    architecture bhv of sync2 is
        signal meta : std_ulogic := '0';
        signal sync : std_ulogic := '0';
    begin
        process(clk, rst)
        begin
            if rst = '1' then
                meta <= '0';
                sync <= '0';
            elsif rising_edge(clk) then
                meta <= i;
                sync <= meta;
            end if;
        end process;

        o <= sync;
    end architecture bhv;

-- Two-stage long synchronizer
    library ieee;
    use ieee.std_logic_1164.all;

    entity sync2l is
        generic(
            W : natural := 8
        );
        port(
            clk : in std_ulogic;
            rst : in std_ulogic;
            
            i : in  std_ulogic_vector(W-1 downto 0);
            o : out std_ulogic_vector(W-1 downto 0)
        );
    end entity sync2l;

    architecture bhv of sync2l is
        signal meta : std_ulogic_vector(W-1 downto 0) := (others => '0');
        signal sync : std_ulogic_vector(W-1 downto 0) := (others => '0');
    begin
        process(clk, rst)
        begin
            if rst = '1' then
                meta <= (others => '0');
                sync <= (others => '0');
            elsif rising_edge(clk) then
                meta <= i;
                sync <= meta;
            end if;
        end process;

        o <= sync;
    end architecture bhv;
-- END components/ff.pkg.vhdl

-- BEGIN components/clkif.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Clock Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;

entity ClockIf is
    port(
        clki : in std_ulogic;
        rst  : in std_ulogic;
        en   : in std_ulogic;
        clko : out clk_rec_t
    );
end entity ClockIf;

architecture rtl of ClockIf is
    signal cnt : unsigned(C_WIDTH - 1 downto 0);
    signal ci, ci_n, clki_n : std_ulogic := '0';
    
    signal clkon  : std_ulogic; -- clock on signal
    signal advp   : std_ulogic; -- pre-rising signal
    signal advn   : std_ulogic; -- pre-falling signal
begin
    seq: process(rst, clki)
    begin
        if rst = '1' then
            cnt <= (others => '0');
            advp <= '0';
            advn <= '0';
            clkon <= '0';
        elsif rising_edge(clki) then
            advp <= '0';
            advn <= '0';

            if en = '1' then
                if cnt = CLOCKDIV - 1 then  
                    clkon <= '1';
                    cnt <= (others => '0');
                    ci <= not ci;
                else
                    if cnt = CLOCKDIV - 2 then
                        if ci = '0' then 
                            advp <= '1';
                        else
                            advn <= '1';
                        end if;
                    end if;

                    cnt <= cnt + 1;
                end if;
            end if;
        end if;
    end process;

    ci_n <= not ci and clkon;
    clki_n <= not clki;
    
    clko <= (i_n => clki_n, o => ci, o_n => ci_n, en => clkon, advp => advp, advn => advn);
end architecture rtl;
-- END components/clkif.vhdl

-- BEGIN components/packages/sm.pkg.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Serial Memory package
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package sm_pkg is
    constant SM_W : natural := 8;
    constant SM_AW : natural := 16;
    constant SM_DW : natural := 24;

    constant SM_D : natural := 16;
end package sm_pkg;
-- END components/packages/sm.pkg.vhdl

-- BEGIN components/packages/hsc.pkg.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Host Serial Communication package
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package hsc_pkg is
    constant HCMDW : natural := 2;
    constant HDATAW : natural := 41;
    constant HSCW : natural := HCMDW + HDATAW;

    constant HWW : natural := 8;
end package hsc_pkg;
-- END components/packages/hsc.pkg.vhdl

-- BEGIN components/packages/uart.pkg.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	UART utils package
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package uart_pkg is
    constant UWW : natural := 8;

    type uart_t is array(natural range<>) of std_ulogic_vector(UWW - 1 downto 0);
end package uart_pkg;
-- END components/packages/uart.pkg.vhdl

-- BEGIN components/packages/core.pkg.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Core utils package
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package core_pkg is
    -- General
        constant WORDWIDTH : natural := 8;
    
    -- Clock divider
        constant CLOCKDIV : natural := 5;
        constant C_WIDTH : natural := 3;

        type clk_rec_t is record
            i_n  : std_ulogic;
            o    : std_ulogic;
            o_n  : std_ulogic;
            en   : std_ulogic;
            advp : std_ulogic;
            advn : std_ulogic;
        end record;

    -- Phase config
        type phase_t is (d, f, a, e);

        type phase_rec_t is record
            o    : phase_t;
            advp : phase_t;
            adv  : std_ulogic;
        end record;

    -- Misc
        constant padding : std_ulogic_vector(63 downto 0) := (others => '0');
end package core_pkg;
-- END components/packages/core.pkg.vhdl

-- BEGIN components/packages/instruction.pkg.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Instruction utils package
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.MATH_REAL.all;

use work.core_pkg.all;

package instruction_pkg is    
    constant IPTRW  : natural := 2;  
    constant ICMDW  : natural := 4;    
    constant PARAMW : natural := 8; 
    constant PARAMS : natural := 2;
    constant INSTW  : natural := IPTRW*PARAMS + ICMDW + PARAMW*PARAMS; --24

    constant INSTD : natural := 16;
    
    constant IBWIDTH   : natural := INSTW; -- Instruction Bank width
    constant EMBDWIDTH : natural := IBWIDTH - INSTW;  -- Embedded Data width

    -- Command helper types
    type command_t is (
        ndf, 
        nop,         
        inc, 
        dec,          
        isz, 
        jmp, 
        stp,         
        wrr,          
        tgb,         
        plb,  
        izb,
        mss
        );

    type inst_rec_t is record
        depth0 : unsigned(IPTRW - 1 downto 0);
        depth1 : unsigned(IPTRW - 1 downto 0);
        cmd    : command_t;
        param0 : std_ulogic_vector(PARAMW - 1 downto 0);
        param1 : std_ulogic_vector(PARAMW - 1 downto 0);
    end record;
    
    type program_arr_t is array(natural range<>) of std_ulogic_vector(IBWIDTH - 1 downto 0);

    type cmd_array_t is array (0 to 2**ICMDW-1) of command_t;
    constant COMMANDS : cmd_array_t := (ndf,nop,inc,dec,isz,jmp,stp,wrr,tgb,plb,izb,mss,others => ndf);

    function inst2cmd ( i : std_ulogic_vector(INSTW - 1 downto 0) ) 
        return command_t;
    function cmd2inst ( i : command_t ) 
            return std_ulogic_vector;

    function v2inst ( i : std_ulogic_vector(INSTW - 1 downto 0) ) 
            return inst_rec_t;
    function inst2v ( i : inst_rec_t ) 
            return std_ulogic_vector;

    function newinst (  depth0 : natural;
                        depth1 : natural;
                        cmd  : command_t;
                        param0 : natural;
                        param1 : natural ) 
            return std_ulogic_vector;

    function newinst (  depth0 : natural;
                        depth1 : natural;
                        cmd  : command_t;
                        param0 : std_ulogic_vector;
                        param1 : std_ulogic_vector ) 
            return std_ulogic_vector;

    function newinst (  depth0 : natural;
                        depth1 : natural;
                        cmd  : command_t;
                        param  : std_ulogic_vector ) 
            return std_ulogic_vector;

            
    function INSTNULL (cmd : command_t := ndf) 
            return inst_rec_t;
end package instruction_pkg;

package body instruction_pkg is
    
    function inst2cmd ( i : std_ulogic_vector(INSTW - 1 downto 0) ) 
        return command_t is
        begin
            return COMMANDS(to_integer(unsigned(i(ICMDW + PARAMW*PARAMS - 1 downto PARAMW*PARAMS))));
    end function;
    function cmd2inst ( i : command_t ) 
        return std_ulogic_vector is
        begin
            case(i) is
                when ndf => return std_ulogic_vector(to_unsigned(0, ICMDW));
                when nop => return std_ulogic_vector(to_unsigned(1, ICMDW));
                when inc => return std_ulogic_vector(to_unsigned(2, ICMDW));
                when dec => return std_ulogic_vector(to_unsigned(3, ICMDW));
                when isz => return std_ulogic_vector(to_unsigned(4, ICMDW));
                when jmp => return std_ulogic_vector(to_unsigned(5, ICMDW));
                when stp => return std_ulogic_vector(to_unsigned(6, ICMDW));
                when wrr => return std_ulogic_vector(to_unsigned(7, ICMDW));
                when tgb => return std_ulogic_vector(to_unsigned(8, ICMDW));
                when plb => return std_ulogic_vector(to_unsigned(9, ICMDW));
                when izb => return std_ulogic_vector(to_unsigned(10, ICMDW));
                when mss => return std_ulogic_vector(to_unsigned(11, ICMDW));
            end case;
    end function;
    
    function v2inst ( i : std_ulogic_vector(INSTW - 1 downto 0) ) 
        return inst_rec_t is
            variable odpt0 : unsigned(IPTRW - 1 downto 0);
            variable odpt1 : unsigned(IPTRW - 1 downto 0);
            variable ocmd : command_t;
            variable oprm0 : std_ulogic_vector(PARAMW - 1 downto 0);
            variable oprm1 : std_ulogic_vector(PARAMW - 1 downto 0);
        begin
            odpt0 := unsigned(i(INSTW - 1 downto IPTRW + ICMDW + PARAMW*PARAMS));
            odpt1 := unsigned(i(IPTRW + ICMDW + PARAMW*PARAMS - 1 downto ICMDW + PARAMW*PARAMS));
            ocmd := inst2cmd(i);
            oprm0 := i(PARAMW*PARAMS - 1 downto PARAMW);
            oprm1 := i(PARAMW - 1 downto 0);
        return (depth0 => odpt0, depth1 => odpt1, cmd => ocmd, param0 => oprm0, param1 => oprm1);
    end function;

    function inst2v ( i : inst_rec_t ) 
        return std_ulogic_vector is
        begin
        return std_ulogic_vector(i.depth0) & std_ulogic_vector(i.depth1) & cmd2inst(i.cmd) & i.param0 & i.param1;
    end function;

    function newinst (  depth0 : natural;
                        depth1 : natural;
                        cmd  : command_t;
                        param0 : natural;
                        param1 : natural )
        return std_ulogic_vector is
            variable odpt0 : std_ulogic_vector(IPTRW - 1 downto 0);
            variable odpt1 : std_ulogic_vector(IPTRW - 1 downto 0);
            variable ocmd : std_ulogic_vector(ICMDW - 1 downto 0);
            variable oprm0 : std_ulogic_vector(PARAMW - 1 downto 0);
            variable oprm1 : std_ulogic_vector(PARAMW - 1 downto 0);
        begin
            odpt0 := std_ulogic_vector(to_unsigned(depth0, IPTRW));
            odpt1 := std_ulogic_vector(to_unsigned(depth1, IPTRW));
            ocmd := cmd2inst(cmd);
            oprm0 := std_ulogic_vector(to_unsigned(param0, PARAMW));
            oprm1 := std_ulogic_vector(to_unsigned(param1, PARAMW));
            return  odpt0 & odpt1 & ocmd & oprm0 & oprm1;
    end function;

    function newinst (  depth0 : natural;
                        depth1 : natural;
                        cmd  : command_t;
                        param0 : std_ulogic_vector;
                        param1 : std_ulogic_vector)
        return std_ulogic_vector is
            variable odpt0 : std_ulogic_vector(IPTRW - 1 downto 0);
            variable odpt1 : std_ulogic_vector(IPTRW - 1 downto 0);
            variable ocmd : std_ulogic_vector(ICMDW - 1 downto 0);
            variable oprm0 : std_ulogic_vector(PARAMW - 1 downto 0);
            variable oprm1 : std_ulogic_vector(PARAMW - 1 downto 0);
        begin
            odpt0 := std_ulogic_vector(to_unsigned(depth0, IPTRW));
            odpt1 := std_ulogic_vector(to_unsigned(depth1, IPTRW));
            ocmd := cmd2inst(cmd);
            oprm0 := param0(PARAMW - 1 downto 0);
            oprm1 := param1(PARAMW - 1 downto 0);
            return  odpt0 & odpt1 & ocmd & oprm0 & oprm1;
    end function;
    function newinst (  depth0 : natural;
                        depth1 : natural;
                        cmd  : command_t;
                        param : std_ulogic_vector)
        return std_ulogic_vector is
            variable parami : std_ulogic_vector(param'length - 1 downto 0) := param;

            variable odpt0 : std_ulogic_vector(IPTRW - 1 downto 0);
            variable odpt1 : std_ulogic_vector(IPTRW - 1 downto 0);
            variable ocmd : std_ulogic_vector(ICMDW - 1 downto 0);
            variable oprm0 : std_ulogic_vector(PARAMW - 1 downto 0);
            variable oprm1 : std_ulogic_vector(PARAMW - 1 downto 0);
        begin
            odpt0 := std_ulogic_vector(to_unsigned(depth0, IPTRW));
            odpt1 := std_ulogic_vector(to_unsigned(depth1, IPTRW));
            ocmd := cmd2inst(cmd);
            oprm0 := parami(PARAMW * 2 - 1 downto PARAMW);
            oprm1 := parami(PARAMW - 1 downto 0);
            return  odpt0 & odpt1 & ocmd & oprm0 & oprm1;
    end function;

    
    function INSTNULL ( cmd : command_t := ndf ) 
        return inst_rec_t is
        begin
            return (    depth0 => (others => '0'),
                        depth1 => (others => '0'),
                        cmd => cmd,
                        param0 => (others => '0'),
                        param1 => (others => '0')
                    );
    end function;
end package body;

-- END components/packages/instruction.pkg.vhdl

-- BEGIN components/packages/register.pkg.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Registers utils package
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;

package register_pkg is
    -- General
        constant REGD : natural := 7;

        type reg_array_t is array(natural range<>) of std_ulogic_vector(WORDWIDTH - 1 downto 0);
    -- MMIO
        constant MMIOD : natural := 5;

        constant MM_PINO_W : natural := 5;
        constant MM_PINI_W : natural := 6;
end package register_pkg;
-- END components/packages/register.pkg.vhdl

-- BEGIN components/sram/dp.sram.macro.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	GF180MCU Dualport SRAM macro wrapper
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity dpsram is
    port (
        clk: in std_ulogic;

        wren0 : in std_ulogic;
        addr0 : in unsigned(6 downto 0);
        di0 : in  std_ulogic_vector(7 downto 0);
        do0 : out std_ulogic_vector(7 downto 0);

        wren1 : in std_ulogic;
        addr1 : in unsigned(6 downto 0);
        di1 : in  std_ulogic_vector(7 downto 0);
        do1 : out std_ulogic_vector(7 downto 0)        
    );
end entity dpsram;

architecture macro of dpsram is
    signal a1   :  std_ulogic_vector(6 downto 0);
    signal a2   :  std_ulogic_vector(6 downto 0);
    signal d1   :  std_ulogic_vector(7 downto 0);
    signal d2   :  std_ulogic_vector(7 downto 0);
    signal we1  :  std_ulogic;
    signal we2  :  std_ulogic;
    signal clk1 :  std_ulogic;
    signal clk2 :  std_ulogic;
    signal q1   :  std_ulogic_vector(7 downto 0);
    signal q2   :  std_ulogic_vector(7 downto 0);

    component DP8TRBlock_128x8 is
        port(
            a1   : in std_ulogic_vector(6 downto 0);
            a2   : in std_ulogic_vector(6 downto 0);
            d1   : in std_ulogic_vector(7 downto 0);
            d2   : in std_ulogic_vector(7 downto 0);
            we1  : in std_ulogic;
            we2  : in std_ulogic;
            clk1 : in std_ulogic;
            clk2 : in std_ulogic;
            q1  : out std_ulogic_vector(7 downto 0);
            q2  : out std_ulogic_vector(7 downto 0)
        );
    end component;
begin
    dp_sram : DP8TRBlock_128x8
        port map(
            a1   => a1,
            a2   => a2,
            d1   => d1,
            d2   => d2,
            we1  => we1,
            we2  => we2,
            clk1 => clk1,
            clk2 => clk2,
            q1   => q1,
            q2   => q2
    );

    clk1 <= clk;
    we1  <= wren0;
    a1 <= std_ulogic_vector(addr0);
    d1 <= di0;
    do0 <= q1;
    
    clk2 <= clk;
    we2  <= wren1;
    a2 <= std_ulogic_vector(addr1);
    d2 <= di1;
    do1 <= q2;
    
end architecture macro;
-- END components/sram/dp.sram.macro.vhdl

-- BEGIN components/sram/sram.macro.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	GF180MCU SRAM macro wrapper
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity sram_macro is
    generic(
        CONFIG : string := "sram256x8m8wm1_3v3"
    );
    port(        
        clk : in std_ulogic;
        en  : in std_ulogic;
        wren : in std_ulogic;
        mask : in std_ulogic_vector(7 downto 0);
        addr : in unsigned(7 downto 0);
        din  : in std_ulogic_vector(7 downto 0);
        dout : out std_ulogic_vector(7 downto 0)
    );

end entity sram_macro;

architecture rtl of sram_macro is
    component gf180mcu_fd_ip_sram_sram256x8m8wm1 is
        port(
            CLK : in std_ulogic;
            CEN : in std_ulogic;
            GWEN : in std_ulogic;
            WEN  : in std_ulogic_vector(7 downto 0);
            A : in std_ulogic_vector(7 downto 0);
            D : in std_ulogic_vector(7 downto 0);
            Q : out std_ulogic_vector(7 downto 0)
        );
    end component;
    component gf180mcu_ocd_ip_sram_sram256x8m8wm1 is
        port(
            CLK : in std_ulogic;
            CEN : in std_ulogic;
            GWEN : in std_ulogic;
            WEN  : in std_ulogic_vector(7 downto 0);
            A : in std_ulogic_vector(7 downto 0);
            D : in std_ulogic_vector(7 downto 0);
            Q : out std_ulogic_vector(7 downto 0)
        );
    end component;
    component gf180mcu_ocd_ip_sram_sram64x8m8wm1 is
        port(
            CLK : in std_ulogic;
            CEN : in std_ulogic;
            GWEN : in std_ulogic;
            WEN  : in std_ulogic_vector(7 downto 0);
            A : in std_ulogic_vector(5 downto 0);
            D : in std_ulogic_vector(7 downto 0);
            Q : out std_ulogic_vector(7 downto 0)
        );
    end component;

    signal CEN  : std_ulogic;
    signal GWEN : std_ulogic;
    signal WEN  : std_ulogic_vector(7 downto 0);
    signal A    : std_ulogic_vector(7 downto 0);
    signal D    : std_ulogic_vector(7 downto 0);
    signal Q    : std_ulogic_vector(7 downto 0);


begin
    sram256x8m8wm1 : if CONFIG = "sram256x8m8wm1" generate
        sram : gf180mcu_fd_ip_sram_sram256x8m8wm1
            port map(
                CLK  => CLK,
                CEN  => CEN,
                GWEN => GWEN,
                WEN  => WEN,
                A    => A,
                D    => D,
                Q    => Q
        );
    end generate;
    sram256x8m8wm1_3v3 : if CONFIG = "sram256x8m8wm1_3v3" generate
        sram : gf180mcu_ocd_ip_sram_sram256x8m8wm1
            port map(
                CLK  => CLK,
                CEN  => CEN,
                GWEN => GWEN,
                WEN  => WEN,
                A    => A,
                D    => D,
                Q    => Q
        );
    end generate;
    sram64x8m8wm1_3v3 : if CONFIG = "sram64x8m8wm1_3v3" generate
        sram : gf180mcu_ocd_ip_sram_sram64x8m8wm1
            port map(
                CLK  => CLK,
                CEN  => CEN,
                GWEN => GWEN,
                WEN  => WEN,
                A    => A(5 downto 0),
                D    => D,
                Q    => Q
        );
    end generate;

    CEN <= not en;
    GWEN <= not wren;
    WEN <= not mask;
    A <= std_ulogic_vector(addr);
    D <= din;
    dout <= Q;

end architecture rtl;

-- END components/sram/sram.macro.vhdl

-- BEGIN components/uart/UartClkIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	UART Clock Generator
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity UartClkIf is
    generic(
        CLK_HZ : natural := 27_000_000;
        BAUD   : natural := 115200
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        en  : in std_ulogic;

        cx : out std_ulogic;
        cy : out std_ulogic
    );
end entity UartClkIf;

architecture rtl of UartClkIf is
    signal cdc : unsigned(15 downto 0);
begin
    seq : process(rst, clk)
        begin
            if rst = '1' then
                cdc <= (others => '0');
                cx <= '0';
                cy <= '0';
            elsif rising_edge(clk) then
                cx <= '0';
                cy <= '0';

                if en = '1' then
                    if cdc = (CLK_HZ / BAUD)-1 then
                        cdc <= (others => '0');
                        cx <= '1';
                    else                
                        if cdc = ((CLK_HZ / BAUD)/2-1) then
                            cy <= '1';
                        end if;
                        
                        cdc <= cdc + 1;
                    end if;
                else
                    cdc <= (others => '0'); -- auto-reset on en = 0
                end if;
            end if;
        end process seq;
end architecture rtl;
-- END components/uart/UartClkIf.vhdl

-- BEGIN components/uart/UartIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	UART Toplevel Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity UartIf is
    generic(
        CLK_HZ : natural := 27_000_000;
        BAUD   : natural := 115200
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        
        -- UART Interface
        rx: in  std_ulogic;
        tx: out std_ulogic;
        
        --RX Application Interface
        rx_av  : out std_ulogic;
        rx_o   : out std_ulogic_vector(UWW - 1 downto 0);
        rx_ack : in  std_ulogic;

        -- TX Application Interface
        tx_en  : in std_ulogic;
        tx_i   : in std_ulogic_vector(UWW-1 downto 0);
        tx_ack : in std_ulogic;
        tx_fin : out std_ulogic
    );
end entity UartIf;

architecture rtl of UartIf is
begin
    txif : entity work.UartTxIf
        generic map(
            CLK_HZ => CLK_HZ,
            BAUD   => BAUD
        )
        port map(
            clk => clk,
            rst => rst,
            tx  => tx,
            en  => tx_en,
            i   => tx_i,
            ack => tx_ack,
            fin => tx_fin
    );
    rxif : entity work.UartRxIf
        generic map(
            CLK_HZ => CLK_HZ,
            BAUD   => BAUD
        )
        port map(
            clk => clk,
            rst => rst,
            rx  => rx,
            av  => rx_av,
            o   => rx_o,
            ack => rx_ack
    );
end architecture rtl;
-- END components/uart/UartIf.vhdl

-- BEGIN components/uart/UartRxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	UART Receiver interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity UartRxIf is
    generic(
        CLK_HZ : natural := 27_000_000;
        BAUD   : natural := 115200
    );
    port (
        clk: in std_ulogic;
        rst: in std_ulogic;

        -- UART Input
        rx: in std_ulogic;

        -- Application Interface
        av  : out std_ulogic;
        o   : out std_ulogic_vector(UWW - 1 downto 0);
        ack : in  std_ulogic
    );
end UartRxIf ;

architecture rtl of UartRxIf is
    type s_t is (res, nop, w4s, ss, w4b, sb, w4f, sf, fin);
    signal s, sn : s_t;

    signal rxs, rxf : std_ulogic;
    signal rx_en : std_ulogic;

    signal cdr, cd : std_ulogic;

    signal bc, bcff : unsigned(2 downto 0);
    signal d, dff : std_ulogic_vector(UWW-1 downto 0);
begin
    -- Signal Primitives
        rx_sync : entity work.sync2
            port map(
                clk => clk,
                rst => rst,
                i   => rx,
                o   => rxs
        );
        rxf_edge : entity work.edger
            generic map(
                polarity => "falling"
            )
            port map(
                clk => clk,
                rst => rst,
                i   => rxs,
                o   => rxf
        );
        rxen : entity work.sr_ff
            port map(
                clk => clk,
                s   => rxf,
                r   => cdr,
                o   => rx_en
        );
    
    -- Clock divider
        clkif : entity work.UartClkIf
            generic map(
                CLK_HZ => CLK_HZ,
                BAUD   => BAUD
            )
            port map(
                clk => clk,
                rst => rst,
                en  => rx_en,
                cx => open,
                cy => cd
        );


    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;

                bcff <= (others => '0');
                dff  <= (others => '0');
            elsif rising_edge(clk) then
                s <= sn;

                bcff <= bc;
                dff  <= d;
            end if;
        end process ff;

        fsm: process(all)
        begin
            case s is
                when res => sn <= nop;
                when nop => sn <= w4s when rxf = '1' else nop;
                when w4s => sn <= ss when cd = '1' else w4s;
                when ss  => sn <= w4b when rxs = '0' else res;
                when w4b => sn <= sb when cd = '1' else w4b;
                when sb  => sn <= w4f when bcff = UWW - 1 else w4b;
                when w4f => sn <= sf when cd = '1' else w4f;
                when sf  => sn <= fin when rxs = '1' else res;
                when fin => sn <= res when ack = '1' else fin;
                when others => sn <= s;
            end case;
        end process fsm;

        main: process(all)
        begin
            bc <= bcff;
            d <= dff;

            cdr <= '0';

            av <= '0';
            o <= (others => '0');

            case s is
                when res =>
                    cdr <= '1';
                    bc <= (others => '0');
                    d <= (others => '0');
                when nop =>
                when w4s =>
                when ss  =>
                when w4b =>
                when sb  =>
                    bc <= bcff + 1;
                    d(to_integer(bcff)) <= rxs;
                when w4f =>
                when sf  =>
                    cdr <= '1';
                when fin =>
                    av <= '1';
                    o <= dff;
            end case;
        end process main;
end architecture rtl;
-- END components/uart/UartRxIf.vhdl

-- BEGIN components/uart/UartTxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	Generic
-- Authors		:	opilitethesmartdev
-- Description	:	UART Transmitter Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity UartTxIf is
    generic(
        CLK_HZ : natural := 27_000_000;
        BAUD   : natural := 115200
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- UART Output
        tx : out  std_ulogic;

        -- Application interface
        en  : in std_ulogic;
        i   : in std_ulogic_vector(UWW-1 downto 0);
        ack : in std_ulogic;
        fin : out std_ulogic
    );
end entity UartTxIf;

architecture rtl of UartTxIf is
    type s_t is (res, nop, ld, sb, w4b, w4f, fn);
    signal s, sn : s_t;

    signal cx, txen : std_ulogic;

    signal idly : std_ulogic_vector(UWW-1 downto 0);

    signal id, idff : std_ulogic_vector((UWW+2)-1 downto 0);
    signal c, cff : unsigned(UWW-1 downto 0);
    signal txn, txff : std_ulogic;
begin
    -- Signal primitives
        ishift : entity work.n_shift
            generic map(
                DELAY => 1,
                WIDTH => UWW
            )
            port map(
                clk => clk,
                rst => rst,
                i   => i,
                o   => idly
        );    

    -- Clock divider
        clkif : entity work.UartClkIf
            generic map(
                CLK_HZ => CLK_HZ,
                BAUD   => BAUD
            )
            port map(
                clk => clk,
                rst => rst,
                en  => txen,
                cx => cx,
                cy => open
        );

    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;
                cff <= (others => '0');
                idff <= (others => '0');
                txff <= '1';
            elsif rising_edge(clk) then
                s <= sn;
                cff <= c;
                idff <= id;
                txff <= txn;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= nop;
                when nop => sn <= ld when en = '1' else nop; 
                when ld  => sn <= sb;
                when sb  => sn <= w4f when cff = (UWW+2)-1 else w4b;
                when w4b => sn <= sb when cx = '1' else w4b;
                when w4f => sn <= fn when cx = '1' else w4f;
                when fn  => sn <= res when ack = '1' else fn;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
        begin
            c <= cff;
            id <= idff;
            txn <= txff;

            txen <= '0';

            fin <= '0';

            case s is
                when res => 
                    txn <= '1';
                    c <= (others => '0');
                when nop => 
                when ld  => txen <= '1';
                    id <= '1' & idly & '0'; -- start L | data | stop H; LSB
                when sb  => txen <= '1';
                    c <= cff + 1;
                    txn <= idff(to_integer(cff));
                when w4b => txen <= '1';
                when w4f => txen <= '1';
                when fn  => 
                    fin <= '1';
                when others =>
            end case;
        end process main;

        tx <= txff;
end architecture rtl;
-- END components/uart/UartTxIf.vhdl

-- BEGIN modules/phase/FSMPhaseIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Finite State Machine as Phase Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity FSMPhaseIf is
    generic(
        CW : natural := 3;
        LEN_F : natural := 5;
        LEN_A : natural := 5;
        LEN_E : natural := 5
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        en : in  std_ulogic;
        p  : out phase_rec_t
        
    );
end entity FSMPhaseIf;

architecture rtl of FSMPhaseIf is
    signal cf,ca,ce : unsigned(CW-1 downto 0);
    --signal pc : phase_t;
begin
    seq: process(rst, clk)
    begin
        if rst = '1' then
            cf <= (others => '0');
            ca <= (others => '0');
            ce <= (others => '0');
            
            p <= (d, d, '0');
        elsif rising_edge(clk) then
            if en = '1' then
                if cf = LEN_F then
                    cf <= cf;
                    if ca = LEN_A then
                        ca <= ca;
                        if ce = LEN_E-1 then                           
                            p <= (e, f, '1');  

                            cf <= (others => '0');
                            ca <= (others => '0');
                            ce <= (others => '0');
                        else
                            ce <= ce + 1;
                            p <= (e, f, '0');
                        end if;
                    else
                        if ca = LEN_A-1 then
                            ca <= ca + 1;
                            p <= (a, e, '1');
                        else
                            ca <= ca + 1;
                            p <= (a, e, '0');
                        end if;
                    end if;
                else
                    if cf = LEN_F-1 then
                        cf <= cf + 1;
                        p <= (f, a, '1');
                    else
                        cf <= cf + 1;
                        p <= (f, a, '0');
                    end if;
                end if;
            else
                cf <= (others => '0');
                ca <= (others => '0');
                ce <= (others => '0');

                p <= (d, d, '0');
            end if;
        end if;
    end process seq;
end architecture rtl;
-- END modules/phase/FSMPhaseIf.vhdl

-- BEGIN modules/exe/ExecutionUnit.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Execution Unit
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity ExecutionUnit is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        en  : in std_ulogic;
        
        -- PCIf
        pc_cmd : out std_ulogic_vector(1 downto 0);
        pc_ovr : out unsigned(INSTD - 1 downto 0);

        -- RegisterBank mirrored access
        reg_cmd  : out std_ulogic_vector(1 downto 0); --[read][write]; xor = en
        reg_addr : out unsigned(WORDWIDTH - 1 downto 0); 
        reg_din  : out std_ulogic_vector(WORDWIDTH - 1 downto 0);
        reg_dout : in  std_ulogic_vector(WORDWIDTH - 1 downto 0);
        
        -- Accumulator interface
        acc_rw : out std_ulogic_vector(1 downto 0); --[read][write]; xor = en; and = soft rst
        acc_di : out std_ulogic_vector(WORDWIDTH - 1 downto 0);
        acc_do : in  std_ulogic_vector(WORDWIDTH - 1 downto 0);

        -- Current instruction
        ins_i : in inst_rec_t
    );
end entity ExecutionUnit;

architecture rtl of ExecutionUnit is
    signal phase : unsigned(3 downto 0);
    signal temp, tempff  : std_ulogic_vector(WORDWIDTH - 1 downto 0);
begin
    phaseff: process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then
                phase <= phase + 1;
                tempff <= temp;
            else
                phase <= (others => '1');
                tempff <= (others => '0');
            end if;
        end if;
    end process phaseff;

    main: process(all)
        variable merged : std_ulogic_vector(PARAMW * 2 - 1 downto 0);
    begin
        merged := ins_i.param0 & ins_i.param1;
        
        pc_cmd <= "00";
        pc_ovr <= (others => '0');

        reg_cmd  <= "00";
        reg_addr <= (others => '0');
        reg_din  <= (others => '0');
        
        temp <= tempff;

        acc_rw  <= "00";
        acc_di <= (others => '0');

        if en = '1' then
            case ins_i.cmd is
                when ndf =>
                when stp =>
                when jmp =>    
                    case phase is
                        when x"0" =>
                            pc_cmd <= "11";
                            pc_ovr <= resize(unsigned(merged), INSTD);
                        when others =>
                    end case;
                when isz =>    
                    case phase is
                        when x"0" =>
                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                        when x"1" =>
                            pc_cmd <= "01" when reg_dout = ins_i.param1 else "10";
                        when others =>
                    end case;
                when dec =>    
                    case phase is
                        when x"0" =>
                            pc_cmd <= "10";

                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                        when x"1" =>
                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                        when x"2" =>
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                            reg_din <= std_ulogic_vector(unsigned(reg_dout) - unsigned(ins_i.param1));
                        when others =>
                    end case;
                when inc =>    
                    case phase is
                        when x"0" =>
                            pc_cmd <= "10";

                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                        when x"1" =>
                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                        when x"2" =>
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                            reg_din  <= std_ulogic_vector(unsigned(reg_dout) + unsigned(ins_i.param1));
                        when others =>
                    end case;
                when wrr =>
                    case phase is
                        when x"0" => pc_cmd <= "10";
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                            reg_din  <= ins_i.param1;
                        when others =>
                    end case;
                when mss =>
                when others =>
                    case phase is
                        when x"0" => pc_cmd <= "10";
                        when others =>
                    end case;
            end case;
        end if;
    end process main;
end rtl; -- rtl
-- END modules/exe/ExecutionUnit.vhdl

-- BEGIN modules/exe/ProgramCounterIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Program Counter Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity ProgramCounterIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        --en  : in std_ulogic;
        
        cmd : in std_ulogic_vector(1 downto 0); -- [jmp][skip]; and = ovr
        ovr : in unsigned(INSTD - 1 downto 0);

        pc : out unsigned(INSTD - 1 downto 0)
    );
end entity ProgramCounterIf;

architecture rtl of ProgramCounterIf is
    signal i1 : unsigned(INSTD - 1 downto 0);
begin   
    seq : process (clk, rst)
    begin
        if rst = '1' then
            i1 <= (others => '0');
        elsif rising_edge(clk) then
            if (or cmd) = '1' then
                case cmd is
                    when "10" => 
                        i1 <= i1 + 1;
                    when "01" => 
                        i1 <= i1 + 2;
                    when "11" => 
                        i1 <= ovr;    
                    when others =>
                end case;
            end if;
        end if;
    end process seq;

    pc <= i1;
end architecture rtl;
-- END modules/exe/ProgramCounterIf.vhdl

-- BEGIN modules/addr/AddressResolutionEngine.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Address Resolution Engine
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity AddressResolutionEngine is
    port (
        -- Fundamental signals
        clk : in std_ulogic;
        rst : in std_ulogic;
        en  : in std_ulogic;

        -- Register singular access
        rd : out std_ulogic;
        addr : out unsigned(REGD - 1 downto 0);        
        din : in std_ulogic_vector(WORDWIDTH - 1 downto 0);

        -- Input/Output
        i_d : in  unsigned(IPTRW - 1 downto 0);
        i_p : in  std_ulogic_vector(PARAMW - 1 downto 0);
        o_p : out std_ulogic_vector(PARAMW - 1 downto 0)
    );
end entity AddressResolutionEngine;

architecture rtl of AddressResolutionEngine is
    type s_t is (nop, set, res, push, fin);
    signal s, sn : s_t;

    signal cd, cdn : unsigned(IPTRW downto 0);
    signal op, opn : std_ulogic_vector(PARAMW - 1 downto 0);
begin

    seq : process(rst,clk)
    begin
        if rst = '1' then
            s <= nop;
            cd <= (others => '0');
            op <= (others => '0');
        elsif rising_edge(clk) then
            s <= sn;
            cd <= cdn;
            op <= opn;
        end if;
    end process seq;

    fsm : process(all)
    begin
        sn <= s;
        case s is
            when nop => sn <= set when en = '1' else nop;
            when set => sn <= res;-- when cd > 0   else set;
            when res => sn <= push when cd = i_d else res;
            when push => sn <= fin;--when cd = i_d + 1 else res;
            when fin => sn <= nop when en = '0' else fin;
        end case;
    end process fsm;

    main : process(all)
    begin
        rd <= '0';
        addr <= (others => '0');
        cdn <= cd;
        opn <= op;

        case s is
            when nop => 
            when set =>
                rd <= '1';
                addr <= unsigned(i_p(REGD - 1 downto 0));

                cdn <= cd + 1;
            when res =>
                rd <= '1';
                addr <= unsigned(din(REGD - 1 downto 0));
                
                cdn <= cd + 1;
            when push =>        
                rd <= '1';      
                addr <= unsigned(din(REGD - 1 downto 0));  
                 
                cdn <= cd + 1;

                opn <= din;
            when fin => 
        end case;
    end process main;

    o_p <= op;
    
end architecture rtl;
-- END modules/addr/AddressResolutionEngine.vhdl

-- BEGIN modules/addr/AddressResolutionIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Address Resolution Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity AddressResolutionIf is
    port (
        -- Fundamental signals
        clk : in std_ulogic;
        rst : in std_ulogic;
        en  : in std_ulogic;

        -- Command-specific flags
        flag : out std_ulogic_vector(1 downto 0); -- [stp][ndf]

        -- Register singular access
        rd_a   : out std_ulogic;
        rd_b   : out std_ulogic;
        addr_a : out unsigned(REGD - 1 downto 0);        
        addr_b : out unsigned(REGD - 1 downto 0);        
        din_a  : in std_ulogic_vector(WORDWIDTH - 1 downto 0);
        din_b  : in std_ulogic_vector(WORDWIDTH - 1 downto 0);

        -- Instruction
        ins_i : in inst_rec_t;
        ins_o : out inst_rec_t
    );
end entity AddressResolutionIf;

architecture rtl of AddressResolutionIf is
    signal rerst, recycle  :  std_ulogic;

    signal en_0  :  std_ulogic;
    signal i_d_0  :  unsigned(IPTRW-1 downto 0);
    signal i_p_0  :  std_ulogic_vector(PARAMW-1 downto 0);
    signal o_p_0  :  std_ulogic_vector(PARAMW-1 downto 0);

    signal en_1  :  std_ulogic;
    signal i_d_1  :  unsigned(IPTRW-1 downto 0);
    signal i_p_1  :  std_ulogic_vector(PARAMW-1 downto 0);
    signal o_p_1  :  std_ulogic_vector(PARAMW-1 downto 0);

    signal endl :std_ulogic;
begin
    -- Resolution Engines
    are0 : entity work.AddressResolutionEngine
        port map(
            clk  => clk,
            rst  => rerst,
            en   => en_0,
            rd   => rd_a,
            addr => addr_a,
            din  => din_a,
            i_d  => i_d_0,
            i_p  => i_p_0,
            o_p  => o_p_0
    );
    are1 : entity work.AddressResolutionEngine
        port map(
            clk  => clk,
            rst  => rerst,
            en   => en_1,
            rd   => rd_b,
            addr => addr_b,
            din  => din_b,
            i_d  => i_d_1,
            i_p  => i_p_1,
            o_p  => o_p_1
    );

    -- Low-level Entities
    endedge : entity work.edge
        generic map(
            polarity => "falling"
        )
        port map(
            clk => clk,
            i   => en,
            o   => recycle
    ); rerst <= rst or recycle;


    -- Seq logic
    resff : process (clk, rst)
        variable op0, op1 : std_ulogic_vector(PARAMW-1 downto 0) := (others => '0');
    begin
        if rst = '1' then
            ins_o <= INSTNULL;
            endl <= '0';
        elsif rising_edge(clk) then
            endl <= en;

            if en = '1' then
                op0 := o_p_0 when en_0 = '1' else ins_i.param0;
                op1 := o_p_1 when en_1 = '1' else ins_i.param1;

                ins_o <= v2inst(newinst(
                        to_integer(ins_i.depth0), 
                        to_integer(ins_i.depth1), 
                        ins_i.cmd, 
                        to_integer(unsigned(op0)), 
                        to_integer(unsigned(op1)))
                    );
            end if;
        end if;
    end process;

    flag(1) <= '1' when ins_i.cmd = stp and endl = '1' else '0';
    flag(0) <= '1' when ins_i.cmd = ndf and endl = '1' else '0';

    en_0 <= '0' when ins_i.depth0 = 0 or (or flag) = '1' else en;
    en_1 <= '0' when ins_i.depth1 = 0 or (or flag) = '1' else en;

    i_d_0 <= ins_i.depth0;
    i_p_0 <= ins_i.param0;

    i_d_1 <= ins_i.depth1;
    i_p_1 <= ins_i.param1;
end architecture rtl;
-- END modules/addr/AddressResolutionIf.vhdl

-- BEGIN modules/mux/reg/RegBankMuxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Register Access Dual Mux
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity RegBankMuxIf is
    port (
        sel : in std_ulogic;
        
        -- Source Interface
        reg_cmd  : out std_ulogic_vector(1 downto 0);
        reg_addr : out unsigned(WORDWIDTH-1 downto 0);
        reg_i : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        reg_o : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        
        -- Interface 0
        reg_0_cmd  : in std_ulogic_vector(1 downto 0);
        reg_0_addr : in unsigned(WORDWIDTH-1 downto 0);
        reg_0_i : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        reg_0_o : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        
        -- Interface 1
        reg_1_cmd  : in std_ulogic_vector(1 downto 0);
        reg_1_addr : in unsigned(WORDWIDTH-1 downto 0);
        reg_1_i : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        reg_1_o : out std_ulogic_vector(WORDWIDTH-1 downto 0)
    );
end entity RegBankMuxIf;

architecture rtl of RegBankMuxIf is
begin
    reg_cmd <= reg_0_cmd when sel = '0' else reg_1_cmd;
    reg_addr <= reg_0_addr when sel = '0' else reg_1_addr;
    reg_i <= reg_0_i when sel = '0' else reg_1_i;

    reg_0_o <= reg_o when sel = '0' else (others => '0');
    reg_1_o <= reg_o when sel = '1' else (others => '0');
end rtl;

-- END modules/mux/reg/RegBankMuxIf.vhdl

-- BEGIN modules/mux/sram/SRAMMuxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	SRAM Dual Mux
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity SRAMMuxIf is
    port (
        sel : in std_ulogic;
        
        -- Source Interface
        ram_en   : out std_ulogic;
        ram_wren : out std_ulogic;
        ram_mask : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_addr : out unsigned(INSTD - 1 downto 0);
        ram_din  : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_dout : in std_ulogic_vector(IBWIDTH - 1 downto 0);
        
        -- Interface 0
        ram_0_en   : in std_ulogic;
        ram_0_wren : in std_ulogic;
        ram_0_mask : in std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_0_addr : in unsigned(INSTD - 1 downto 0);
        ram_0_din  : in std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_0_dout : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        
        -- Interface 1
        ram_1_en   : in std_ulogic;
        ram_1_wren : in std_ulogic;
        ram_1_mask : in std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_1_addr : in unsigned(INSTD - 1 downto 0);
        ram_1_din  : in std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_1_dout : out std_ulogic_vector(IBWIDTH - 1 downto 0)
    );
end entity SRAMMuxIf;

architecture rtl of SRAMMuxIf is
begin
    ram_en   <= ram_0_en   when sel = '0' else ram_1_en;
    ram_wren <= ram_0_wren when sel = '0' else ram_1_wren;
    ram_mask <= ram_0_mask when sel = '0' else ram_1_mask;
    ram_addr <= ram_0_addr when sel = '0' else ram_1_addr;
    ram_din  <= ram_0_din  when sel = '0' else ram_1_din;

    ram_0_dout <= ram_dout when sel = '0' else (others => '0');
    ram_1_dout <= ram_dout when sel = '1' else (others => '0');
end rtl;
-- END modules/mux/sram/SRAMMuxIf.vhdl

-- BEGIN modules/serialif/spconverter.vhdl
----------------------------------------------------------------------------
-- Project		:	Generic
-- Authors		:	opilitethesmartdev
-- Description	:	Data serial / parallel converter
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spconverter is
    generic(
        DW : natural := 43
    );
    port(
        clk : in std_ulogic;
        rst : in std_ulogic;
        
        mosi : out std_ulogic;
        t_si : out std_ulogic;
        miso : in std_ulogic;
        t_so : in std_ulogic;

        mo_en : in  std_ulogic;
        d_mo  : in  std_ulogic_vector(DW - 1 downto 0);
        mo_fn : out std_ulogic;

        mi_av  : out std_ulogic;
        d_mi   : out  std_ulogic_vector(DW - 1 downto 0);

        ack : in std_ulogic
    );
end entity spconverter;

architecture rtl of spconverter is
    type mis_t is (reset, idle, feed,         done);
    type mos_t is (reset, idle, load, stream, done);
    signal mis, misn : mis_t;
    signal mos, mosn : mos_t;

    signal miso_dl : std_ulogic;

    signal ishift, ishift_ff : std_ulogic_vector(DW - 1 downto 0);
    signal oshift, oshift_ff : std_ulogic_vector(DW - 1 downto 0);
    signal ocount, ocount_ff : unsigned(7 downto 0);
begin
    ff : process(rst, clk)
    begin
        if rst = '1' then
            mis <= reset;
            mos <= reset;

            ishift_ff <= (others => '0');
            oshift_ff <= (others => '0');
            ocount_ff <= (others => '0');
        elsif rising_edge(clk) then
            mis <= misn;
            mos <= mosn;

            ishift_ff <= ishift;
            oshift_ff <= oshift;
            ocount_ff <= ocount;
        end if;
    end process ff;

    -- Master In
        miso_shift : entity work.n_shift1b
            generic map( DELAY => 1 )
            port map(
                clk => clk,
                rst => rst,
                i   => miso,
                o   => miso_dl
            );

        fsmi : process(all)
        begin
            case mis is
                when reset => misn <= idle;
                when idle =>  misn <= feed  when t_so = '1' else idle;
                when feed =>  misn <= done  when t_so = '0' else feed;
                when done =>  misn <= reset when ack  = '1' else done;
            end case;
        end process fsmi;
        
        maini : process(all)
        begin
            ishift <= ishift_ff;
            mi_av <= '0';
            d_mi <= (others => '0');

            case mis is
                when reset => 
                    ishift <= (others => '0');
                when idle => 
                when feed => 
                    ishift <= miso_dl & ishift_ff(DW - 1 downto 1);
                when done => 
                    mi_av <= '1';
                    d_mi <= ishift_ff;
            end case;
        end process maini;

    -- Master Out
        fsmo : process(all)
        begin
            case mos is
                when reset =>  mosn <= idle;
                when idle =>   mosn <= load when mo_en = '1' else idle;
                when load =>   mosn <= stream;
                when stream => mosn <= done when ocount_ff = DW else stream;
                when done =>   mosn <= reset when ack = '1' else done;
            end case;
        end process fsmo;

        maino : process(all)
        begin
            ocount <= ocount_ff;
            oshift <= oshift_ff;
            t_si  <= '0';
            mosi  <= '0';
            mo_fn <= '0';

            case mos is
                when reset => 
                    oshift <= (others => '0');
                    ocount <= (others => '0');
                when idle =>
                when load =>
                    oshift <= d_mo;
                when stream =>
                    t_si <= '1';
                    mosi <= oshift_ff(DW - 1);
                    oshift <= oshift_ff(DW - 2 downto 0) & '0';
                    ocount <= ocount_ff + 1;
                when done =>
                    mo_fn <= '1';
            end case;
        end process maino;

end architecture rtl;
-- END modules/serialif/spconverter.vhdl

-- BEGIN modules/serialif/HostSerialIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Interface for Host Serial Communication
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.hsc_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity HostSerialIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- Serial Interface        
        mosi : out std_ulogic;
        t_si : out std_ulogic;
        miso : in std_ulogic;
        t_so : in std_ulogic;

        -- SRAM Interface
        ram_en   : out std_ulogic;
        ram_wren : out std_ulogic;
        ram_mask : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_addr : out unsigned(INSTD - 1 downto 0);
        ram_din  : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_dout : in std_ulogic_vector(IBWIDTH - 1 downto 0);

        -- Register bank interface
        re_cmd  : out std_ulogic_vector(1 downto 0);
        re_addr : out unsigned(WORDWIDTH-1 downto 0);
        re_i : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        re_o : in  std_ulogic_vector(WORDWIDTH-1 downto 0)
    );
end HostSerialIf ;

architecture rtl of HostSerialIf is

    type s_t is (reset, nop, ldc, eva, opf, opr, wb, sen, await);
    signal s, sn : s_t;

    signal cycle : std_ulogic;
    signal cmdff, cmd : std_ulogic_vector(1 downto 0);

    signal mo_en :  std_ulogic;
    signal mo_fn :  std_ulogic;
    signal mi_av :  std_ulogic;
    signal d_mi, d_mo   : std_ulogic_vector(HSCW-1 downto 0);
    signal cmdi, cmdiff : std_ulogic_vector(HSCW-1 downto 0);
    signal ramo, ramoff : std_ulogic_vector(IBWIDTH-1 downto 0);
    signal rego, regoff : std_ulogic_vector(WORDWIDTH-1 downto 0);

begin
    spc : entity work.spconverter
        generic map(
            DW => HSCW
        )
        port map(
            clk   => clk,
            rst   => rst,
            mosi  => mosi,
            t_si  => t_si,
            miso  => miso,
            t_so  => t_so,
            mo_en => mo_en,
            d_mo  => d_mo,
            mo_fn => mo_fn,
            mi_av => mi_av,
            d_mi  => d_mi,
            ack => cycle
    );

    ff: process(rst, clk)
    begin
        if rst = '1' then
            s <= reset;
            cmdff <= "00";
            cmdiff <= (others => '0');
            ramoff <= (others => '0');
            regoff <= (others => '0');
        elsif rising_edge(clk) then
            s <= sn;
            cmdff <= cmd;
            cmdiff <= cmdi;
            ramoff <= ramo;
            regoff <= rego;
        end if;
    end process ff;

    fsm : process(all)
    begin
        case s is
            when reset =>  sn <= nop;
            when nop =>    sn <= ldc when mi_av = '1' else nop;
            when ldc =>    sn <= eva;
            when eva =>    sn <= opf;
            when opf =>    sn <= sen;
            when sen =>    sn <= wb;
            when wb =>     sn <= await;
            when await =>  sn <= reset when mo_fn = '1' else await;
            when others => sn <= reset;
        end case;
    end process fsm;

    main : process(all)
    begin
        cmd <= cmdff;
        cmdi <= cmdiff;
        ramo <= ramoff;
        rego <= regoff;

        ram_en   <= '0';                                                
        ram_wren <= '0';                                              
        ram_mask <= (others => '0');
        ram_addr <= (others => '0');
        ram_din  <= (others => '0');

        re_cmd  <= "00";
        re_addr <= (others => '0');
        re_i    <= (others => '0');
        
        cycle <= '0';
        
        mo_en <= '0';
        d_mo <= (others => '0');

        case s is
            when reset => 
                cycle <= '1';

                cmd  <= (others => '0');
                cmdi <= (others => '0');

                ramo <= (others => '0');
                rego <= (others => '0');
            when ldc => cmdi <= d_mi;
            when eva =>
                cmd <= cmdiff(HSCW - 1 downto HSCW - HCMDW);
                cycle <= '1';
            when opf =>
                if cmd(1) = '1' then
                    if cmd(0) = '1' then
                        ram_en <= '1';
                        ram_wren <= '1';
                        ram_mask <= (others => '1');
                        ram_addr <= unsigned(cmdiff(HDATAW - 1 downto HDATAW - INSTD));
                        ram_din <= cmdiff(HDATAW - INSTD - 1 downto 0);
                    else
                        re_cmd  <= "01";
                        re_addr <= resize(unsigned(d_mi(HDATAW-1 - 1 downto HDATAW-1 - HWW)), WORDWIDTH);
                        re_i    <= cmdiff(HDATAW-1 - HWW - 1 downto HDATAW-1 - HWW*2);
                    end if;
                else
                    if cmd(0) = '1' then
                        ram_en <= '1';
                        ram_mask <= (others => '1');
                        ram_addr <= unsigned(cmdiff(HDATAW - 1 downto HDATAW - INSTD));
                    else
                        re_cmd  <= "10";
                        re_addr <= resize(unsigned(cmdiff(HDATAW-1 - 1 downto HDATAW - HWW-1)), WORDWIDTH);
                    end if;
                end if;
            when sen =>
                mo_en <= '1';

                if cmd(0) = '1' then
                    ramo <= ram_dout;
                else
                    rego <= re_o;
                end if;
            when wb =>
                if cmd(1) = '0' then
                        --mo_en <= '1';
                    if cmd(0) = '1' then
                        d_mo <= cmdff(1) & '0'
                                & cmdiff(HDATAW - 1 downto HDATAW - INSTD)
                                & ramoff;
                    else
                        d_mo <= cmdff(1) & '0'
                                & cmdiff(HDATAW - 1 downto HDATAW - HWW-1) 
                                & regoff & padding(IBWIDTH - WORDWIDTH - 1 downto 0);
                    end if;
                else
                    --mo_en <= '1';
                    d_mo <= cmdff(1) & '0' & padding(HSCW-2 - 1 downto 0);
                end if;
            when others =>
        end case;
    end process main;
end architecture rtl;
-- END modules/serialif/HostSerialIf.vhdl

-- BEGIN modules/SerialMemory/SerialInstructionIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Serial source Instruction Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.sm_pkg.all;
use work.core_pkg.all;
use work.instruction_pkg.all;

entity SerialInstructionIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- Memory Interface
        ten  : out std_ulogic;
        doe  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmo  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmi  : in std_ulogic_vector(SM_W - 1 downto 0);

        -- Application Interface
        pre : in std_ulogic;
        sta : in std_ulogic;
        cpc : in unsigned(INSTD-1 downto 0);
        ins : out inst_rec_t
        
    );
end entity SerialInstructionIf;

architecture rtl of SerialInstructionIf is
    signal cmd  :  std_ulogic_vector(1 downto 0);
    signal addr :  unsigned(SM_AW-1 downto 0);
    signal dso  :  std_ulogic_vector(SM_W*3-1 downto 0);
begin
    cmd <= sta & pre;
    addr <= cpc;

    smif : entity work.SerialMemoryMasterIf
        port map(
            clk  => clk,
            rst  => rst,
            ten  => ten,
            doe  => doe,
            dmo  => dmo,
            dmi  => dmi,
            cmd  => cmd,
            addr => addr,
            dso  => dso
    );

    ins <= v2inst(dso);
    
end architecture rtl;
-- END modules/SerialMemory/SerialInstructionIf.vhdl

-- BEGIN modules/SerialMemory/SerialMemoryMasterIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	8-wire serial interface to external memory
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.sm_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;

entity SerialMemoryMasterIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- Memory Interface
        ten  : out std_ulogic;
        doe  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmo  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmi  : in std_ulogic_vector(SM_W - 1 downto 0);
        
        -- Control interface
        cmd   : in std_ulogic_vector(1 downto 0); -- [en][fin]
        addr : in unsigned(SM_AW - 1 downto 0);
        dso  : out std_ulogic_vector(SM_W*3 - 1 downto 0)
    );
end entity SerialMemoryMasterIf;

architecture rtl of SerialMemoryMasterIf is
    -- FSM Signals
        type s_t is (res, idl, a0, a1, w, d0, d1, d2, fin);
        signal s, sn : s_t;

    -- State signals
        signal sen : std_ulogic;

    -- Data flipflops
        signal i_addr : unsigned(SM_AW - 1 downto 0);
        signal so, soff : std_ulogic_vector(SM_W*3-1 downto 0);
begin
    -- Data FF process
        seq : process(rst, clk)
        begin
            if rst = '1' then
                i_addr <= (others => '0');
            elsif rising_edge(clk) then
                i_addr <= addr when sen = '0' else i_addr;
            end if;
        end process seq;
    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;

                soff <= (others => '0');
            elsif rising_edge(clk) then
                s <= sn;

                soff <= so;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= idl;
                when idl => sn <= a0 when cmd(1) = '1' else idl;
                when a0  => sn <= a1;
                when a1  => sn <= w;
                when w   => sn <= d0;
                when d0  => sn <= d1;
                when d1  => sn <= d2;
                when d2  => sn <= fin;
                when fin => sn <= res when cmd(0) = '1' else fin;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
            variable addrslice : std_ulogic_vector(SM_AW-1 downto 0);
        begin
            addrslice := (others => '0');

            doe <= (others => '0');
            dmo <= (others => '0');
            dso <= (others => '0');
            so <= soff;

            case s is
                when res =>
                    so <= (others => '0');
                when idl =>
                when a0  =>
                    doe <= (others => '1');

                    addrslice := std_ulogic_vector(addr);
                    dmo <= addrslice(SM_W-1 downto 0);
                when a1  =>
                    doe <= (others => '1');

                    addrslice := std_ulogic_vector(addr);
                    dmo <= addrslice(SM_W*2-1 downto SM_W);
                when w   =>
                when d0  =>
                    so(SM_W-1 downto 0) <= dmi;
                when d1  =>
                    so(SM_W*2-1 downto SM_W) <= dmi;
                when d2  =>
                    so(SM_W*3-1 downto SM_W*2) <= dmi;
                    dso <= dmi & soff(SM_W*2-1 downto 0);
                when fin =>
                    dso <= soff;
                when others =>
            end case;
        end process main;

    -- Combinatorial logic
        sen <= '0' when s = res or s = idl or s = fin else '1';
        ten <= sen;
end architecture rtl;
-- END modules/SerialMemory/SerialMemoryMasterIf.vhdl

-- BEGIN modules/bank/AccumulatorIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Accumulator Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity AccumulatorIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        rw : in  std_ulogic_vector(1 downto 0); --[read][write]; xor = en; and = soft rst
        d_i : in  std_ulogic_vector(WORDWIDTH - 1 downto 0);
        d_o : out std_ulogic_vector(WORDWIDTH - 1 downto 0)
    ) ;
end AccumulatorIf ;

architecture rtl of AccumulatorIf is
    signal reg : std_ulogic_vector(WORDWIDTH - 1 downto 0);
begin
    seq: process(rst, clk)
    begin
        if rst = '1' then
            reg <= (others => '0');
            d_o  <= (others => '0');
        elsif rising_edge(clk) then
            case rw is
                when "10" => d_o <= reg;
                when "01" => reg <= d_i;
                when "11" => reg <= (others => '0');
                when others =>
            end case;
        end if;
    end process seq;
end architecture rtl;
-- END modules/bank/AccumulatorIf.vhdl

-- BEGIN modules/bank/InstructionBankIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Instruction bank
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity InstructionBankIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        ena : in std_ulogic;
        
        cmd  : in  std_ulogic_vector(1 downto 0); --[read inst][read data]; xor = en;
        addr : in  unsigned(INSTD - 1 downto 0); 

        dout : out std_ulogic_vector(EMBDWIDTH - 1 downto 0);  
        inst : out inst_rec_t;  
        
        ram_en   : out std_ulogic;
        ram_wren : out std_ulogic;
        ram_mask : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_addr : out unsigned(INSTD - 1 downto 0);
        ram_dout : in std_ulogic_vector(IBWIDTH - 1 downto 0)
    );
end entity InstructionBankIf;

architecture rtl of InstructionBankIf is
    signal clk_n : std_ulogic;
    signal en, edr, eni : std_ulogic;
begin
    clk_n <= not clk;

    en <= (or cmd);
    edr <= '1' when cmd(0) = '1' else '0';
    eni <= en and not edr;

    ram_en <= en;
    ram_wren <= '1' when cmd = "01" else '0';

    ram_addr <= addr when en = '1' else (others => '0');  
    ram_mask <= (others => '1') when en = '1' else (others => '0');  
  
    dout <= ram_dout(IBWIDTH - 1 downto INSTW) when edr = '1' else (others => '0');  
    inst <= v2inst(ram_dout(INSTW - 1 downto 0)) when eni = '1' else INSTNULL; 
end architecture rtl;
-- END modules/bank/InstructionBankIf.vhdl

-- BEGIN modules/bank/RegisterBank.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Register bank
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;

entity RegisterBank is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        
        cmd  : in  std_ulogic_vector(1 downto 0); --[read][write]; xor = en
        
        -- Mirror mode
        addr : in  unsigned(WORDWIDTH - 1 downto 0); 
        din  : in  std_ulogic_vector(WORDWIDTH - 1 downto 0);
        dout : out std_ulogic_vector(WORDWIDTH - 1 downto 0);
        
        -- Singular mode
        rd_a : in std_ulogic;
        rd_b : in std_ulogic;

        addr_a : in unsigned(REGD - 1 downto 0);
        addr_b : in unsigned(REGD - 1 downto 0);
        
        dout_a : out std_ulogic_vector(WORDWIDTH - 1 downto 0);
        dout_b : out std_ulogic_vector(WORDWIDTH - 1 downto 0);   
        
        -- MMIO
        mm_i : in  reg_array_t(0 to 2**MMIOD-1);
        mm_o : out reg_array_t(0 to 2**MMIOD-1);
        mm_d : in  std_ulogic_vector(2**MMIOD-1 downto 0) -- 1 = output, 0 = input
    );
end entity RegisterBank;

architecture rtl of RegisterBank is
    signal wren0 :  std_ulogic;
    signal addr0 :  unsigned(REGD-1 downto 0);
    signal di0   :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal do0   :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal addr1 :  unsigned(REGD-1 downto 0);
    signal do1   :  std_ulogic_vector(WORDWIDTH-1 downto 0);

    signal rda_dl : std_ulogic;
    signal rdb_dl : std_ulogic;
    signal cmdl   : std_ulogic_vector(1 downto 0);

    signal mmio_mode, mmio_mode_dl : std_ulogic;
    signal mmio_dout :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal mmio      : reg_array_t(0 to 2**MMIOD-1);
begin   
    -- Signal primitives
        rda_shift : entity work.n_shift1b
            generic map( DELAY => 1 )
            port map(
                clk => clk,
                rst => rst,
                i   => rd_a,
                o   => rda_dl
            );

        rdb_shift : entity work.n_shift1b
            generic map( DELAY => 1 )
            port map(
                clk => clk,
                rst => rst,
                i   => rd_b,
                o   => rdb_dl
            );

        mm_shift : entity work.n_shift1b
            generic map( DELAY => 1 )
            port map(
                clk => clk,
                rst => rst,
                i   => mmio_mode,
                o   => mmio_mode_dl
            );

        cmd_shift : entity work.n_shift
            generic map(
                DELAY => 1,
                WIDTH => 2
            )
            port map(
                clk => clk,
                rst => rst,
                i   => cmd,
                o   => cmdl
            );


    -- SRAM
        sram : entity work.dpsram
            port map(
                clk   => clk,
                wren0 => wren0,
                addr0 => addr0,
                di0   => di0,
                do0   => do0,
                wren1 => '0',
                addr1 => addr1,
                di1   => (others => '0'),
                do1   => do1
            );

    -- Logic
        -- SRAM Assignments
            addr1 <= addr_b when rd_b = '1' else (others => '0');
            dout_b <= do1 when rdb_dl = '1' else (others => '0');

            addr0 <= addr_a                     when rd_a = '1' 
                else addr(REGD-1 downto 0) when (xor cmd) = '1' and mmio_mode = '0'
                else (others => '0');
        
            dout_a <= do0 when rda_dl = '1'                 else (others => '0');
            dout   <= do0 when rda_dl = '0' and cmdl = "10" and  mmio_mode_dl = '0' 
                 else mmio_dout when mmio_mode_dl = '1'
                 else (others => '0');

            wren0 <= '1' when rd_a = '0' and cmd = "01" else '0'; 
            di0 <= din when cmd = "01" else (others => '0');

        -- MMIO Process

            mmio_seq : process(rst, clk)
            begin
                if rst = '1' then
                    mmio <= (others => (others => '0'));
                    mm_o <= (others => (others => '0'));
                    mmio_dout <= (others => '0');
                elsif rising_edge(clk) then
                    for i in 0 to 2**MMIOD-1 loop
                        if mm_d(i) = '1' then
                            mm_o(i) <= mmio(i);

                            if mmio_mode = '1' and cmd = "01" then
                                mmio(to_integer(addr(MMIOD-1 downto 0))) <= din;
                            end if;
                        else
                            mmio(i) <= mm_i(i);
                        end if;

                        if mmio_mode = '1' and cmd = "10" then
                            mmio_dout <= mmio(to_integer(addr(MMIOD-1 downto 0)));
                        end if;
                    end loop;
                end if;
            end process mmio_seq;

        -- MMIO Assignments
            mmio_mode <= '1' when addr(WORDWIDTH-1) = '1' and (xor cmd) = '1' else '0';
end architecture;
-- END modules/bank/RegisterBank.vhdl

-- BEGIN modules/uartif/HostUARTIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Multi-byte UART Receiver Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity HostUARTIf is
    generic(
        CLK_HZ : natural := 27_000_000;
        BAUD   : natural := 115200
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        
        rx : in  std_ulogic;
        tx : out std_ulogic;

        -- SRAM Interface
        ram_en   : out std_ulogic;
        ram_wren : out std_ulogic;
        ram_mask : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_addr : out unsigned(INSTD - 1 downto 0);
        ram_din  : out std_ulogic_vector(IBWIDTH - 1 downto 0);
        ram_dout : in std_ulogic_vector(IBWIDTH - 1 downto 0);

        -- Register bank interface
        re_cmd  : out std_ulogic_vector(1 downto 0);
        re_addr : out unsigned(WORDWIDTH-1 downto 0);
        re_i : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        re_o : in  std_ulogic_vector(WORDWIDTH-1 downto 0)
        
    );
end entity HostUARTIf;

architecture rtl of HostUARTIf is
    -- Constants
        constant CW : natural := 6;
        constant RBUFD : natural := 8;
        constant TBUFD : natural := 8;
    
    -- FSM Signals
        type s_t is (res, nop, lda, opf, opr, wb, w4f);
        signal s, sn : s_t;
    
    -- Internal signals
        signal cmdv : std_ulogic;
    -- Sequential Stored signals
        signal len, lenff  : unsigned(CW-1 downto 0);
        signal msgn, msgff : uart_t(0 to RBUFD-1);
        signal str, strff  : uart_t(0 to TBUFD-1);

    -- UART Rx Application If
        signal rx_av  :  std_ulogic;
        signal rx_o   :  std_ulogic_vector(UWW-1 downto 0);
        signal rx_ack :  std_ulogic;

    -- UART Tx Application If
        signal tx_en  :  std_ulogic;
        signal tx_i   :  std_ulogic_vector(UWW-1 downto 0);
        signal tx_ack :  std_ulogic;
        signal tx_fin :  std_ulogic;

    -- Compound Rx Application If
        signal msg_av  :  std_ulogic;
        signal msg_len :  unsigned(CW-1 downto 0);
        signal msg_ack :  std_ulogic;
        signal msg     :  uart_t(0 to RBUFD-1);

    -- Compound Tx Application If
        signal str_en   :  std_ulogic;
        signal str_len  :  unsigned(CW-1-1 downto 0);
        signal str_buf  :  uart_t(0 to TBUFD-1);
        signal str_ack  :  std_ulogic;
        signal str_done :  std_ulogic;
    

begin
    -- Protocol Interface
        uartif : entity work.UartIf
            generic map(
                CLK_HZ => CLK_HZ,
                BAUD   => BAUD
            )
            port map(
                clk    => clk,
                rst    => rst,
                rx     => rx,
                tx     => tx,
                rx_av  => rx_av,
                rx_o   => rx_o,
                rx_ack => rx_ack,
                tx_en  => tx_en,
                tx_i   => tx_i,
                tx_ack => tx_ack,
                tx_fin => tx_fin
        );
    -- Compound Interfaces
        rxif : entity work.SimpleCmdUARTrxIf
            generic map(
                BUFD => RBUFD,
                CW   => CW
            )
            port map(
                clk     => clk,
                rst     => rst,
                rx_av   => rx_av,
                rx_o    => rx_o,
                rx_ack  => rx_ack,
                msg_av  => msg_av,
                msg_len => msg_len,
                msg_ack => msg_ack,
                msg     => msg
        );
        txif : entity work.StreamUARTtxIf
            generic map(
                BUFD => TBUFD,
                CW   => CW
            )
            port map(
                clk      => clk,
                rst      => rst,
                tx_en    => tx_en,
                tx_i     => tx_i,
                tx_ack   => tx_ack,
                tx_fin   => tx_fin,
                str_en   => str_en,
                str_len  => str_len,
                str_buf  => str_buf,
                str_ack  => str_ack,
                str_done => str_done
        );

    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;
                
                lenff <= (others => '0');
                strff <= (others => (others => '0'));
                msgff <= (others => (others => '0'));
            elsif rising_edge(clk) then
                s <= sn;
                
                lenff <= len;
                strff <= str;
                msgff <= msgn;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= nop;
                when nop => sn <= lda when msg_av = '1' else nop;
                when lda => sn <= opf when cmdv = '1' else res;
                when opf => sn <= opr;
                when opr => sn <= wb;
                when wb  => sn <= w4f;
                when w4f => sn <= res when str_done = '1' else w4f;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
            variable msg12merge : std_ulogic_vector(UWW*2-1 downto 0);
        begin
            msg12merge := msgff(1) & msgff(2);

            str <= strff;
            len <= lenff;
            msgn <= msgff;

            msg_ack <= '0';
            cmdv <= '0';
            
            ram_en <= '0';
            ram_wren <= '0';
            ram_mask <= (others => '0');
            ram_addr <= (others => '0');
            ram_din <= (others => '0');

            re_cmd <= "00";
            re_addr <= (others => '0');
            re_i <= (others => '0');
            
            str_en <= '0';
            str_ack <= '0';
            str_len <= (others => '0');
            str_buf <= (others => (others => '0'));

            case s is
                when res =>
                    len <= (others => '0');
                    msgn <= (others => (others => '0'));
                    str_ack <= '1';
                when nop =>
                when lda =>
                    msg_ack <= '1';
                    len <= msg_len;
                    msgn <= msg;

                    cmdv <= '1' when --msg_len >= 2 
                                (msg(0) = x"FA" and msg_len = 2) or
                                (msg(0) = x"FB" and msg_len = 3) or
                                (msg(0) = x"FC" and msg_len = 3) or
                                (msg(0) = x"FD" and msg_len = 6)
                                    -- or msg(0) = x"FE")
                                else '0';
                when opf =>
                    case lenff is
                        when to_unsigned(6, CW) =>
                            if msgff(0) = x"FD" then -- instruction write
                                ram_en <= '1';
                                ram_wren <= '1';
                                ram_mask <= (others => '1');
                                ram_addr <= unsigned(msg12merge(INSTD-1 downto 0));
                                ram_din <= msgff(3) & msgff(4) & msgff(5);
                            end if;
                        when to_unsigned(3, CW) =>
                            if msgff(0) = x"FC" then -- instruction read
                                ram_en <= '1';
                                ram_mask <= (others => '1');
                                ram_addr <= unsigned(msg12merge(INSTD-1 downto 0));
                            elsif msgff(0) = x"FB" then -- register write
                                re_cmd <= "01";
                                re_addr <= unsigned(msgff(1));
                                re_i <= msgff(2);
                            end if;
                        when to_unsigned(2, CW) =>
                            if msgff(0) = x"FA" then -- register read
                                re_cmd <= "10";
                                re_addr <= unsigned(msgff(1));
                            end if;
                        when others =>
                    end case;
                when opr =>
                    case lenff is
                        when to_unsigned(3, CW) =>
                            if msgff(0) = x"FC" then -- instruction read
                                str(0) <= ram_dout(UWW*3-1 downto UWW*2);
                                str(1) <= ram_dout(UWW*2-1 downto UWW*1);
                                str(2) <= ram_dout(UWW*1-1 downto 0);
                            end if;
                        when to_unsigned(2, CW) =>
                            if msgff(0) = x"FA" then -- register read
                                str(0) <= re_o;
                            end if;
                        when others =>
                    end case;
                when wb  =>
                    case lenff is
                        when to_unsigned(6, CW) =>
                            if msgff(0) = x"FD" then -- instruction write
                                str_en <= '1';
                                str_len <= to_unsigned(1, CW-1);
                                str_buf <= (others => (others => '1'));
                            end if;
                        when to_unsigned(3, CW) =>
                            if msgff(0) = x"FC" then -- instruction read
                                str_en <= '1';
                                str_len <= to_unsigned(3, CW-1);
                                str_buf <= strff;
                            elsif msgff(0) = x"FB" then -- register write
                                str_en <= '1';
                                str_len <= to_unsigned(1, CW-1);
                                str_buf <= (others => (others => '1'));
                            end if;
                        when to_unsigned(2, CW) =>
                            if msgff(0) = x"FA" then -- register read
                                str_en <= '1';
                                str_len <= to_unsigned(1, CW-1);
                                str_buf <= strff;
                            end if;
                        when others =>
                    end case;
                when w4f =>
                when others =>
            end case;
        end process main;
end architecture rtl;
-- END modules/uartif/HostUARTIf.vhdl

-- BEGIN modules/uartif/SimpleCmdUARTrxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	SImple multi-byte UART Receiver Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity SimpleCmdUARTrxIf is
    generic(
        BUFD : natural := 16;
        CW   : natural := 5
    );
    port (
        clk: in std_ulogic;
        rst: in std_ulogic;
        
        -- UART RX Application Interface
        rx_av  : in  std_ulogic;
        rx_o   : in  std_ulogic_vector(UWW - 1 downto 0);
        rx_ack : out std_ulogic;

        -- Output
        msg_av  : out std_ulogic;
        msg_len : out unsigned(CW-1 downto 0);
        msg_ack : in std_ulogic;
        msg     : out uart_t(0 to BUFD-1)    
    );
end entity SimpleCmdUARTrxIf;

architecture rtl of SimpleCmdUARTrxIf is
    -- FSM Signals
        type s_t is (res, nop, st, w4b, sb, fin);
        signal s, sn : s_t;

    -- State Control signals
        signal rxv : std_ulogic;

        signal c, cff : unsigned(CW-1 downto 0);
        signal len, lenff : unsigned(CW-1 downto 0);
    
        signal bufn, buf : uart_t(0 to BUFD-1);

        signal to_en :  std_ulogic;
        signal to_fn :  std_ulogic;
        signal timeout :  std_ulogic;

begin
    -- Timeout If
        i_TimeoutIf : entity work.TimeoutIf
            generic map(
                TICKS => 24_000
            )
            port map(
                clk     => clk,
                rst     => rst,
                en      => to_en,
                fn      => to_fn,
                timeout => timeout
        );


    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;
                
                cff <= (others => '0');
                lenff <= (others => '0');

                buf <= (others => (others => '0'));
            elsif rising_edge(clk) then
                s <= sn;

                cff <= c;
                lenff <= len;

                buf <= bufn;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= nop;
                when nop => sn <= st when rx_av = '1' else nop;
                when st  => sn <= w4b when rxv = '1' else res;
                when w4b => sn <= sb when rx_av = '1' 
                             else res when timeout = '1' 
                             else w4b;
                when sb  => sn <= fin when cff = lenff-1 else w4b;
                when fin => sn <= res when msg_ack = '1' else fin;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
        begin
            c <= cff;
            len <= lenff;
            bufn <= buf;

            rx_ack <= '0';
            rxv <= '0';

            msg_av <= '0';
            msg_len <= (others => '0');
            msg <= (others => (others => '0'));
            
            to_en <= '0';
            to_fn <= '0';

            case s is
                when res =>
                    to_fn <= '0';
                    
                    c <= (others => '0');
                    len <= (others => '0');
                    bufn <= (others => (others => '0'));
                when nop =>
                when st  =>
                    rx_ack <= '1';
                    len <= unsigned(rx_o(CW-1 downto 0));

                    rxv <= '1' when unsigned(rx_o) > 0 and unsigned(rx_o) <= to_unsigned(BUFD, UWW) else '0';
                when w4b =>
                    to_en <= '1';
                when sb  =>
                    rx_ack <= '1';
                    to_fn <= '1';

                    c <= cff + 1;
                    bufn(to_integer(cff)) <= rx_o;
                when fin =>
                    msg_av <= '1';
                    msg_len <= lenff;
                    msg <= buf;
                when others =>
            end case;
        end process main;
end architecture rtl;
-- END modules/uartif/SimpleCmdUARTrxIf.vhdl

-- BEGIN modules/uartif/StreamUARTtxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	UART TX Streamer Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity StreamUARTtxIf is
    generic(
        BUFD : natural := 16;
        CW : natural := 5
    );
    port (
        clk: in std_ulogic;
        rst: in std_ulogic;

        -- UART TX Application Interface
        tx_en  : out std_ulogic;
        tx_i   : out std_ulogic_vector(UWW-1 downto 0);
        tx_ack : out std_ulogic;
        tx_fin : in  std_ulogic;

        -- Application Interface
        str_en  : in std_ulogic;
        str_len : in unsigned(CW-1 - 1 downto 0);
        str_buf : in uart_t(0 to BUFD-1);

        str_ack  : in std_ulogic;
        str_done : out std_ulogic
    );
end entity StreamUARTtxIf;

architecture rtl of StreamUARTtxIf is
    -- FSM Signals
        type s_t is (res, nop, lda, eva, dly, str, w4b, fin);
        signal s,sn : s_t; 
    
    -- Sequential Store Signals
        signal len, lenff : unsigned(CW-1 - 1 downto 0);
        signal c, cff : unsigned(CW - 1 downto 0);
        signal bufn, buf : uart_t(0 to BUFD-1);
begin
        -- FSM Processes
            ff: process(rst, clk)
            begin
                if rst = '1' then
                    s <= res;

                    lenff <= (others => '0');
                    cff <= (others => '0');
                    buf <= (others => (others => '0'));
                elsif rising_edge(clk) then
                    s <= sn;
                    
                    lenff <= len;
                    cff <= c;
                    buf <= bufn;
                end if;
            end process ff;
            
            fsm: process(all)
            begin
                case s is
                    when res => sn <= nop;
                    when nop => sn <= lda when str_en = '1' else nop;
                    when lda => sn <= fin when (lenff = 0 or lenff > BUFD-1) else eva;
                    when eva => sn <= fin when (cff = resize(lenff, CW)) else dly; 
                    when dly => sn <= str;
                    when str => sn <= w4b;
                    when w4b => sn <= eva when tx_fin = '1' else w4b;
                    when fin => sn <= res when str_ack = '1' else fin;
                    when others => sn <= s;
                end case;
            end process fsm;
            
            main: process(all)
            begin
                c <= cff;
                len <= lenff;
                bufn <= buf;

                tx_en <= '0';
                tx_ack <= '0';
                tx_i <= (others => '0');

                str_done <= '0';

                case s is
                    when res =>
                        c <= (others => '0');
                        len <= (others => '0');
                        bufn <= (others => (others => '0'));
                    when nop =>
                        len <= str_len;
                        bufn <= str_buf;
                    when lda =>
                    when eva =>
                        tx_ack <= '1';
                    when dly =>
                    when str =>
                        tx_en <= '1';
                        tx_i <= buf(to_integer(cff));

                        c <= cff + 1;
                    when w4b =>
                        --tx_ack <= tx_fin;
                    when fin =>
                        str_done <= '1';
                    when others =>
                end case;
            end process main;
    
end architecture rtl;
-- END modules/uartif/StreamUARTtxIf.vhdl

-- BEGIN modules/uartif/TimeoutIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Timeout Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity TimeoutIf is
    generic(
        TICKS : natural := 1000
    );
    port (
        clk: in std_ulogic;
        rst: in std_ulogic;

        en : in std_ulogic;
        fn : in std_ulogic;

        timeout : out std_ulogic      
    );
end entity TimeoutIf;

architecture Rtl of TimeoutIf is
    signal i : unsigned(15 downto 0);

    signal ffr, ffo, alr : std_ulogic;
begin
    srff : entity work.sr_ff
        port map(
            clk => clk,
            s   => en,
            r   => ffr,
            o   => ffo
    ); ffr <= rst or fn or alr;


    seq: process(rst, clk) 
    begin
        if rst = '1' then
            i <= (others => '0');
            timeout <= '0';
            alr <= '0';
        elsif rising_edge(clk) then
            if ffo = '1' then
                if i = to_unsigned(TICKS, i'length)-1 then
                    timeout <= '1';
                    alr <= '1';
                else
                    timeout <= '0';

                    i <= i+1;
                end if;
            else
                alr <= '0';
                timeout <= '0';
                i <= (others => '0');
            end if;
        end if;
    end process seq;
end architecture;
-- END modules/uartif/TimeoutIf.vhdl

-- BEGIN toplevel/toplevel.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Processor toplevel
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.sm_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity toplevel is
    port(
        -- Fundamental signals
            clk : in std_ulogic;
            rst : in std_ulogic;
            en : in  std_ulogic; -- [en] 
            o  : out std_ulogic_vector(1 downto 0); -- [done][err]

        -- Memory Interface
            ten  : out std_ulogic;
            doe  : out std_ulogic_vector(SM_W - 1 downto 0);
            dmo  : out std_ulogic_vector(SM_W - 1 downto 0);
            dmi  : in std_ulogic_vector(SM_W - 1 downto 0);
        
        -- Register bank external access
            re_cmd  : in std_ulogic_vector(1 downto 0);
            re_addr : in unsigned(WORDWIDTH-1 downto 0);
            re_i : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
            re_o : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        
        -- Debug signals
            --pc_dbg   :  unsigned(INSTD-1 downto 0);
        
        -- MMIO
            mm_d : in std_ulogic_vector(2**MMIOD-1 downto 0) := x"00000000";
            mm_i : in  reg_array_t(0 to 2**MMIOD-1);
            mm_o : out reg_array_t(0 to 2**MMIOD-1)
    );

end entity toplevel;

architecture rtl of toplevel is
    -- State control signals
        signal c_n      : std_ulogic; -- negative clock
        signal p        : phase_rec_t;

        signal advf, adva, adve : std_ulogic;
        signal pf, pa, pe       : std_ulogic;

    -- Register bank source
        signal reg_cmd    :  std_ulogic_vector(1 downto 0);
        signal reg_addr   :  unsigned(WORDWIDTH-1 downto 0);
        signal reg_i    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal reg_o   :  std_ulogic_vector(WORDWIDTH-1 downto 0);

    -- Register bank (mirror mode)
        signal rm_cmd  :  std_ulogic_vector(1 downto 0);
        signal rm_addr :  unsigned(WORDWIDTH-1 downto 0);
        signal rm_i    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal rm_o    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    -- Register bank (singular mode)
        signal rs_rd_a   :  std_ulogic;
        signal rs_rd_b   :  std_ulogic;
        signal rs_addr_a :  unsigned(REGD-1 downto 0);
        signal rs_addr_b :  unsigned(REGD-1 downto 0);
        signal rs_dout_a :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal rs_dout_b :  std_ulogic_vector(WORDWIDTH-1 downto 0);

    -- Instruction bank
        signal ins_o        :  inst_rec_t;
    
    -- Program Counter If
        signal pc_cmd   :  std_ulogic_vector(1 downto 0);
        signal pc_ovr   :  unsigned(INSTD-1 downto 0);
        signal pc_out   :  unsigned(INSTD-1 downto 0);

    -- Address Resolution If
        signal arif_en     :  std_ulogic;
        signal arif_rst    :  std_ulogic;
        signal arif_ins_o  :  inst_rec_t;

    -- Execution Unit
        signal exu_en       :  std_ulogic;
        signal exu_ins_addr :  unsigned(INSTD-1 downto 0);

    -- Accumulator If
        signal acc_rw  :  std_ulogic_vector(1 downto 0);
        signal acc_di  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal acc_do  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    
    -- Serial Instruction If
        signal sif_pre :  std_ulogic;


begin
    -- Low level entities
        arif_rstedge : entity work.edgend
            generic map(
                polarity => "rising"
            )
            port map(
                clk => clk,
                i   => en,
                o   => arif_rst
        );


    -- State Entities
        phaseif : entity work.FSMPhaseIf
            generic map(
                CW    => 3,
                LEN_F => 5,
                LEN_A => 5,
                LEN_E => 5
            )
            port map(
                clk => clk,
                rst => rst,
                en  => en,
                p   => p
            );
        pf <= '1' when p.o = f else '0';
        pa <= '1' when p.o = a else '0';
        pe <= '1' when p.o = e else '0';
        
        advf <= p.adv and pe;
        adva <= p.adv and pf;
        adve <= p.adv and pa;


    -- Bank Entities
        regb : entity work.RegisterBank
            port map(
                clk    => clk,
                rst    => rst,
                cmd    => reg_cmd,
                addr   => reg_addr,
                din    => reg_i,
                dout   => reg_o,
                rd_a   => rs_rd_a,
                rd_b   => rs_rd_b,
                addr_a => rs_addr_a,
                addr_b => rs_addr_b,
                dout_a => rs_dout_a,
                dout_b => rs_dout_b,
                mm_i   => mm_i,
                mm_o   => mm_o,
                mm_d   => mm_d
        );

        accif : entity work.AccumulatorIf
            port map(
                clk => clk,
                rst => rst,
                rw   => acc_rw,
                d_i  => acc_di,
                d_o  => acc_do
        );


    
    -- Multiplexers
        regb_mux : entity work.RegBankMuxIf
            port map(
                sel        => en,
                reg_cmd    => reg_cmd,
                reg_addr   => reg_addr,
                reg_i      => reg_i,
                reg_o      => reg_o,
                reg_0_cmd  => re_cmd, 
                reg_0_addr => re_addr,
                reg_0_i    => re_i,
                reg_0_o    => re_o,
                reg_1_cmd  => rm_cmd,
                reg_1_addr => rm_addr,
                reg_1_i    => rm_i,
                reg_1_o    => rm_o
        );
    
    -- Address Resolution
        arif : entity work.AddressResolutionIf
            port map(
                clk    => clk,
                rst    => arif_rst,
                en     => arif_en,
                flag   => o,
                rd_a   => rs_rd_a,
                rd_b   => rs_rd_b,
                addr_a => rs_addr_a,
                addr_b => rs_addr_b,
                din_a  => rs_dout_a,
                din_b  => rs_dout_b,
                ins_i  => ins_o,
                ins_o  => arif_ins_o
        );

    -- Instruction Memory Interface
        smif : entity work.SerialInstructionIf
            port map(
                clk => clk,
                rst => rst,
                ten => ten,
                doe => doe,
                dmo => dmo,
                dmi => dmi,
                pre => sif_pre,
                sta => advf,
                cpc => pc_out,
                ins => ins_o
        );

    -- Main Entities
        pcif : entity work.ProgramCounterIf
            port map(
                clk => clk,
                rst => rst,
                cmd => pc_cmd,
                ovr => pc_ovr,
                pc  => pc_out
        );

        exu : entity work.ExecutionUnit
            port map(
                clk       => clk,
                rst       => rst,
                en        => exu_en,
                pc_cmd    => pc_cmd,
                pc_ovr    => pc_ovr,
                reg_cmd   => rm_cmd,
                reg_addr  => rm_addr,
                reg_din   => rm_i,
                reg_dout  => rm_o,
                acc_rw    => acc_rw,
                acc_di    => acc_di,
                acc_do    => acc_do,
                ins_i     => arif_ins_o
        );


    -- Logic
    c_n <= not clk;

    arif_en <= adva or pa;

    exu_en <= pe;-- or adve;

    sif_pre <= or pc_cmd;
end architecture rtl;
-- END toplevel/toplevel.vhdl

-- BEGIN toplevel/t3.harness.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	ASIC IO layout interface (Tiny Tapeout wrapper)
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.sm_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;

entity t3_harness is
    port(
        -- Tiny Tapeout standard signals
        clk     : in  std_ulogic;
        rst_n   : in  std_ulogic;
        ena     : in  std_ulogic;
        ui_in   : in  std_ulogic_vector(7 downto 0);
        uo_out  : out std_ulogic_vector(7 downto 0);
        uio_in  : in  std_ulogic_vector(7 downto 0);
        uio_out : out std_ulogic_vector(7 downto 0);
        uio_oe  : out std_ulogic_vector(7 downto 0);

        -- Internal mux
        imux_sel : in std_ulogic;

        -- Register bank external access
        re_cmd  : in std_ulogic_vector(1 downto 0);
        re_addr : in unsigned(WORDWIDTH-1 downto 0);
        re_i : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        re_o : out std_ulogic_vector(WORDWIDTH-1 downto 0);

        -- T3 Interface
        t3_x : out std_ulogic_vector(7 downto 0);
        t3_a : out std_ulogic_vector(7 downto 0);
        t3_b : out std_ulogic_vector(7 downto 0);
        t3_q : in  std_ulogic_vector(7 downto 0)
    );
end entity t3_harness;

architecture rtl of t3_harness is
    signal rst :  std_ulogic;
    signal o   :  std_ulogic_vector(1 downto 0);
    signal en  :  std_ulogic_vector(1 downto 0);

    signal tx : std_ulogic;
    signal rx : std_ulogic;

    signal pin_o : std_ulogic_vector(MM_PINO_W-1 downto 0);
    signal pin_i : std_ulogic_vector(MM_PINI_W-1 downto 0);

    signal ten :  std_ulogic;
    signal doe :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmo :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmi :  std_ulogic_vector(SM_W-1 downto 0);

    signal ri_cmd  :  std_ulogic_vector(1 downto 0);
    signal ri_addr :  unsigned(WORDWIDTH-1 downto 0);
    signal ri_i    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal ri_o    :  std_ulogic_vector(WORDWIDTH-1 downto 0);

    signal rh_cmd  :  std_ulogic_vector(1 downto 0);
    signal rh_addr :  unsigned(WORDWIDTH-1 downto 0);
    signal rh_i    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal rh_o    :  std_ulogic_vector(WORDWIDTH-1 downto 0);

begin

    i_asic_harness : entity work.asic_harness
        port map(
            clk         => clk,
            rst         => rst_n,
            en          => en,
            o           => o,
            re_cmd      => ri_cmd,
            re_addr     => ri_addr,
            re_i        => ri_i,
            re_o        => ri_o,
            ten         => ten,
            doe         => doe,
            dmo         => dmo,
            dmi         => dmi,
            pin_o       => pin_o,
            pin_i       => pin_i,
            t3_x        => t3_x,
            t3_a        => t3_a,
            t3_b        => t3_b,
            t3_q        => t3_q
        );

    i_HostUARTIf : entity work.HostUARTIf
        generic map(
            CLK_HZ => 25_000_000,
            BAUD   => 115200
        )
        port map(
            clk      => clk,
            rst      => rst,
            rx       => rx,
            tx       => tx,
            ram_en   => open,
            ram_wren => open,
            ram_mask => open,
            ram_addr => open,
            ram_din  => open,
            ram_dout => (others => '0'),
            re_cmd   => rh_cmd,
            re_addr  => rh_addr,
            re_i     => rh_i,
            re_o     => rh_o
        );
    regb_mux : entity work.RegBankMuxIf
        port map(
            sel        => imux_sel,
            reg_cmd    => ri_cmd,
            reg_addr   => ri_addr,
            reg_i      => ri_i,
            reg_o      => ri_o,
            reg_0_cmd  => re_cmd, 
            reg_0_addr => re_addr,
            reg_0_i    => re_i,
            reg_0_o    => re_o,
            reg_1_cmd  => rh_cmd,
            reg_1_addr => rh_addr,
            reg_1_i    => rh_i,
            reg_1_o    => rh_o
        );

    rst <= not rst_n;

    uo_out <= '0' & tx & pin_o(3 downto 0) & o;
    rx <= ui_in(7);
    en <= '0' & ena;

    pin_i <= ui_in(6 downto 1);

    uio_out <= dmo;
    uio_oe <= doe;
    dmi <= uio_in;
end architecture rtl;

-- END toplevel/t3.harness.vhdl

-- BEGIN toplevel/asic.harness.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	ASIC harness
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.sm_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity asic_harness is
    port(
        -- Fundamental signals
        clk : in std_ulogic;
        rst : in std_ulogic;
        en : in  std_ulogic_vector(1 downto 0);
        o  : out std_ulogic_vector(1 downto 0);
        
        -- Register bank external access
        re_cmd  : in std_ulogic_vector(1 downto 0);
        re_addr : in unsigned(WORDWIDTH-1 downto 0);
        re_i : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        re_o : out std_ulogic_vector(WORDWIDTH-1 downto 0);

        -- Memory Interface
        ten  : out std_ulogic;
        doe  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmo  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmi  : in std_ulogic_vector(SM_W - 1 downto 0);

        -- IOs
        pin_o : out std_ulogic_vector(MM_PINO_W-1 downto 0);
        pin_i : in  std_ulogic_vector(MM_PINI_W-1 downto 0);

        -- T3 Interface
        t3_x : out std_ulogic_vector(7 downto 0);
        t3_a : out std_ulogic_vector(7 downto 0);
        t3_b : out std_ulogic_vector(7 downto 0);
        t3_q : in  std_ulogic_vector(7 downto 0) := (others => '0')
    );

end entity asic_harness;

architecture rtl of asic_harness is
    signal mm_i : reg_array_t(0 to 2**MMIOD-1);
    signal mm_o : reg_array_t(0 to 2**MMIOD-1) := (others => (others => '0'));        
    constant mm_d : std_ulogic_vector(2**MMIOD-1 downto 0)
                  --:= "0000 0000 0000 0111 0000 0000 0000 0001";
                  := x"0_0_0_7_0_0_0_1";

begin  
    i_toplevel : entity work.toplevel
        port map(
            clk         => clk,
            rst         => rst,
            en          => en(0),
            o           => o,
            ten         => ten,
            doe         => doe,
            dmo         => dmo,
            dmi         => dmi,
            re_cmd      => re_cmd,
            re_addr     => re_addr,
            re_i        => re_i,
            re_o        => re_o,
            mm_i        => mm_i,
            mm_o        => mm_o,
            mm_d        => mm_d
        );
    -- MMIO
        pin_o <= mm_o(0)(MM_PINO_W-1 downto 0);
        mm_i(1) <= pin_i & padding((WORDWIDTH-MM_PINI_W)-1 downto 0);

        t3_x <= mm_o(16);
        t3_a <= mm_o(17);
        t3_b <= mm_o(18);
        mm_i(19) <= t3_q;

end architecture rtl;
-- END toplevel/asic.harness.vhdl

-- BEGIN toplevel/tt_um_opi_siliconpudx.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	ASIC IO layout interface (Tiny Tapeout wrapper)
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.sm_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;

entity tt_um_opi_siliconpudx is
    port(
        -- Tiny Tapeout standard signals
        clk     : in  std_ulogic;
        rst_n   : in  std_ulogic;
        ena     : in  std_ulogic;
        ui_in   : in  std_ulogic_vector(7 downto 0);
        uo_out  : out std_ulogic_vector(7 downto 0);
        uio_in  : in  std_ulogic_vector(7 downto 0);
        uio_out : out std_ulogic_vector(7 downto 0);
        uio_oe  : out std_ulogic_vector(7 downto 0)
    );
end entity tt_um_opi_siliconpudx;

architecture rtl of tt_um_opi_siliconpudx is
    signal rst :  std_ulogic;
    signal o   :  std_ulogic_vector(1 downto 0);
    signal en  :  std_ulogic_vector(1 downto 0);

    signal tx : std_ulogic;
    signal rx : std_ulogic;

    signal pin_o : std_ulogic_vector(MM_PINO_W-1 downto 0);
    signal pin_i : std_ulogic_vector(MM_PINI_W-1 downto 0);

    signal ten :  std_ulogic;
    signal doe :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmo :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmi :  std_ulogic_vector(SM_W-1 downto 0);
    
    signal t3_x : std_ulogic_vector(7 downto 0);
    signal t3_a : std_ulogic_vector(7 downto 0);
    signal t3_b : std_ulogic_vector(7 downto 0);
    signal t3_q : std_ulogic_vector(7 downto 0);

begin

    i_asic_harness : entity work.asic_harness
        port map(
            clk         => clk,
            rst         => rst_n,
            en          => en,
            o           => o,
            re_cmd      => (others => '0'),
            re_addr     => (others => '0'),
            re_i        => (others => '0'),
            re_o        => open,
            ten         => ten,
            doe         => doe,
            dmo         => dmo,
            dmi         => dmi,
            pin_o       => pin_o,
            pin_i       => pin_i,
            t3_x       => open,
            t3_a       => open,
            t3_b       => open,
            t3_q       => (others => '0')
        );

    rst <= not rst_n;

    uo_out <= '0' & tx & pin_o(3 downto 0) & o;
    rx <= ui_in(7);
    en <= '0' & ena;

    pin_i <= ui_in(6 downto 1);

    uio_out <= dmo;
    uio_oe <= doe;
    dmi <= uio_in;
end architecture rtl;

-- END toplevel/tt_um_opi_siliconpudx.vhdl
