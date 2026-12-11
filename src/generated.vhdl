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

-- Multi-bit D-En-FlipFlop

    library ieee;
    use ieee.std_logic_1164.all;
    entity den_ffn is
        generic(
            W : natural := 8
        );
        port (
            clk : in std_ulogic;
            rst : in std_ulogic;
            en  : in std_ulogic;

            i : in std_ulogic_vector(W - 1 downto 0);
            o : out std_ulogic_vector(W - 1 downto 0)
        );
    end entity den_ffn;

    architecture rtl of den_ffn is
    begin
        seq : process(clk)
        begin
            if rst = '1' then
                o <= (others => '0');
            elsif rising_edge(clk) then
                o <= i when en = '1';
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
        signal shift : std_ulogic_vector(0 to DELAY-1) := (others => '0');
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
                else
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

-- Two-stage wide synchronizer
    library ieee;
    use ieee.std_logic_1164.all;

    entity sync2w is
        generic(
            W : natural := 8
        );
        port(
            clk : in std_ulogic;
            rst : in std_ulogic;
            
            i : in  std_ulogic_vector(W-1 downto 0);
            o : out std_ulogic_vector(W-1 downto 0)
        );
    end entity sync2w;

    architecture bhv of sync2w is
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

-- BEGIN components/rst_sync.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Reset synchronizer
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;

entity rst_sync is
    generic(
        POL: string := "ah"
    );
    port (
        clk: in std_ulogic;
        
        ri : in  std_ulogic;
        ro : out std_ulogic        
    );
end entity rst_sync;

architecture rtl of rst_sync is
    signal synch, metah : std_ulogic := '1';
    signal syncl, metal : std_ulogic := '0';
begin

    ah: if POL = "ah" generate
        seq: process(ri, clk)
        begin
            if ri = '1' then 
                synch <= '1';
                metah <= '1';
            elsif rising_edge(clk) then
                metah <= '0';
                synch <= metah;
            end if;
        end process seq;

        ro <= synch;
    end generate;

    al: if POL = "al" generate
        seq: process(ri, clk)
        begin
            if ri = '0' then 
                syncl <= '0';
                metal <= '0';
            elsif rising_edge(clk) then
                metal <= '1';
                syncl <= metal;
            end if;
        end process seq;

        ro <= syncl;
    end generate;
end architecture rtl;
-- END components/rst_sync.vhdl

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
    constant BUFD : natural := 8;
    constant DIVW : natural := UWW*3;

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
        bop,  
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
    constant COMMANDS : cmd_array_t := (ndf,nop,inc,dec,isz,jmp,stp,wrr,bop,izb,mss,others => ndf);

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
                when bop => return std_ulogic_vector(to_unsigned(8, ICMDW));
                when izb => return std_ulogic_vector(to_unsigned(9, ICMDW));
                when mss => return std_ulogic_vector(to_unsigned(10, ICMDW));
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
        constant MMIOD : natural := 6;

        constant GPSMI_W : natural := 6;
    
    -- MMIO Addresses
        type addr_t is array(natural range<>) of natural;

constant MM_A_GPSMII : addr_t(0 to 5) := (16#00#, 16#01#, 16#02#, 16#03#, 16#04#, 16#05#);

        constant MM_A_GPSMIO : addr_t(0 to 5) := (16#08#, 16#09#, 16#0A#, 16#0B#, 16#0C#, 16#0D#);

        constant MM_A_WDE : natural := 16#17#;
        constant MM_A_WJL : natural := 16#06#;
        constant MM_A_WJH : natural := 16#07#;
        constant MM_A_WIL : natural := 16#0E#;
        constant MM_A_WIH : natural := 16#0F#;
        constant MM_A_WDG : addr_t(0 to 4) := (MM_A_WDE, MM_A_WJL, MM_A_WJH, MM_A_WIL, MM_A_WIH);

        constant MM_A_T3A : natural := 16#10#;
        constant MM_A_T3B : natural := 16#11#;
        constant MM_A_T3Q : natural := 16#12#;

        constant MM_A_RSC : natural := 16#13#;
        constant MM_A_RSA : natural := 16#14#;
        constant MM_A_RSI : natural := 16#15#;
        constant MM_A_RGS : addr_t(0 to 2) := (MM_A_RSC, MM_A_RSA, MM_A_RSI);
        constant MM_A_RSO : natural := 16#16#;

        constant MM_A_IM0 : natural := 16#18#;
        constant MM_A_IM1 : natural := 16#19#;
        constant MM_A_IQV : natural := 16#1A#;
        constant MM_A_IQP : natural := 16#1B#;
        constant MM_A_IRQ : addr_t(0 to 3) := (MM_A_IM0, MM_A_IM1, MM_A_IQV, MM_A_IQP);

        constant MM_A_DVA : natural := 16#1C#;
        constant MM_A_DVB : natural := 16#1D#;
        constant MM_A_DVO : natural := 16#1E#;
        constant MM_A_DVR : natural := 16#1F#;

        constant MM_A_UTX : natural := 16#25#;
        constant MM_A_UXO : addr_t(0 to 3) := (MM_A_UTX, 16#3D#, 16#3E#, 16#3F#); -- maps to UF0..UF2 in table
        constant MM_A_URX : natural := 16#26#;

        constant MM_A_TMI : addr_t(0 to 4) := (16#20#, 16#21#, 16#22#, 16#23#, 16#24#);
        constant MM_A_TMC : addr_t(0 to 4) := (16#28#, 16#29#, 16#2A#, 16#2B#, 16#2C#);

        constant MM_A_MLX : natural := 16#2D#;
        constant MM_A_MLA : natural := 16#2E#;
        constant MM_A_MLB : natural := 16#2F#;
        constant MM_A_MLI : addr_t(0 to 2) := (MM_A_MLX, MM_A_MLA, MM_A_MLB);
        constant MM_A_MLO : addr_t(0 to 3) := (16#34#, 16#35#, 16#36#, 16#37#);

        constant MM_A_BPX : natural := 16#30#;
        constant MM_A_BPA : natural := 16#31#;
        constant MM_A_BPB : natural := 16#32#;
        constant MM_A_BLP : addr_t(0 to 2) := (MM_A_BPX, MM_A_BPA, MM_A_BPB);
        constant MM_A_BPO : natural := 16#33#;

        constant MM_A_JPH : natural := 16#38#;
        constant MM_A_JPS : natural := 16#39#;
        constant MM_A_JPI : addr_t(0 to 1) := (MM_A_JPH, MM_A_JPS);

        constant MM_A_RNG : natural := 16#27#;
        constant MM_A_STM : natural := 16#3A#;
        constant MM_A_STP : natural := 16#3B#;
        constant MM_A_MSL : natural := 16#3C#;
end package register_pkg;
-- END components/packages/register.pkg.vhdl

-- BEGIN components/sram/sram.enhanced.vhdl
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

entity esram is
    generic (
        IS_DP : boolean := true
    );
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
end entity esram;

architecture macro of esram is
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

    component SP6TRBlock_128x8 is
        port(
            a   : in std_ulogic_vector(6 downto 0);
            d   : in std_ulogic_vector(7 downto 0);
            we  : in std_ulogic;
            clk : in std_ulogic;
            q  : out std_ulogic_vector(7 downto 0)
        );
    end component;
begin
    dp : if IS_DP = true generate
        sram : DP8TRBlock_128x8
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
    end generate dp;

    sp : if IS_DP = false generate
        sram : SP6TRBlock_128x8
            port map(
                a   => a1,
                d   => d1,
                we  => we1,
                clk => clk1,
                q   => q1
        );
    end generate sp;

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
-- END components/sram/sram.enhanced.vhdl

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
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        en  : in std_ulogic;

        ticks : in std_ulogic_vector(DIVW-1 downto 0);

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
                    if cdc = unsigned(ticks)-1 then
                        cdc <= (others => '0');
                        cx <= '1';
                    else                
                        if cdc = (unsigned(ticks)/2)-1 then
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
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        
        ticks : in std_ulogic_vector(DIVW-1 downto 0);
        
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
        tx_fin : out std_ulogic;
        tx_rdy : out std_ulogic
    );
end entity UartIf;

architecture rtl of UartIf is
begin
    txif : entity work.UartTxIf
        port map(
            clk => clk,
            rst => rst,
            ticks => ticks,
            tx  => tx,
            en  => tx_en,
            i   => tx_i,
            fin => tx_fin,
            rdy => tx_rdy
    );
    rxif : entity work.UartRxIf
        port map(
            clk => clk,
            rst => rst,
            ticks => ticks,
            rx  => rx,
            av  => rx_av,
            o   => rx_o,
            ack => rx_ack
    );
end architecture rtl;
-- END components/uart/UartIf.vhdl

-- BEGIN components/uart/UartMuxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	UART Mux Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity UartMuxIf is
    port (
        sel : in std_ulogic;
        
        rx : in std_ulogic;
        tx : out std_ulogic;
        
        rx_0 : out std_ulogic;
        tx_0 : in std_ulogic;
        
        rx_1 : out std_ulogic;
        tx_1 : in std_ulogic
    );
end entity UartMuxIf;

architecture rtl of UartMuxIf is
begin
    tx <= tx_1 when sel = '1' else tx_0;
    rx_0 <= rx when sel = '0' else '1';
    rx_1 <= rx when sel = '1' else '1';
end architecture rtl;
-- END components/uart/UartMuxIf.vhdl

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
    port (
        clk: in std_ulogic;
        rst: in std_ulogic;
        
        ticks : in std_ulogic_vector(DIVW-1 downto 0);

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
            port map(
                clk => clk,
                rst => rst,
                en  => rx_en,
                ticks => ticks,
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
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        ticks : in std_ulogic_vector(DIVW-1 downto 0);

        -- UART Output
        tx : out  std_ulogic;

        -- Application interface
        en  : in std_ulogic;
        i   : in std_ulogic_vector(UWW-1 downto 0);
        rdy : out std_ulogic;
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
            port map(
                clk => clk,
                rst => rst,
                en  => txen,
                ticks => ticks,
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
                when fn  => sn <= res;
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
            rdy <= '0';

            case s is
                when res => 
                    txn <= '1';
                    c <= (others => '0');
                when nop => 
                    rdy <= '1';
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

-- BEGIN modules/int/InterruptLoaderIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Interrupt loader interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity InterruptLoaderIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic        
    );
end entity InterruptLoaderIf;

architecture Rtl of InterruptLoaderIf is
begin
end architecture;
-- END modules/int/InterruptLoaderIf.vhdl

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

-- BEGIN modules/phase/PhasedUpdateGuardIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Phased Update Guard Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity PhasedUpdateGuardIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        phase_allow : in std_ulogic;

        trq : in std_ulogic;
        o   : out std_ulogic
    );
end entity PhasedUpdateGuardIf;

architecture rtl of PhasedUpdateGuardIf is
    -- FSM Signals
        type s_t is (res, idl, awa, tog);
        signal s, sn : s_t;

    -- FF signals
        signal req, reqff : std_ulogic;
begin
    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;

                reqff <= '0';
            elsif rising_edge(clk) then
                s <= sn;
                
                reqff <= req;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= idl;
                when idl => sn <= awa when trq = '1' else idl;
                when awa => sn <= tog when phase_allow = '1' else awa;
                when tog => sn <= res;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
        begin
            req <= reqff;

            case s is
                when res =>
                    req <= '0';
                when idl =>
                when awa =>
                when tog =>
                    req <= not reqff;
                when others =>
            end case;
        end process main;

    -- Combinatorial logic
        o <= reqff;
    
end architecture rtl;
-- END modules/phase/PhasedUpdateGuardIf.vhdl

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
        if rst = '1' then
            phase <= (others => '0');
            tempff <= (others => '0');
        elsif rising_edge(clk) then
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
        variable merged   : std_ulogic_vector(PARAMW * 2 - 1 downto 0);
        variable local    : std_ulogic_vector(WORDWIDTH - 1 downto 0);
        variable localbit : std_ulogic;
    begin
        merged := ins_i.param0 & ins_i.param1;
        local := (others => '0');
        localbit := '0';
        
        pc_cmd <= "00";
        pc_ovr <= (others => '0');

        reg_cmd  <= "00";
        reg_addr <= (others => '0');
        reg_din  <= (others => '0');
        
        temp <= tempff;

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
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                            reg_din <= std_ulogic_vector(unsigned(reg_dout) - unsigned(ins_i.param1));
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
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                            reg_din  <= std_ulogic_vector(unsigned(reg_dout) + unsigned(ins_i.param1));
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
                            reg_addr <= unsigned(ins_i.param0);
                            reg_din  <= ins_i.param1;
                        when x"1" => pc_cmd <= "10";
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0);
                            reg_din  <= ins_i.param1;
                        when others =>
                    end case;
                when bop =>
                    case phase is
                        when x"0" => pc_cmd <= "10";
                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0);
                        when x"1" =>
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0);
                            reg_din <= reg_dout;
                            temp <= reg_dout;

                            case ins_i.param1(WORDWIDTH-1 downto WORDWIDTH-3) is
                                when "000" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '0';
                                when "001" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '1';
                                when "010" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '0';
                                when "011" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '1';
                                when "100" =>
                                    reg_din(to_integer(unsigned(ins_i.param1))) 
                                        <= not reg_dout(to_integer(unsigned(ins_i.param1)));
                                when "110" =>
                                    reg_din(to_integer(unsigned(ins_i.param1))) 
                                        <= not reg_dout(to_integer(unsigned(ins_i.param1)));
                                when others =>
                            end case;
                        when x"2" => temp <= (others => '0');
                            reg_cmd  <= "01";
                            reg_addr <= unsigned(ins_i.param0);
                            reg_din <= reg_dout;

                            case ins_i.param1(WORDWIDTH-1 downto WORDWIDTH-3) is
                                when "000" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '0';
                                when "001" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '1';
                                when "010" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '1';
                                when "011" =>
                                    reg_din(to_integer(unsigned(ins_i.param1)))  <= '0';
                                when "100" =>
                                    reg_din(to_integer(unsigned(ins_i.param1))) 
                                        <= not tempff(to_integer(unsigned(ins_i.param1)));
                                when "110" =>
                                    reg_din(to_integer(unsigned(ins_i.param1))) 
                                        <= tempff(to_integer(unsigned(ins_i.param1)));
                                when others =>
                            end case;
                        when others =>
                    end case;                
                when izb =>    
                    case phase is
                        when x"0" =>
                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                        when x"1" =>
                            reg_cmd  <= "10";
                            reg_addr <= unsigned(ins_i.param0(WORDWIDTH - 1 downto 0));
                        when x"2" =>
                            localbit := reg_dout(to_integer(unsigned(ins_i.param0(2 downto 0))));
                            pc_cmd <= "01" when localbit = '0' else "10";
                        when others =>
                    end case;
                when mss =>
                when others =>
                    case phase is
                        when x"0" => pc_cmd <= "10";
                        when x"3" => temp <= (others => '0');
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
        addr : out unsigned(WORDWIDTH - 1 downto 0);        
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
        addr <= (others => '0');
        cdn <= cd;
        opn <= op;

        case s is
            when nop => 
            when set =>
                addr <= unsigned(i_p(WORDWIDTH - 1 downto 0));

                cdn <= cd + 1;
            when res =>
                addr <= unsigned(din(WORDWIDTH - 1 downto 0));
                
                cdn <= cd + 1;
            when push =>       
                addr <= unsigned(din(WORDWIDTH - 1 downto 0));  
                 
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
        addr_a : out unsigned(WORDWIDTH - 1 downto 0);        
        addr_b : out unsigned(WORDWIDTH - 1 downto 0);        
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

    flag(1) <= '1' when ins_o.cmd = stp and endl = '1' else '0';
    flag(0) <= '1' when ins_o.cmd = ndf and endl = '1' else '0';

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

-- BEGIN modules/mux/sram/SramMergeIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	SRAM Merger Interface Mux
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity SramMergeIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- Source Interface
        t_w : in std_ulogic;
        t_a : in unsigned(WORDWIDTH-1 downto 0);
        t_i : in std_ulogic_vector(WORDWIDTH-1 downto 0);
        t_o : out std_ulogic_vector(WORDWIDTH-1 downto 0);

        -- SRAM Interfaces
        s0w : out std_ulogic;
        s0a : out unsigned(6 downto 0);
        s0i : out std_ulogic_vector(7 downto 0);
        s0o : in  std_ulogic_vector(7 downto 0);
        
        s1w : out std_ulogic;
        s1a : out unsigned(6 downto 0);
        s1i : out std_ulogic_vector(7 downto 0);
        s1o : in  std_ulogic_vector(7 downto 0)
        
    );
end entity SramMergeIf;

architecture Rtl of SramMergeIf is
    signal sel, seld : std_ulogic;
begin
    sel_shift : entity work.n_shift1b
        generic map( DELAY => 1 )
        port map(
            clk => clk,
            rst => rst,
            i   => sel,
            o   => seld
    );

    mux : process(all)
        variable seli : std_ulogic;
    begin
        seli := t_a(WORDWIDTH-1);
        sel <= seli;

        if seli = '1' then
            s1w <= t_w;
            s1a <= t_a(WORDWIDTH-2 downto 0);
            s1i <= t_i;
            s0w <= '0';
            s0a <= (others => '0');
            s0i <= (others => '0');
        else
            s0w <= t_w;
            s0a <= t_a(WORDWIDTH-2 downto 0);
            s0i <= t_i;
            s1w <= '0';
            s1a <= (others => '0');
            s1i <= (others => '0');
        end if;

        t_o <= s1o when seld = '1' else s0o;
    end process;
    
end architecture;
-- END modules/mux/sram/SramMergeIf.vhdl

-- BEGIN modules/mux/sram/SramMuxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	SRAM Mux Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity SramMuxIf is
    port (
        sel : in std_ulogic;

        -- Source interface
        t_w : in std_ulogic;
        t_a : in unsigned(WORDWIDTH-1 downto 0);
        t_i : in std_ulogic_vector(WORDWIDTH-1 downto 0);
        t_o : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        
        -- SRAM Merged A
        s0w : out std_ulogic;
        s0a : out unsigned(WORDWIDTH-1 downto 0);
        s0i : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        s0o : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        
        -- SRAM Merged B
        s1w : out std_ulogic;
        s1a : out unsigned(WORDWIDTH-1 downto 0);
        s1i : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        s1o : in  std_ulogic_vector(WORDWIDTH-1 downto 0)
    );
end entity SramMuxIf;

architecture Rtl of SramMuxIf is
begin
    mux: process(all)
    begin
        if sel = '1' then
            s1w <= t_w;
            s1a <= t_a;
            s1i <= t_i;

            s0w <= '0';
            s0a <= (others => '0');
            s0i <= (others => '0');

            t_o <= s1o;
        else
            s1w <= '0';
            s1a <= (others => '0');
            s1i <= (others => '0');

            s0w <= t_w;
            s0a <= t_a;
            s0i <= t_i;
            
            t_o <= s0o;
        end if;
    end process mux;
    
end architecture;
-- END modules/mux/sram/SramMuxIf.vhdl

-- BEGIN modules/mux/sram/SramCrossoverIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	SRAM Mux Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity SramCrossoverIf is
    port (
        sel : in std_ulogic; -- straight when 0, crossed when 1

        -- Source interface A
        taw : in std_ulogic;
        taa : in unsigned(WORDWIDTH-1 downto 0);
        tai : in std_ulogic_vector(WORDWIDTH-1 downto 0);
        tao : out std_ulogic_vector(WORDWIDTH-1 downto 0);

        -- Source interface B
        tbw : in std_ulogic;
        tba : in unsigned(WORDWIDTH-1 downto 0);
        tbi : in std_ulogic_vector(WORDWIDTH-1 downto 0);
        tbo : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        
        -- SRAM Merged A
        saw : out std_ulogic;
        saa : out unsigned(WORDWIDTH-1 downto 0);
        sai : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        sao : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        
        -- SRAM Merged B
        sbw : out std_ulogic;
        sba : out unsigned(WORDWIDTH-1 downto 0);
        sbi : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        sbo : in  std_ulogic_vector(WORDWIDTH-1 downto 0)
    );
end entity SramCrossoverIf;

architecture Rtl of SramCrossoverIf is
begin
    mux: process(all)
    begin
        if sel = '1' then
            sbw <= taw;
            sba <= taa;
            sbi <= tai;

            saw <= tbw;
            saa <= tba;
            sai <= tbi;
            
            tao <= sbo;
            tbo <= sao;
        else
            sbw <= tbw;
            sba <= tba;
            sbi <= tbi;

            saw <= taw;
            saa <= taa;
            sai <= tai;
            
            tao <= sao;
            tbo <= sbo;
        end if;
    end process mux;
end architecture;
-- END modules/mux/sram/SramCrossoverIf.vhdl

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
        sen <= '1' when cmd(1) = '1' else '0' when s = res or s = idl or s = fin else '1';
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
        
        -- External control
        phase : in phase_rec_t;
        rotate : in std_ulogic;
        
        -- Mirror mode
        rw   : in  std_ulogic_vector(1 downto 0);
        addr : in  unsigned(WORDWIDTH - 1 downto 0); 
        din  : in  std_ulogic_vector(WORDWIDTH - 1 downto 0);
        dout : out std_ulogic_vector(WORDWIDTH - 1 downto 0);
        
        -- Parallel mode
        addr_a : in unsigned(WORDWIDTH - 1 downto 0);
        dout_a : out std_ulogic_vector(WORDWIDTH - 1 downto 0);

        addr_b : in unsigned(WORDWIDTH - 1 downto 0);        
        dout_b : out std_ulogic_vector(WORDWIDTH - 1 downto 0);

        -- Secondary access
        mmsc : in  std_ulogic_vector(2 downto 0);
        mmsa : in  unsigned(WORDWIDTH - 1 downto 0); 
        mmsi : in  std_ulogic_vector(WORDWIDTH - 1 downto 0);
        mmso : out std_ulogic_vector(WORDWIDTH - 1 downto 0);
        mmsu : out std_ulogic;

        -- MMIO Passthrough
        mmmc : out std_ulogic_vector(1 downto 0);
        mmma : out unsigned(MMIOD-1 downto 0);
        mmmi : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        mmmo : in  std_ulogic_vector(WORDWIDTH-1 downto 0);

        -- SRAM Access (master)
            ms0w0 : out std_ulogic;
            ms0a0 : out unsigned(6 downto 0);
            ms0i0 : out std_ulogic_vector(7 downto 0);
            ms0o0 : in  std_ulogic_vector(7 downto 0);

            ms0w1 : out std_ulogic;
            ms0a1 : out unsigned(6 downto 0);
            ms0i1 : out std_ulogic_vector(7 downto 0);
            ms0o1 : in  std_ulogic_vector(7 downto 0);

            ms1w0 : out std_ulogic;
            ms1a0 : out unsigned(6 downto 0);
            ms1i0 : out std_ulogic_vector(7 downto 0);
            ms1o0 : in  std_ulogic_vector(7 downto 0);

            ms1w1 : out std_ulogic;
            ms1a1 : out unsigned(6 downto 0);
            ms1i1 : out std_ulogic_vector(7 downto 0);
            ms1o1 : in  std_ulogic_vector(7 downto 0);

        -- SRAM Access (secondary)
            ss0w0 : out std_ulogic;
            ss0a0 : out unsigned(6 downto 0);
            ss0i0 : out std_ulogic_vector(7 downto 0);
            ss0o0 : in  std_ulogic_vector(7 downto 0);

            ss0w1 : out std_ulogic;
            ss0a1 : out unsigned(6 downto 0);
            ss0i1 : out std_ulogic_vector(7 downto 0);
            ss0o1 : in  std_ulogic_vector(7 downto 0);

            ss1w0 : out std_ulogic;
            ss1a0 : out unsigned(6 downto 0);
            ss1i0 : out std_ulogic_vector(7 downto 0);
            ss1o0 : in  std_ulogic_vector(7 downto 0);

            ss1w1 : out std_ulogic;
            ss1a1 : out unsigned(6 downto 0);
            ss1i1 : out std_ulogic_vector(7 downto 0);
            ss1o1 : in  std_ulogic_vector(7 downto 0)
    );
end entity RegisterBank;

architecture rtl of RegisterBank is
    -- Internal FSM Signals
        type ss_t is (res, idl, pc, ww, fd, wr, rd, ld);
        signal ss, ssn : ss_t;
        signal phasef, phasestillf : std_ulogic;
    
    -- Internal SRAM Merge signals
        signal m0w :  std_ulogic;
        signal m0a :  unsigned(WORDWIDTH-1 downto 0);
        signal m0i :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal m0o :  std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal m1w :  std_ulogic;
        signal m1a :  unsigned(WORDWIDTH-1 downto 0);
        signal m1i :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal m1o :  std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal s0w :  std_ulogic;
        signal s0a :  unsigned(WORDWIDTH-1 downto 0);
        signal s0i :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal s0o :  std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal s1w :  std_ulogic;
        signal s1a :  unsigned(WORDWIDTH-1 downto 0);
        signal s1i :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal s1o :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    
    -- Internal SRAM Mux signals
        signal maw :  std_ulogic;
        signal maa :  unsigned(WORDWIDTH-1 downto 0);
        signal mai :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal mao :  std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal mbw :  std_ulogic;
        signal mba :  unsigned(WORDWIDTH-1 downto 0);
        signal mbi :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal mbo :  std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal saw :  std_ulogic;
        signal saa :  unsigned(WORDWIDTH-1 downto 0);
        signal sai :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal sao :  std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal sbw :  std_ulogic;
        signal sba :  unsigned(WORDWIDTH-1 downto 0);
        signal sbi :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal sbo :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    
    -- Secondary Interface FFs    
        signal sc, scff : std_ulogic_vector(2 downto 0);
        signal sa, saff : unsigned(WORDWIDTH - 1 downto 0); 
        signal si, siff : std_ulogic_vector(WORDWIDTH - 1 downto 0);
        signal so, soff : std_ulogic_vector(WORDWIDTH - 1 downto 0);
        
        signal isc : std_ulogic_vector(2 downto 0);
        signal isa : unsigned(WORDWIDTH - 1 downto 0); 
        signal isi : std_ulogic_vector(WORDWIDTH - 1 downto 0);
        signal iso : std_ulogic_vector(WORDWIDTH - 1 downto 0);

    -- Internal state controls
        signal rotint : std_ulogic;
begin 
    -- Signal primitives
        fdelay : entity work.n_delay
            generic map(
                DELAY => 3
            )
            port map(
                clk => clk,
                rst => rst,
                i   => phasef,
                o   => phasestillf
        ); phasef <= '1' when phase.adv = '1' and phase.advp = f else '0';
    
    -- Secondary Interface
        ff: process(rst, clk)
        begin
            if rst = '1' then
                ss <= res;

                scff <= (others => '0');
                saff <= (others => '0');
                siff <= (others => '0');   
                soff <= (others => '0'); 
                
            elsif rising_edge(clk) then
                ss <= ssn;

                scff <= sc;
                saff <= sa;
                siff <= si;
                soff <= so;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case ss is
                when res => ssn <= idl;
                when idl => ssn <= pc when (xor mmsc(1 downto 0)) = '1' else idl;
                when pc  => ssn <= ww;-- when pcv = '1' else res;
                when ww  => ssn <= fd when phase.o = d or phasestillf = '1' else ww;
                when fd  => ssn <= rd when scff(1 downto 0) = "10"
                              else wr when scff(1 downto 0) = "01"
                              else res;
                when rd  => ssn <= ld;
                when wr  => ssn <= ld;
                when ld  => ssn <= res;
                when others => ssn <= ss;
            end case;
        end process fsm;
        
        main: process(all)
        begin
            sc <= scff;
            sa <= saff;
            si <= siff;
            so <= soff;

            isc <= (others => '0');
            isa <= (others => '0');
            isi <= (others => '0');

            mmsu <= '0';
            mmso <= (others => '0');

            case ss is
                when res =>
                    sc <= (others => '0');
                    sa <= (others => '0');
                    si <= (others => '0');
                    so <= (others => '0');

                when idl =>
                    sc <= mmsc;
                    sa <= mmsa;
                    si <= mmsi;
                when pc  =>
                when ww  =>
                when fd  =>
                    isc <= sc;
                    isa <= sa;
                    isi <= si;
                when wr  =>
                    isc <= sc;
                    isa <= sa;
                    isi <= si;
                when rd  =>
                    so <= iso;
                when ld  =>
                    mmsu <= '1';
                    mmso <= soff when scff(1 downto 0) = "10";
                when others =>
            end case;
        end process main;
    -- SRAM Mergers
        mergem0 : entity work.SramMergeIf
            port map(
                clk => clk,
                rst => rst,
                t_w => m0w,
                t_a => m0a,
                t_i => m0i,
                t_o => m0o,
                s0w => ms0w0,
                s0a => ms0a0,
                s0i => ms0i0,
                s0o => ms0o0,
                s1w => ms1w0,
                s1a => ms1a0,
                s1i => ms1i0,
                s1o => ms1o0
        );
        mergem1 : entity work.SramMergeIf
            port map(
                clk => clk,
                rst => rst,
                t_w => m1w,
                t_a => m1a,
                t_i => m1i,
                t_o => m1o,
                s0w => ms0w1,
                s0a => ms0a1,
                s0i => ms0i1,
                s0o => ms0o1,
                s1w => ms1w1,
                s1a => ms1a1,
                s1i => ms1i1,
                s1o => ms1o1
        );
        merges0 : entity work.SramMergeIf
            port map(
                clk => clk,
                rst => rst,
                t_w => s0w,
                t_a => s0a,
                t_i => s0i,
                t_o => s0o,
                s0w => ss0w0,
                s0a => ss0a0,
                s0i => ss0i0,
                s0o => ss0o0,
                s1w => ss1w0,
                s1a => ss1a0,
                s1i => ss1i0,
                s1o => ss1o0
        );
        merges1 : entity work.SramMergeIf
            port map(
                clk => clk,
                rst => rst,
                t_w => s1w,
                t_a => s1a,
                t_i => s1i,
                t_o => s1o,
                s0w => ss0w1,
                s0a => ss0a1,
                s0i => ss0i1,
                s0o => ss0o1,
                s1w => ss1w1,
                s1a => ss1a1,
                s1i => ss1i1,
                s1o => ss1o1
        );
    -- SRAM Crossover Mux
        muxifa : entity work.SramCrossoverIf
            port map(
                sel => rotint,
                taw => maw,
                taa => maa,
                tai => mai,
                tao => mao,

                tbw => saw,
                tba => saa,
                tbi => sai,
                tbo => sao,

                saw => m0w,
                saa => m0a,
                sai => m0i,
                sao => m0o,

                sbw => s0w,
                sba => s0a,
                sbi => s0i,
                sbo => s0o
        );
        muxifb : entity work.SramCrossoverIf
            port map(
                sel => rotint,
                taw => mbw,
                taa => mba,
                tai => mbi,
                tao => mbo,

                tbw => sbw,
                tba => sba,
                tbi => sbi,
                tbo => sbo,

                saw => m1w,
                saa => m1a,
                sai => m1i,
                sao => m1o,

                sbw => s1w,
                sba => s1a,
                sbi => s1i,
                sbo => s1o
        );

        muxguard : entity work.PhasedUpdateGuardIf
            port map(
                clk         => clk,
                rst         => rst,
                phase_allow => phasef,
                trq         => rotate,
                o           => rotint
        );

    -- SRAM Phase Arbiter
        arb : process(all)
            variable mmaslice : std_ulogic;
        begin
            -- Defaults
                mmaslice := and addr(WORDWIDTH-1 downto MMIOD);

                maw <= '0';
                maa <= (others => '0');
                mai <= (others => '0');

                mbw <= '0';
                mba <= (others => '0');
                mbi <= (others => '0');

                mmmc <= "00";
                mmma <= (others => '0');
                mmmi <= (others => '0');

                saw <= '0';
                saa <= (others => '0');
                sai <= (others => '0');

                dout_a <= (others => '0');
                dout_b <= (others => '0');
                dout <= (others => '0');
                iso <= (others => '0');


            case phase.o is
                when a =>
                    maw <= '0';
                    maa <= addr_a;
                    mai <= (others => '0');

                    mbw <= '0';
                    mba <= addr_b;
                    mbi <= (others => '0');

                    dout_a <= mao;
                    dout_b <= mbo;
                when e =>
                    if mmaslice = '1' then
                        mmmc <= rw;
                        mmma <= addr(MMIOD-1 downto 0);
                        mmmi <= din;
                        dout <= mmmo;
                    else
                        maw <= '1' when rw = "01" else '0';
                        maa <= addr;
                        mai <= din;
                        dout <= mao;
                    end if;
                when others => -- d / f
                    if isc(2) = '1' then
                        maw <= '1' when isc(1 downto 0) = "01" else '0';
                        maa <= isa;
                        mai <= isi;
                        iso <= mao;
                    else
                        saw <= '1' when isc(1 downto 0) = "01" else '0';
                        saa <= isa;
                        sai <= isi;
                        iso <= sao;
                    end if;
            end case;
        end process arb;
end architecture;
-- END modules/bank/RegisterBank.vhdl

-- BEGIN modules/mmio/MMIOBankIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Memory Mapped IO Bank Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity MMIOBankIf is
    generic(
        DIRCFG : std_ulogic_vector(0 to 2**MMIOD-1)
                  := x"07FF_EEFE_FE07_E0CF"
                  --:= "0000 0111 1111 1111 
                  --    1110 1110 1111 1110 
                  --    1111 1110 0000 0111 
                  --    1110 0000 1100 1111";
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- Master Interface
        rw   : in  std_ulogic_vector(1 downto 0);
        addr : in  unsigned(MMIOD-1 downto 0);
        mmmi : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        mmmo : out std_ulogic_vector(WORDWIDTH-1 downto 0);

        -- Register interface
        mm_i : in reg_array_t(0 to 2**MMIOD-1);
        mmui : in std_ulogic_vector(2**MMIOD-1 downto 0);

        mm_o : out reg_array_t(0 to 2**MMIOD-1);
        mmuo : out std_ulogic_vector(2**MMIOD-1 downto 0)
    );
end entity MMIOBankIf;

architecture rtl of MMIOBankIf is
    signal mm   : reg_array_t(0 to 2**MMIOD-1);
begin
    seq_mr : process (clk, rst)
    begin
        if rst = '1' then
            mmmo <= (others => '0');
        elsif rising_edge(clk) then
            mmmo <= (others => '0');

            if rw = "10" then
                mmmo <= mm(to_integer(addr));
            end if;
        end if;
    end process seq_mr;
    
    seq_mm : for i in 0 to 2**MMIOD-1 generate
        s : if DIRCFG(i) = '1' generate
            so : process(rst, clk)
            begin
                if rst = '1' then
                    mm_o(i) <= (others => '0');
                    mm(i) <= (others => '0');
                    mmuo(i) <= '0';
                elsif rising_edge(clk) then
                    if rw = "01" and to_integer(addr) = i then
                        mm(i)  <= mmmi;
                        mm_o(i) <= mmmi;
                        mmuo(i) <= '1';
                    else
                        mmuo(i) <= '0';
                    end if;
                end if;
            end process so;
        else generate
            si : process(rst, clk)
            begin
                if rst = '1' then
                    mm(i) <= (others => '0');
                    mm_o(i) <= (others => '0');
                    mmuo(i) <= '0';
                elsif rising_edge(clk) then
                    mm_o(i) <= (others => '0');
                    mmuo(i) <= '0';

                    if mmui(i) = '1' then
                        mm(i) <= mm_i(i);
                    end if;
                end if;
            end process si;
        end generate s;
    end generate seq_mm;
end architecture rtl;
-- END modules/mmio/MMIOBankIf.vhdl

-- BEGIN modules/mmio/gpsmi/GPSMIIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	GPSMI Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity GPSMIIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        gpsmi_mm_i : in  reg_array_t(0 to GPSMI_W-1);
        gpsmi_mm_u : in std_ulogic_vector(GPSMI_W-1 downto 0);
        gpsmi_mm_o : out reg_array_t(0 to GPSMI_W-1);
        gpsmi_mm_n : out std_ulogic_vector(GPSMI_W-1 downto 0);

        gpsmi_i : in  std_ulogic_vector(GPSMI_W-1 downto 0);
        gpsmi_o : out std_ulogic_vector(GPSMI_W-1 downto 0)
        
    );
end entity GPSMIIf;

architecture rtl of GPSMIIf is
    
begin
    in_gpsmi : for i in 0 to GPSMI_W-1 generate
        gpsmi : entity work.GPSMIConverter
            generic map(
                DIR => 0
            )
            port map(
                clk        => clk,
                rst        => rst,
                gpsmi_o_en => '0',
                gpsmi_mm_i => (others => '0'),
                gpsmi_o    => open,
                gpsmi_mm_o => gpsmi_mm_o(i),
                gpsmi_u    => gpsmi_mm_n(i),
                gpsmi_i    => gpsmi_i(i)
        );
    end generate;

    out_gpsmi : for i in 0 to GPSMI_W-1 generate
        gpsmi : entity work.GPSMIConverter
            generic map(
                DIR => 1
            )
            port map(
                clk        => clk,
                rst        => rst,
                gpsmi_o_en => gpsmi_mm_u(i),
                gpsmi_mm_i => gpsmi_mm_i(i),
                gpsmi_o    => gpsmi_o(i),
                gpsmi_mm_o => open,
                gpsmi_u    => open,
                gpsmi_i    => '0'
        );
    end generate;
    
    
end architecture rtl;
-- END modules/mmio/gpsmi/GPSMIIf.vhdl

-- BEGIN modules/mmio/gpsmi/GPSMIConverter.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	General Purpose Serial MMIO Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity GPSMIConverter is
    generic(
        DIR : natural := 0 -- 1=output;0=input
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        gpsmi_o_en : in  std_ulogic;
        gpsmi_mm_i : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        gpsmi_o    : out std_ulogic;

        gpsmi_mm_o : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        gpsmi_u : out std_ulogic;
        gpsmi_i : in  std_ulogic
    );
end entity GPSMIConverter;

architecture rtl of GPSMIConverter is
    signal gpsmiio : std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal shift : std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal cnt : unsigned(3 downto 0);

    signal tb, fn, gpsmiii : std_ulogic;
begin
    proc_out : if DIR = 1 generate
        enff : entity work.sr_ff
            port map(
                clk => clk,
                s   => gpsmi_o_en,
                r   => fn,
                o   => tb
        );    

    dshift : entity work.n_shift
        generic map(
            DELAY => 1,
            WIDTH => WORDWIDTH
        )
        port map(
            clk => clk,
            rst => rst,
            i   => gpsmi_mm_i,
            o   => gpsmiio
    );


        p : process(rst, clk)
        begin
            if rst = '1' then
                shift <= (others => '0');
                cnt <= (others => '0');
                gpsmi_o <= '0';
                fn <= '0';
            elsif rising_edge(clk) then
                if tb = '1' then
                    if cnt = 0 then
                        shift <= gpsmiio;
                        cnt <= cnt + 1;
                        gpsmi_o <= '1';
                    elsif cnt < 8 then
                        shift <= '0' & shift(WORDWIDTH-1 downto 1);
                        cnt <= cnt + 1;
                        gpsmi_o <= shift(0);

                        fn <= '1' when cnt = 7 else '0';
                    else
                        gpsmi_o <= '0';
                    end if;
                else
                    shift <= (others => '0');
                    cnt <= (others => '0');
                    gpsmi_o <= '0';
                    fn <= '0';
                end if;
            end if;
        end process p;
    end generate proc_out;      

    proc_in : if DIR = 0 generate
        enff : entity work.sr_ff
            port map(
                clk => clk,
                s   => gpsmi_i,
                r   => fn,
                o   => tb
        );

        inshift : entity work.n_shift1b
            generic map(
                DELAY => 1
            )
            port map(
                clk => clk,
                rst => rst,
                i   => gpsmi_i,
                o   => gpsmiii
        );


        p : process(rst, clk)
        begin
            if rst = '1' then
                fn <= '0';
                cnt <= (others => '0');
                shift <= (others => '0');
                gpsmi_mm_o <= (others => '0');
                gpsmi_u <= '0';
            elsif rising_edge(clk) then
                if tb = '1' then
                    cnt <= cnt + 1;
                    shift <= gpsmiii & shift(WORDWIDTH-1 downto 1);

                    fn <= '1' when cnt = 8 else '0';  
                    if cnt = 9 then
                        gpsmi_mm_o <= shift;
                        gpsmi_u <= '1';
                    end if;
                else
                    fn <= '0';
                    cnt <= (others => '0');
                    shift <= (others => '0');
                    gpsmi_mm_o <= (others => '0');
                    gpsmi_u <= '0';
                end if;
            end if;
        end process p;
    end generate proc_in;
end architecture rtl;
-- END modules/mmio/gpsmi/GPSMIConverter.vhdl

-- BEGIN modules/mmio/t3/T3HandshakeIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Handshake Interface for TTT
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity T3HandshakeIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- Master interface
        ma : in std_ulogic_vector(WORDWIDTH-1 downto 0);
        mb : in std_ulogic_vector(WORDWIDTH-1 downto 0);
        mp : in  std_ulogic;

        mq : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        mu : out std_ulogic;
        
        -- Slave interface
        sx : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        sa : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        sb : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        sq : in  std_ulogic_vector(WORDWIDTH-1 downto 0);

        mh : out std_ulogic;
        sh : in  std_ulogic
        
    );
end entity T3HandshakeIf;
architecture rtl of T3HandshakeIf is
    -- FSM Signals
        type ms_t is (mr, idl, was);
        signal m_s, msn : ms_t;
        type ss_t is (sr, idl, ld, ack, int);
        signal ss, ssn : ss_t;
    
    -- FF Signals
        signal ia, iaff : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal ib, ibff : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal iq, iqff : std_ulogic_vector(WORDWIDTH-1 downto 0);

    -- Share signals
        signal mhs, mhm : std_ulogic;
begin
    -- Master-out FSM
        mff: process(rst, clk)
        begin
            if rst = '1' then
                m_s <= mr;

                iaff <= (others => '0');
                ibff <= (others => '0');
            elsif rising_edge(clk) then
                m_s <= msn;

                iaff <= ia;
                ibff <= ib;
            end if;
        end process mff;
        
        mfsm: process(all)
        begin
            case m_s is
                when mr => msn <= idl;
                when idl => msn <= was when mp = '1' else idl;
                when was => msn <= mr when sh = '1' else was;
                when others => msn <= m_s;
            end case;
        end process mfsm;
        
        mainm: process(all)
        begin
            ia <= iaff;
            ib <= ibff;

            mhm <= '0';
            sx <= (others => '0');
            sa <= (others => '0');
            sb <= (others => '0');

            case m_s is
                when mr =>
                    ia <= (others => '0');
                    ib <= (others => '0');
                when idl =>
                    ia <= ma;
                    ib <= mb;
                when was =>
                    mhm <= '1';
                    sa <= iaff;
                    sb <= ibff;
                when others =>
            end case;
        end process mainm;

    -- Slave-out FSM
        sff: process(rst, clk)
        begin
            if rst = '1' then
                ss <= sr;

                iqff <= (others => '0');
            elsif rising_edge(clk) then
                ss <= ssn;

                iqff <= iq;
            end if;
        end process sff;
        
        sfsm: process(all)
        begin
            case ss is
                when sr => ssn <= idl;
                when idl => ssn <= ld when sh = '1' else idl;
                when ld  => ssn <= ack;
                when ack => ssn <= int when sh = '0' else ack;
                when int => ssn <= sr;
                when others => ssn <= ss;
            end case;
        end process sfsm;
        
        mains: process(all)
        begin
            iq <= iqff;

            mhs <= '0';
            mu  <= '0';
            mq  <= (others => '0');

            case ss is
                when sr =>
                    iq <= (others => '0');
                when idl =>
                when ld =>
                    iq <= sq;
                when ack =>
                    mhs <= '1';
                when int =>
                    mu <= '1';
                    mq <= iqff;
                when others =>
            end case;
        end process mains;
    
    -- Combinatorial logic
        mh <= mhm or mhs;
end architecture rtl;
-- END modules/mmio/t3/T3HandshakeIf.vhdl

-- BEGIN modules/mmio/ext/BitwiseOperationsEngine.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Bitwise Operations MMIO-bound engine
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity BitwiseOperationsEngine is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        mmmu : in  std_ulogic;
        mmsu : out std_ulogic;

        mmmx : in std_ulogic_vector(WORDWIDTH-1 downto 0); 
        mmma : in std_ulogic_vector(WORDWIDTH-1 downto 0); 
        mmmb : in std_ulogic_vector(WORDWIDTH-1 downto 0); 

        mmmq : out std_ulogic_vector(WORDWIDTH-1 downto 0) 
        
    );
end entity BitwiseOperationsEngine;

architecture rtl of BitwiseOperationsEngine is
    -- FSM Signals
        type s_t is (res, idl, op, wb);
        signal s, sn : s_t;
    
    -- FF signals
        signal q, qff : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal x, xff : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal a, aff : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal b, bff : std_ulogic_vector(WORDWIDTH-1 downto 0);
begin
    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;

                xff <= (others => '0');
                aff <= (others => '0');
                bff <= (others => '0');
                qff <= (others => '0');
            elsif rising_edge(clk) then
                s <= sn;

                xff <= x;
                aff <= a;
                bff <= b;
                qff <= q;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= idl;
                when idl => sn <= op when mmmu = '1' else idl;
                when op  => sn <= wb;
                when wb  => sn <= res;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
        begin

            x <= xff;
            a <= aff;
            b <= bff;
            q <= qff;

            mmsu <= '0';
            mmmq <= (others => '0');

            case s is
                when res =>
                    x <= (others => '0');
                    a <= (others => '0');
                    b <= (others => '0');
                    q <= (others => '0');
                when idl =>
                    x <= mmmx;
                    a <= mmma;
                    b <= mmmb;                
                when op  =>
                    case xff is

                        -- Boolean operations
                        when x"00" => q <= aff and bff;
                        when x"01" => q <= aff or bff;
                        when x"02" => q <= aff xor bff;
                        when x"03" => q <= not aff;
                        when x"04" => q <= not (aff and bff);
                        when x"05" => q <= not (aff or bff);
                        when x"06" => q <= not (aff xor bff);
                        when x"07" => q <= not bff;
                        when x"08" => q <= aff and not bff;

                        -- Shifts and rotations
                        when x"09" =>
                            q <= std_ulogic_vector(
                                shift_left(unsigned(aff), to_integer(unsigned(bff(2 downto 0)))));

                        when x"0A" =>
                            q <= std_ulogic_vector(
                                shift_right(unsigned(aff), to_integer(unsigned(bff(2 downto 0)))));

                        when x"0B" =>
                            q <= std_ulogic_vector(
                                rotate_left(unsigned(aff), to_integer(unsigned(bff(2 downto 0)))));

                        when x"0C" =>
                            q <= std_ulogic_vector(
                                rotate_right(unsigned(aff), to_integer(unsigned(bff(2 downto 0)))));

                        when x"0D" =>
                            q <= std_ulogic_vector(
                                shift_right(signed(aff), to_integer(unsigned(bff(2 downto 0)))));

                        -- Reduction operations
                        when x"0E" => q <= "0000000" & (or aff);
                        when x"0F" => q <= "0000000" & (and aff);
                        when x"10" => q <= "0000000" & (xor aff);
                        when x"11" => q <= "0000000" & (not (or aff));
                        when x"12" => q <= "0000000" & (not (and aff));
                        when x"13" => q <= "0000000" & (not (xor aff));

                        -- Count leading zeros
                        when x"14" =>
                            if aff(7) = '1' then q <= x"00";
                            elsif aff(6) = '1' then q <= x"01";
                            elsif aff(5) = '1' then q <= x"02";
                            elsif aff(4) = '1' then q <= x"03";
                            elsif aff(3) = '1' then q <= x"04";
                            elsif aff(2) = '1' then q <= x"05";
                            elsif aff(1) = '1' then q <= x"06";
                            elsif aff(0) = '1' then q <= x"07";
                            else q <= x"08";
                            end if;

                        -- Count trailing zeros
                        when x"15" =>
                            if aff(0) = '1' then q <= x"00";
                            elsif aff(1) = '1' then q <= x"01";
                            elsif aff(2) = '1' then q <= x"02";
                            elsif aff(3) = '1' then q <= x"03";
                            elsif aff(4) = '1' then q <= x"04";
                            elsif aff(5) = '1' then q <= x"05";
                            elsif aff(6) = '1' then q <= x"06";
                            elsif aff(7) = '1' then q <= x"07";
                            else q <= x"08";
                            end if;

                        -- Population count
                        when x"16" =>
                            q <= std_ulogic_vector(
                                resize(unsigned'("0000000" & aff(0)), 8) +
                                resize(unsigned'("0000000" & aff(1)), 8) +
                                resize(unsigned'("0000000" & aff(2)), 8) +
                                resize(unsigned'("0000000" & aff(3)), 8) +
                                resize(unsigned'("0000000" & aff(4)), 8) +
                                resize(unsigned'("0000000" & aff(5)), 8) +
                                resize(unsigned'("0000000" & aff(6)), 8) +
                                resize(unsigned'("0000000" & aff(7)), 8));

                        -- Bit reversal
                        when x"17" =>
                            q <= aff(0) & aff(1) & aff(2) & aff(3) &
                                aff(4) & aff(5) & aff(6) & aff(7);

                        -- Nibble swap
                        when x"18" =>
                            q <= aff(3 downto 0) & aff(7 downto 4);

                        -- Sign extension
                        when x"19" =>
                            q <= (others => aff(7));

                        -- Count leading sign bits, excluding sign bit
                        when x"1A" =>
                            if aff(6) /= aff(7) then q <= x"00";
                            elsif aff(5) /= aff(7) then q <= x"01";
                            elsif aff(4) /= aff(7) then q <= x"02";
                            elsif aff(3) /= aff(7) then q <= x"03";
                            elsif aff(2) /= aff(7) then q <= x"04";
                            elsif aff(1) /= aff(7) then q <= x"05";
                            elsif aff(0) /= aff(7) then q <= x"06";
                            else q <= x"07";
                            end if;

                        -- Unsigned comparisons
                        when x"1B" =>
                            if unsigned(aff) < unsigned(bff) then q <= x"01"; end if;

                        when x"1C" =>
                            if unsigned(aff) > unsigned(bff) then q <= x"01"; end if;

                        when x"1D" =>
                            if unsigned(aff) <= unsigned(bff) then q <= x"01"; end if;

                        when x"1E" =>
                            if unsigned(aff) >= unsigned(bff) then q <= x"01"; end if;

                        -- Signed comparisons (two's complement)
                        when x"1F" =>
                            if signed(aff) < signed(bff) then q <= x"01"; end if;

                        when x"20" =>
                            if signed(aff) > signed(bff) then q <= x"01"; end if;

                        when x"21" =>
                            if signed(aff) <= signed(bff) then q <= x"01"; end if;

                        when x"22" =>
                            if signed(aff) >= signed(bff) then q <= x"01"; end if;

                        when others =>
                    end case;
                when wb  =>
                        mmsu <= '1';
                        mmmq <= qff;
                when others =>
            end case;
        end process main;
    
end architecture rtl;
-- END modules/mmio/ext/BitwiseOperationsEngine.vhdl

-- BEGIN modules/mmio/ext/HardwareDivisionIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-SiliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Hardware Division MMIO-bound engine
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity HardwareDivisionIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        mmmu : in  std_ulogic;
        mmma : in std_ulogic_vector(WORDWIDTH-1 downto 0); 
        mmmb : in std_ulogic_vector(WORDWIDTH-1 downto 0); 

        mmmr : out std_ulogic_vector(WORDWIDTH-1 downto 0); 
        mmmo : out std_ulogic_vector(WORDWIDTH-1 downto 0); 
        msur : out std_ulogic;
        msuo : out std_ulogic
    );
end entity HardwareDivisionIf;

architecture rtl of HardwareDivisionIf is
    -- FSM Signals
        type s_t is (res, idl, cal, wb);
        signal s, sn : s_t; 

    -- FF Signals
        signal c, cff : unsigned(3 downto 0);

        signal acc, accff : std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal a, aff : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal b, bff : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal o, off : std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal r, rff : std_ulogic_vector(WORDWIDTH-1 downto 0);
begin
    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;

                rff <= (others => '0');
                aff <= (others => '0');
                bff <= (others => '0');
                off <= (others => '0');
            elsif rising_edge(clk) then
                s <= sn;

                rff <= r;
                aff <= a;
                bff <= b;
                off <= o;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= idl;
                when idl => sn <= cal when mmmu = '1' else idl;
                when cal => sn <= wb when cff = 7 else cal;
                when wb  => sn <= res;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
        begin
            case s is
                when res =>
                when idl =>
                when cal =>
                when wb  =>
                when others =>
            end case;
        end process main;
end architecture rtl;
-- END modules/mmio/ext/HardwareDivisionIf.vhdl

-- BEGIN modules/uartif/MMuartIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Memory Mapped UART Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity MMuartIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        -- UART Application interface
        rx_av  : in  std_ulogic;
        rx_o   : in  std_ulogic_vector(UWW - 1 downto 0);
        rx_ack : out std_ulogic;

        ux_ticks : out std_ulogic_vector(DIVW-1 downto 0);

        tx_en  : out std_ulogic;
        tx_i   : out std_ulogic_vector(UWW-1 downto 0);
        tx_rdy : in  std_ulogic;
        tx_fin : in  std_ulogic;

        -- MMIO Interface
        mmstp : out std_ulogic;
        mustp : out std_ulogic;

        mmmu : in std_ulogic;
        mmmo : in std_ulogic_vector(WORDWIDTH-1 downto 0);

        mmsu : out std_ulogic_vector(1 downto 0); --[rxav][txfn]
        mmmi : out std_ulogic_vector(WORDWIDTH-1 downto 0);

        mmmc : in reg_array_t(0 to 2);
        mmuc : in std_ulogic
        
    );
end entity MMuartIf;

architecture rtl of MMuartIf is
    signal tx_rdy_u : std_ulogic;
begin
    rdyedge : entity work.edger
        generic map(
            polarity => "dual"
        )
        port map(
            clk => clk,
            rst => rst,
            i   => tx_rdy,
            o   => tx_rdy_u
    );


    cfgff : process(rst, clk)
    begin
        if rst = '1' then
            ux_ticks <= std_ulogic_vector(to_unsigned(217, DIVW));
        elsif rising_edge(clk) then
            if mmuc = '1' then
                ux_ticks <= mmmc(0) & mmmc(1) & mmmc(2);
            end if;
        end if;
    end process cfgff;


    rx_ack <= rx_av;
    mmsu(1) <= rx_av;
    mmmi <= rx_o;

    mmstp <= tx_rdy;
    mustp <= tx_rdy_u;

    tx_en <= mmmu;
    tx_i <= mmmo;

    mmsu(0) <= tx_fin;
end architecture rtl;
-- END modules/uartif/MMuartIf.vhdl

-- BEGIN modules/uartif/UARTIfMuxIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	UART Mux Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity UARTIfMuxIf is
    port (
        sel : in std_ulogic;

        -- UART Interface
        rx_av  : in  std_ulogic;
        rx_o   : in  std_ulogic_vector(UWW - 1 downto 0);
        rx_ack : out std_ulogic;
        tx_en  : out std_ulogic;
        tx_i   : out std_ulogic_vector(UWW-1 downto 0);
        tx_fin : in std_ulogic;
        tx_rdy : in  std_ulogic;

        -- UART output 0 interface
        rx_0_av  : out std_ulogic;
        rx_0_o   : out std_ulogic_vector(UWW - 1 downto 0);
        rx_0_ack : in  std_ulogic;
        tx_0_en  : in std_ulogic;
        tx_0_i   : in std_ulogic_vector(UWW-1 downto 0);
        tx_0_fin : out std_ulogic;
        tx_0_rdy : out std_ulogic;

        -- UART output 1 interface
        rx_1_av  : out std_ulogic;
        rx_1_o   : out std_ulogic_vector(UWW - 1 downto 0);
        rx_1_ack : in  std_ulogic;
        tx_1_en  : in std_ulogic;
        tx_1_i   : in std_ulogic_vector(UWW-1 downto 0);
        tx_1_fin : out std_ulogic;
        tx_1_rdy : out std_ulogic
        
    );
end entity UARTIfMuxIf;

architecture rtl of UARTIfMuxIf is
begin
    mux : process(all)
    begin
        if sel = '1' then
            rx_1_av  <= rx_av;
            rx_1_o   <= rx_o;
            tx_1_fin <= tx_fin;
            tx_1_rdy <= tx_rdy;
            rx_0_av  <= '0';
            rx_0_o   <= (others => '0');
            tx_0_fin <= '0';
            tx_0_rdy <= '0';

            rx_ack <= rx_1_ack;
            tx_en  <= tx_1_en;
            tx_i   <= tx_1_i;
        else
            rx_1_av  <= '0';
            rx_1_o   <= (others => '0');
            tx_1_fin <= '0';
            tx_1_rdy <= '0';
            rx_0_av  <= rx_av;
            rx_0_o   <= rx_o;
            tx_0_fin <= tx_fin;
            tx_0_rdy <= tx_rdy;

            rx_ack <= rx_0_ack;
            tx_en  <= tx_0_en;
            tx_i   <= tx_0_i;
        end if;
    end process mux;
end architecture rtl;
-- END modules/uartif/UARTIfMuxIf.vhdl

-- BEGIN modules/uartif/RegisterUARTIf.vhdl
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

entity RegisterUARTIf is
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;
        
        -- UART RX Application Interface
        rx_av  : in  std_ulogic;
        rx_o   : in  std_ulogic_vector(UWW - 1 downto 0);
        rx_ack : out std_ulogic;

        -- UART TX Application Interface
        tx_en  : out std_ulogic;
        tx_i   : out std_ulogic_vector(UWW-1 downto 0);
        tx_rdy : in  std_ulogic;

        -- Register bank interface
        re_cmd  : out std_ulogic_vector(1 downto 0);
        re_addr : out unsigned(WORDWIDTH-1 downto 0);
        re_i : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        re_o : in  std_ulogic_vector(WORDWIDTH-1 downto 0)
        
    );
end entity RegisterUARTIf;

architecture rtl of RegisterUARTIf is
    -- FSM Signals
        type s_t is (res, idl, pc, wa, la, wd, ld, fd, rd, wt, tx);
        signal s, sn : s_t;
    
    -- State signals
        signal cmdv : std_ulogic;
        signal cmd, cmdff : std_ulogic;
        signal p, pff : std_ulogic;

    -- Buffers
        signal rxn, rxff : uart_t(0 to 2);
        signal txn, txff : std_ulogic_vector(UWW-1 downto 0);
begin
    -- FSM Processes
        ff: process(rst, clk)
        begin
            if rst = '1' then
                s <= res;

                pff   <= '0';
                cmdff <= '0';
                rxff  <= (others => (others => '0'));
                txff  <= (others => '0');
            elsif rising_edge(clk) then
                s <= sn;

                pff   <= p;
                cmdff <= cmd;
                rxff  <= rxn;
                txff  <= txn;
            end if;
        end process ff;
        
        fsm: process(all)
        begin
            case s is
                when res => sn <= idl;
                when idl => sn <= pc when rx_av = '1' else idl;
                when pc  => sn <= wa when cmdv = '1' else res;
                when wa  => sn <= la when rx_av = '1' else wa;
                when la  => sn <= wd when cmdff = '1' else fd;
                when wd  => sn <= ld when rx_av = '1' else wd;
                when ld  => sn <= fd;
                when fd  => sn <= rd when pff = '1' else fd;
                when rd  => sn <= wt;
                when wt  => sn <= tx when tx_rdy = '1' else wt;
                when tx  => sn <= res;
                when others => sn <= s;
            end case;
        end process fsm;
        
        main: process(all)
        begin
            rx_ack <= '0';

            rxn <= rxff;
            txn <= txff;
            cmd <= cmdff;
            p <= pff;

            re_cmd  <= "00";
            re_addr <= (others => '0');
            re_i    <= (others => '0');

            tx_en <= '0';
            tx_i  <= (others => '0');

            cmdv <= '0';

            case s is
                when res =>
                    rxn <= (others => (others => '0'));
                    txn <= (others => '0');
                    cmd <= '0';
                    p <= '0';
                when idl =>
                when pc  =>
                    rx_ack <= '1';
                    rxn(0) <= rx_o;

                    cmdv <= '1' when rx_o(UWW-1 downto 1) = "0101101";
                    cmd <= rx_o(0) when cmdv = '1';
                when wa  =>
                when la  =>
                    rx_ack <= '1';

                    rxn(1) <= rx_o;
                when wd  =>
                when ld  =>
                    rx_ack <= '1';

                    rxn(2) <= rx_o;
                when fd  =>
                    p <= '1';
                    case rxff(0) is
                        when x"5A" =>
                            re_cmd  <= "10" when pff = '1';
                            re_addr <= unsigned(rxff(1)) when pff = '1';
                        when x"5B" =>
                            re_cmd  <= "01";
                            re_addr <= unsigned(rxff(1));
                            re_i    <= rxff(2);
                        when others =>
                    end case;
                when rd  =>
                    p <= '0';
                    case rxff(0) is
                        when x"5A" =>
                            txn <= re_o;
                        when x"5B" =>
                            txn <= x"FF";
                        when others =>
                    end case;
                when wt  =>
                when tx  =>
                    tx_en <= '1';
                    tx_i  <= txff;
                when others =>
            end case;
        end process main;
end architecture rtl;
-- END modules/uartif/RegisterUARTIf.vhdl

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

-- BEGIN modules/uartif/TransientStateIf.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	Transient State machine Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity TransientStateIf is
    generic(
        STATES: natural := 4;
        FFPR: string := "reset";
        FFPO: string := "rising"
    );
    port (
        clk : in std_ulogic;
        rst : in std_ulogic;

        ss : in std_ulogic_vector(STATES - 1 downto 0);
        sr : in std_ulogic_vector(STATES - 1 downto 0);

        so : out std_ulogic_vector(STATES - 1 downto 0)
    );
end entity TransientStateIf;

architecture rtl of TransientStateIf is
    signal srint : std_ulogic_vector(STATES - 1 downto 0);
begin
    sm: for i in 0 to STATES-1 generate
        srff : entity work.sr_ff
            generic map(
                PRIORITY => FFPR,
                POLARITY => FFPO
            )
            port map(
                clk => clk,
                s   => ss(i),
                r   => srint(i),
                o   => so(i)
        );
    end generate;

    smrst: for i in 0 to STATES-1 generate
        srint(i) <= sr(i) or rst;
    end generate;
            
end architecture rtl;
-- END modules/uartif/TransientStateIf.vhdl

-- BEGIN toplevel/SramBank.vhdl
----------------------------------------------------------------------------
-- Project		:	OPI-siliconPUdx
-- Authors		:	opilitethesmartdev
-- Description	:	SRAM Mux Interface
----------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity SramBank is
    port (
        clk : in std_ulogic;

        saw0 : in  std_ulogic;
        saa0 : in  unsigned(6 downto 0);
        sai0 : in  std_ulogic_vector(7 downto 0);
        sao0 : out std_ulogic_vector(7 downto 0);

        saw1 : in  std_ulogic;
        saa1 : in  unsigned(6 downto 0);
        sai1 : in  std_ulogic_vector(7 downto 0);
        sao1 : out std_ulogic_vector(7 downto 0);

        sbw0 : in  std_ulogic;
        sba0 : in  unsigned(6 downto 0);
        sbi0 : in  std_ulogic_vector(7 downto 0);
        sbo0 : out std_ulogic_vector(7 downto 0);

        sbw1 : in  std_ulogic;
        sba1 : in  unsigned(6 downto 0);
        sbi1 : in  std_ulogic_vector(7 downto 0);
        sbo1 : out std_ulogic_vector(7 downto 0);

        scw0 : in  std_ulogic;
        sca0 : in  unsigned(6 downto 0);
        sci0 : in  std_ulogic_vector(7 downto 0);
        sco0 : out std_ulogic_vector(7 downto 0);

        scw1 : in  std_ulogic;
        sca1 : in  unsigned(6 downto 0);
        sci1 : in  std_ulogic_vector(7 downto 0);
        sco1 : out std_ulogic_vector(7 downto 0);

        sdw0 : in  std_ulogic;
        sda0 : in  unsigned(6 downto 0);
        sdi0 : in  std_ulogic_vector(7 downto 0);
        sdo0 : out std_ulogic_vector(7 downto 0);

        sdw1 : in  std_ulogic;
        sda1 : in  unsigned(6 downto 0);
        sdi1 : in  std_ulogic_vector(7 downto 0);
        sdo1 : out std_ulogic_vector(7 downto 0)
    );
end entity SramBank;

architecture Rtl of SramBank is
begin
    esram_a : entity work.esram
        generic map(
            IS_DP => true
        )
        port map(
            clk   => clk,
            wren0 => saw0,
            addr0 => saa0,
            di0   => sai0,
            do0   => sao0,

            wren1 => saw1,
            addr1 => saa1,
            di1   => sai1,
            do1   => sao1
        );
    esram_b : entity work.esram
        generic map(
            IS_DP => true
        )
        port map(
            clk   => clk,
            wren0 => sbw0,
            addr0 => sba0,
            di0   => sbi0,
            do0   => sbo0,

            wren1 => sbw1,
            addr1 => sba1,
            di1   => sbi1,
            do1   => sbo1
        );
    esram_c : entity work.esram
        generic map(
            IS_DP => true
        )
        port map(
            clk   => clk,
            wren0 => scw0,
            addr0 => sca0,
            di0   => sci0,
            do0   => sco0,

            wren1 => scw1,
            addr1 => sca1,
            di1   => sci1,
            do1   => sco1
        );
    esram_d : entity work.esram
        generic map(
            IS_DP => true
        )
        port map(
            clk   => clk,
            wren0 => sdw0,
            addr0 => sda0,
            di0   => sdi0,
            do0   => sdo0,

            wren1 => sdw1,
            addr1 => sda1,
            di1   => sdi1,
            do1   => sdo1
        );


end architecture;
-- END toplevel/SramBank.vhdl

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

        -- MMIO
            mmoi : in  reg_array_t(0 to 2**MMIOD-1);
            mmoo : out reg_array_t(0 to 2**MMIOD-1);
            muoi : in  std_ulogic_vector(2**MMIOD-1 downto 0);
            muoo : out std_ulogic_vector(2**MMIOD-1 downto 0);
        
        -- SRAM Access (master)
            ms0w0 : out std_ulogic;
            ms0a0 : out unsigned(6 downto 0);
            ms0i0 : out std_ulogic_vector(7 downto 0);
            ms0o0 : in  std_ulogic_vector(7 downto 0);

            ms0w1 : out std_ulogic;
            ms0a1 : out unsigned(6 downto 0);
            ms0i1 : out std_ulogic_vector(7 downto 0);
            ms0o1 : in  std_ulogic_vector(7 downto 0);

            ms1w0 : out std_ulogic;
            ms1a0 : out unsigned(6 downto 0);
            ms1i0 : out std_ulogic_vector(7 downto 0);
            ms1o0 : in  std_ulogic_vector(7 downto 0);

            ms1w1 : out std_ulogic;
            ms1a1 : out unsigned(6 downto 0);
            ms1i1 : out std_ulogic_vector(7 downto 0);
            ms1o1 : in  std_ulogic_vector(7 downto 0);

        -- SRAM Access (secondary)
            ss0w0 : out std_ulogic;
            ss0a0 : out unsigned(6 downto 0);
            ss0i0 : out std_ulogic_vector(7 downto 0);
            ss0o0 : in  std_ulogic_vector(7 downto 0);

            ss0w1 : out std_ulogic;
            ss0a1 : out unsigned(6 downto 0);
            ss0i1 : out std_ulogic_vector(7 downto 0);
            ss0o1 : in  std_ulogic_vector(7 downto 0);

            ss1w0 : out std_ulogic;
            ss1a0 : out unsigned(6 downto 0);
            ss1i0 : out std_ulogic_vector(7 downto 0);
            ss1o0 : in  std_ulogic_vector(7 downto 0);

            ss1w1 : out std_ulogic;
            ss1a1 : out unsigned(6 downto 0);
            ss1i1 : out std_ulogic_vector(7 downto 0);
            ss1o1 : in  std_ulogic_vector(7 downto 0)
    );

end entity toplevel;

architecture rtl of toplevel is
    -- State control signals
        signal c_n      : std_ulogic;
        signal p        : phase_rec_t;

        signal advf, adva, adve : std_ulogic;
        signal pf, pa, pe       : std_ulogic;
        
        signal enre, enrst, ena :  std_ulogic;

    -- Register bank (mirror mode) master
        signal reg_cmd  :  std_ulogic_vector(1 downto 0);
        signal reg_addr :  unsigned(WORDWIDTH-1 downto 0);
        signal reg_i    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal reg_o    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    -- Register bank (mirror mode) internal
        signal rm_cmd  :  std_ulogic_vector(1 downto 0);
        signal rm_addr :  unsigned(WORDWIDTH-1 downto 0);
        signal rm_i    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal rm_o    :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    -- Register bank (parallel mode)
        signal rp_addr_a :  unsigned(WORDWIDTH-1 downto 0);
        signal rp_addr_b :  unsigned(WORDWIDTH-1 downto 0);
        signal rp_dout_a :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal rp_dout_b :  std_ulogic_vector(WORDWIDTH-1 downto 0);

    -- Program Counter If
        signal pc_cmd   :  std_ulogic_vector(1 downto 0);
        signal pc_ovr   :  unsigned(INSTD-1 downto 0);
        signal pc_out   :  unsigned(INSTD-1 downto 0);

    -- Address Resolution If
        signal flag : std_ulogic_vector(1 downto 0);
        signal arif_en  :  std_ulogic;
        signal arif_rst :  std_ulogic;
        signal arif_ins_o :  inst_rec_t;

    -- Execution Unit
        signal exu_en       :  std_ulogic;

    -- Serial Instruction If
        signal ins_o        :  inst_rec_t;
        signal sif_pre :  std_ulogic;

    -- MMIO Signals
        signal mmmc   :  std_ulogic_vector(1 downto 0);
        signal mmma   :  unsigned(MMIOD-1 downto 0);
        signal mmmi   :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal mmmo   :  std_ulogic_vector(WORDWIDTH-1 downto 0);

        signal mmii :  reg_array_t(0 to 2**MMIOD-1);
        signal mmio :  reg_array_t(0 to 2**MMIOD-1);
        signal mmui :  std_ulogic_vector(2**MMIOD-1 downto 0);
        signal mmuo :  std_ulogic_vector(2**MMIOD-1 downto 0);
  
begin
    -- Signal primitives
        enedge : entity work.edgendr
            generic map(
                polarity => "rising"
            )
            port map(
                clk => clk,
                rst => rst,
                i   => en,
                o   => enre
        );

        enff : entity work.sr_ff
            port map(
                clk => clk,
                s   => enre,
                r   => enrst,
                o   => ena
        ); enrst <= (or flag) or rst;

        o_dff : entity work.den_ffn
            generic map(
                W => 2
            )
            port map(
                clk => clk,
                rst => rst,
                en  => ena,
                i   => flag,
                o   => o
        );

    -- State Entities
        phaseif : entity work.FSMPhaseIf
            generic map(
                CW    => 3,
                LEN_F => 6,
                LEN_A => 5,
                LEN_E => 4
            )
            port map(
                clk => clk,
                rst => rst,
                en  => ena,
                p   => p
            );
        pf <= '1' when p.o = f else '0';
        pa <= '1' when p.o = a else '0';
        pe <= '1' when p.o = e else '0';
        
        advf <= (p.adv and pe) or enre;
        adva <= p.adv and pf;
        adve <= p.adv and pa;


    -- Bank Entities
        regb : entity work.RegisterBank
            port map(
                clk    => clk,
                rst    => rst,
                phase  => p,
                rotate => mmuo(MM_A_MSL),
                rw     => reg_cmd,
                addr   => reg_addr,
                din    => reg_i,
                dout   => reg_o,
                addr_a => rp_addr_a,
                dout_a => rp_dout_a,
                addr_b => rp_addr_b,
                dout_b => rp_dout_b,
                mmsc   => mmio(MM_A_RSC)(2 downto 0),
                mmsa   => unsigned(mmio(MM_A_RSA)),
                mmsi   => mmio(MM_A_RSI),
                mmso   => mmii(MM_A_RSO),
                mmsu   => mmui(MM_A_RSO),
                mmmc   => mmmc,
                mmma   => mmma,
                mmmi   => mmmi,
                mmmo   => mmmo,
                    ms0w0  => ms0w0,
                    ms0a0  => ms0a0,
                    ms0i0  => ms0i0,
                    ms0o0  => ms0o0,
                    ms0w1  => ms0w1,
                    ms0a1  => ms0a1,
                    ms0i1  => ms0i1,
                    ms0o1  => ms0o1,
                    ms1w0  => ms1w0,
                    ms1a0  => ms1a0,
                    ms1i0  => ms1i0,
                    ms1o0  => ms1o0,
                    ms1w1  => ms1w1,
                    ms1a1  => ms1a1,
                    ms1i1  => ms1i1,
                    ms1o1  => ms1o1,
                    ss0w0  => ss0w0,
                    ss0a0  => ss0a0,
                    ss0i0  => ss0i0,
                    ss0o0  => ss0o0,
                    ss0w1  => ss0w1,
                    ss0a1  => ss0a1,
                    ss0i1  => ss0i1,
                    ss0o1  => ss0o1,
                    ss1w0  => ss1w0,
                    ss1a0  => ss1a0,
                    ss1i0  => ss1i0,
                    ss1o0  => ss1o0,
                    ss1w1  => ss1w1,
                    ss1a1  => ss1a1,
                    ss1i1  => ss1i1,
                    ss1o1  => ss1o1
            );


    -- Multiplexers
        regb_mux : entity work.RegBankMuxIf
            port map(
                sel        => ena,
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
    -- MMIO
        -- Bank
            mmiob : entity work.MMIOBankIf
                port map(
                    clk  => clk,
                    rst  => rst,
                    rw   => mmmc,
                    addr => mmma,
                    mmmi => mmmi,
                    mmmo => mmmo,
                    mm_i => mmii,
                    mmui => mmui,
                    mm_o => mmio,
                    mmuo => mmuo
            );
        -- Border Assignments
            -- GPSMI
                gpsmii : for i in 0 to MM_A_GPSMII'length-1 generate
                    mmii(MM_A_GPSMII(i)) <= mmoi(MM_A_GPSMII(i));
                    mmui(MM_A_GPSMII(i)) <= muoi(MM_A_GPSMII(i));
                end generate;

                gpsmio : for i in 0 to MM_A_GPSMIO'length-1 generate
                    mmoo(MM_A_GPSMIO(i)) <= mmio(MM_A_GPSMIO(i));
                    muoo(MM_A_GPSMIO(i)) <= mmuo(MM_A_GPSMIO(i));
                end generate;

            -- T3
                mmoo(MM_A_T3A) <= mmio(MM_A_T3A);
                muoo(MM_A_T3A) <= mmuo(MM_A_T3A);
                mmoo(MM_A_T3B) <= mmio(MM_A_T3B);
                muoo(MM_A_T3B) <= mmuo(MM_A_T3B);

                mmii(MM_A_T3Q) <= mmoi(MM_A_T3Q);
                mmui(MM_A_T3Q) <= muoi(MM_A_T3Q);

            -- UART
                uart : for i in 0 to MM_A_UXO'length-1 generate
                    mmoo(MM_A_UXO(i)) <= mmio(MM_A_UXO(i));
                    muoo(MM_A_UXO(i)) <= mmuo(MM_A_UXO(i));
                end generate uart;

                mmii(MM_A_URX) <= mmoi(MM_A_URX);
                mmui(MM_A_URX) <= muoi(MM_A_URX);

            -- STATUS
                mmoo(MM_A_STM) <= mmio(MM_A_STM);
                muoo(MM_A_STM) <= mmuo(MM_A_STM);

                mmii(MM_A_STP) <= mmoi(MM_A_STP);
                mmui(MM_A_STP) <= muoi(MM_A_STP);
        -- Memory Mapped Modules
            bitwise_mmm : entity work.BitwiseOperationsEngine
                port map(
                    clk  => clk,
                    rst  => rst,
                    mmmu => mmuo(MM_A_BPX),
                    mmsu => mmui(MM_A_BPO),
                    mmmx => mmio(MM_A_BPX),
                    mmma => mmio(MM_A_BPA),
                    mmmb => mmio(MM_A_BPB),
                    mmmq => mmii(MM_A_BPO)
            );

            hdiv_mmm : entity work.HardwareDivisionIf
                port map(
                    clk  => clk,
                    rst  => rst,
                    mmmu => mmui(MM_A_DVB),
                    mmma => mmio(MM_A_DVA),
                    mmmb => mmio(MM_A_DVB),
                    mmmr => mmii(MM_A_DVR),
                    mmmo => mmii(MM_A_DVO),
                    msur => mmui(MM_A_DVR),
                    msuo => mmui(MM_A_DVO)
            );


    
    -- Address Resolution
        arif : entity work.AddressResolutionIf
            port map(
                clk    => clk,
                rst    => arif_rst,
                en     => arif_en,
                flag   => flag,
                addr_a => rp_addr_a,
                addr_b => rp_addr_b,
                din_a  => rp_dout_a,
                din_b  => rp_dout_b,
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
                ins_i     => arif_ins_o
        );


    -- Logic
        c_n <= not clk;

        arif_en <= adva or pa;
        arif_rst <= rst or enre;

        exu_en <= pe;-- or adve;

        sif_pre <= (or pc_cmd) or adve;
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
        ui_in   : in  std_ulogic_vector(7 downto 0); -- ui_in(0) is for common mux
        uo_out  : out std_ulogic_vector(7 downto 0);
        uio_in  : in  std_ulogic_vector(7 downto 0);
        uio_out : out std_ulogic_vector(7 downto 0);
        uio_oe  : out std_ulogic_vector(7 downto 0);

        -- T3 Interface
        t3_a : out std_ulogic_vector(7 downto 0);
        t3_b : out std_ulogic_vector(7 downto 0);
        t3_q : in  std_ulogic_vector(7 downto 0);
        t3ps : in  std_ulogic;
        t3pm : out std_ulogic;

        -- SRAM Access (master)
            ms0w0 : out std_ulogic;
            ms0a0 : out unsigned(6 downto 0);
            ms0i0 : out std_ulogic_vector(7 downto 0);
            ms0o0 : in  std_ulogic_vector(7 downto 0);

            ms0w1 : out std_ulogic;
            ms0a1 : out unsigned(6 downto 0);
            ms0i1 : out std_ulogic_vector(7 downto 0);
            ms0o1 : in  std_ulogic_vector(7 downto 0);

            ms1w0 : out std_ulogic;
            ms1a0 : out unsigned(6 downto 0);
            ms1i0 : out std_ulogic_vector(7 downto 0);
            ms1o0 : in  std_ulogic_vector(7 downto 0);

            ms1w1 : out std_ulogic;
            ms1a1 : out unsigned(6 downto 0);
            ms1i1 : out std_ulogic_vector(7 downto 0);
            ms1o1 : in  std_ulogic_vector(7 downto 0);

        -- SRAM Access (secondary)
            ss0w0 : out std_ulogic;
            ss0a0 : out unsigned(6 downto 0);
            ss0i0 : out std_ulogic_vector(7 downto 0);
            ss0o0 : in  std_ulogic_vector(7 downto 0);

            ss0w1 : out std_ulogic;
            ss0a1 : out unsigned(6 downto 0);
            ss0i1 : out std_ulogic_vector(7 downto 0);
            ss0o1 : in  std_ulogic_vector(7 downto 0);

            ss1w0 : out std_ulogic;
            ss1a0 : out unsigned(6 downto 0);
            ss1i0 : out std_ulogic_vector(7 downto 0);
            ss1o0 : in  std_ulogic_vector(7 downto 0);

            ss1w1 : out std_ulogic;
            ss1a1 : out unsigned(6 downto 0);
            ss1i1 : out std_ulogic_vector(7 downto 0);
            ss1o1 : in  std_ulogic_vector(7 downto 0)
    );
end entity t3_harness;

architecture rtl of t3_harness is
    signal rst :  std_ulogic;
    signal o   :  std_ulogic_vector(1 downto 0);
    signal en  :  std_ulogic;

    signal tx : std_ulogic;
    signal rx : std_ulogic;

    signal pin_o : std_ulogic_vector(GPSMI_W-1 downto 0);
    signal pin_i : std_ulogic_vector(GPSMI_W-1 downto 0);

    signal ten :  std_ulogic;
    signal doe :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmo :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmi :  std_ulogic_vector(SM_W-1 downto 0);

    signal t3_mx  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal t3_ma  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal t3_mb  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal t3_mp  :  std_ulogic;
    signal t3_mq  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
    signal t3_mu  :  std_ulogic;

begin

    asic : entity work.asic_harness
        port map(
            clk     => clk,
            rst     => rst,
            en      => en,
            o       => o,
            ten     => ten,
            doe     => doe,
            dmo     => dmo,
            dmi     => dmi,
            gpsmi_o => pin_o,
            gpsmi_i => pin_i,
            rx      => rx,
            tx      => tx,
            t3_ma  => t3_ma,
            t3_mb  => t3_mb,
            t3_mp  => t3_mp,
            t3_mq  => t3_mq,
            t3_mu  => t3_mu,
                ms0w0  => ms0w0,
                ms0a0  => ms0a0,
                ms0i0  => ms0i0,
                ms0o0  => ms0o0,
                ms0w1  => ms0w1,
                ms0a1  => ms0a1,
                ms0i1  => ms0i1,
                ms0o1  => ms0o1,
                ms1w0  => ms1w0,
                ms1a0  => ms1a0,
                ms1i0  => ms1i0,
                ms1o0  => ms1o0,
                ms1w1  => ms1w1,
                ms1a1  => ms1a1,
                ms1i1  => ms1i1,
                ms1o1  => ms1o1,
                ss0w0  => ss0w0,
                ss0a0  => ss0a0,
                ss0i0  => ss0i0,
                ss0o0  => ss0o0,
                ss0w1  => ss0w1,
                ss0a1  => ss0a1,
                ss0i1  => ss0i1,
                ss0o1  => ss0o1,
                ss1w0  => ss1w0,
                ss1a0  => ss1a0,
                ss1i0  => ss1i0,
                ss1o0  => ss1o0,
                ss1w1  => ss1w1,
                ss1a1  => ss1a1,
                ss1i1  => ss1i1,
                ss1o1  => ss1o1
    );

    t3if : entity work.T3HandshakeIf
        port map(
            clk => clk,
            rst => rst,
            ma  => t3_ma,
            mb  => t3_mb,
            mp  => t3_mp,
            mq  => t3_mq,
            mu  => t3_mu,
            sa  => t3_a,
            sb  => t3_b,
            sq  => t3_q,
            mh  => t3pm,
            sh  => t3ps
    );


    rst <= not rst_n;

    uo_out <= '0' & tx & pin_o(3 downto 0) & o;
    rx <= ui_in(7);
    en <= ui_in(1);

    pin_i <= '0' & ui_in(6 downto 2);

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
use work.uart_pkg.all;
use work.core_pkg.all;
use work.register_pkg.all;
use work.instruction_pkg.all;

entity asic_harness is
    port(
        -- Fundamental signals
        clk : in std_ulogic;
        rst : in std_ulogic;
        en : in  std_ulogic;
        o  : out std_ulogic_vector(1 downto 0);

        -- Memory Interface
        ten  : out std_ulogic;
        doe  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmo  : out std_ulogic_vector(SM_W - 1 downto 0);
        dmi  : in std_ulogic_vector(SM_W - 1 downto 0);

        -- IOs
        gpsmi_o : out std_ulogic_vector(GPSMI_W-1 downto 0);
        gpsmi_i : in  std_ulogic_vector(GPSMI_W-1 downto 0);

        -- UART
        rx : in  std_ulogic;
        tx : out std_ulogic;

        -- T3 Master interface
        t3_ma : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        t3_mb : out std_ulogic_vector(WORDWIDTH-1 downto 0);
        t3_mq : in  std_ulogic_vector(WORDWIDTH-1 downto 0);
        t3_mp : out std_ulogic;
        t3_mu : in  std_ulogic;

        -- SRAM Access (master)
            ms0w0 : out std_ulogic;
            ms0a0 : out unsigned(6 downto 0);
            ms0i0 : out std_ulogic_vector(7 downto 0);
            ms0o0 : in  std_ulogic_vector(7 downto 0);

            ms0w1 : out std_ulogic;
            ms0a1 : out unsigned(6 downto 0);
            ms0i1 : out std_ulogic_vector(7 downto 0);
            ms0o1 : in  std_ulogic_vector(7 downto 0);

            ms1w0 : out std_ulogic;
            ms1a0 : out unsigned(6 downto 0);
            ms1i0 : out std_ulogic_vector(7 downto 0);
            ms1o0 : in  std_ulogic_vector(7 downto 0);

            ms1w1 : out std_ulogic;
            ms1a1 : out unsigned(6 downto 0);
            ms1i1 : out std_ulogic_vector(7 downto 0);
            ms1o1 : in  std_ulogic_vector(7 downto 0);

        -- SRAM Access (secondary)
            ss0w0 : out std_ulogic;
            ss0a0 : out unsigned(6 downto 0);
            ss0i0 : out std_ulogic_vector(7 downto 0);
            ss0o0 : in  std_ulogic_vector(7 downto 0);

            ss0w1 : out std_ulogic;
            ss0a1 : out unsigned(6 downto 0);
            ss0i1 : out std_ulogic_vector(7 downto 0);
            ss0o1 : in  std_ulogic_vector(7 downto 0);

            ss1w0 : out std_ulogic;
            ss1a0 : out unsigned(6 downto 0);
            ss1i0 : out std_ulogic_vector(7 downto 0);
            ss1o0 : in  std_ulogic_vector(7 downto 0);

            ss1w1 : out std_ulogic;
            ss1a1 : out unsigned(6 downto 0);
            ss1i1 : out std_ulogic_vector(7 downto 0);
            ss1o1 : in  std_ulogic_vector(7 downto 0)
    );

end entity asic_harness;

architecture rtl of asic_harness is
    signal ens : std_ulogic;  

    -- Register interface 
        signal re_cmd    :  std_ulogic_vector(1 downto 0);
        signal re_addr   :  unsigned(WORDWIDTH-1 downto 0);
        signal re_i      :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal re_o      :  std_ulogic_vector(WORDWIDTH-1 downto 0);

    -- UART Mux Interfaces
        signal rx_av    :  std_ulogic;
        signal rx_o     :  std_ulogic_vector(UWW-1 downto 0);
        signal rx_ack   :  std_ulogic;
        signal tx_en    :  std_ulogic;
        signal tx_i     :  std_ulogic_vector(UWW-1 downto 0);
        signal tx_fin   :  std_ulogic;
        signal tx_rdy   :  std_ulogic;
        
        signal rx_0_av  :  std_ulogic;
        signal rx_0_o   :  std_ulogic_vector(UWW-1 downto 0);
        signal rx_0_ack :  std_ulogic;
        signal tx_0_en  :  std_ulogic;
        signal tx_0_i   :  std_ulogic_vector(UWW-1 downto 0);
        signal tx_0_fin :  std_ulogic;
        signal tx_0_rdy :  std_ulogic;
        
        signal rx_1_av  :  std_ulogic;
        signal rx_1_o   :  std_ulogic_vector(UWW-1 downto 0);
        signal rx_1_ack :  std_ulogic;
        signal tx_1_en  :  std_ulogic;
        signal tx_1_i   :  std_ulogic_vector(UWW-1 downto 0);
        signal tx_1_fin :  std_ulogic;
        signal tx_1_rdy :  std_ulogic;

    -- UART MMIO Interface
        signal ticks      : std_ulogic_vector(DIVW - 1 downto 0);
        signal uart_mmstp :  std_ulogic;
        signal uart_mustp :  std_ulogic;
        signal uart_mmmu  :  std_ulogic;
        signal uart_mmmo  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal uart_mmsu  :  std_ulogic_vector(1 downto 0);
        signal uart_mmmi  :  std_ulogic_vector(WORDWIDTH-1 downto 0);
        signal uart_mmmc  :  reg_array_t(0 to 2);
        signal uart_mmuc  :  std_ulogic;

    -- MMIO Interface
        signal mmoi    :  reg_array_t(0 to 2**MMIOD-1);
        signal mmoo    :  reg_array_t(0 to 2**MMIOD-1);
        signal muoi    :  std_ulogic_vector(2**MMIOD-1 downto 0);
        signal muoo    :  std_ulogic_vector(2**MMIOD-1 downto 0);

begin  
    -- Signal primitives
        ensync : entity work.sync2
            port map(
                clk => clk,
                rst => rst,
                i   => en,
                o   => ens
        );

    -- Register UART
        i_RegisterUARTIf : entity work.RegisterUARTIf
            port map(
                clk     => clk,
                rst     => rst,
                rx_av   => rx_0_av,
                rx_o    => rx_0_o,
                rx_ack  => rx_0_ack,
                tx_en   => tx_0_en,
                tx_i    => tx_0_i,
                tx_rdy  => tx_0_rdy,
                re_cmd  => re_cmd,
                re_addr => re_addr,
                re_i    => re_i,
                re_o    => re_o
        );

    -- UART Interfaces
        uartif : entity work.UartIf
            port map(
                clk    => clk,
                rst    => rst,
                ticks  => ticks,
                rx     => rx,
                tx     => tx,
                rx_av  => rx_av,
                rx_o   => rx_o,
                rx_ack => rx_ack,
                tx_en  => tx_en,
                tx_i   => tx_i,
                tx_fin => tx_fin,
                tx_rdy => tx_rdy
        );

        i_UARTMuxIf : entity work.UARTIfMuxIf
            port map(
                sel      => ens,
                rx_av    => rx_av,
                rx_o     => rx_o,
                rx_ack   => rx_ack,
                tx_en    => tx_en,
                tx_i     => tx_i,
                tx_fin   => tx_fin,
                tx_rdy   => tx_rdy,
                rx_0_av  => rx_0_av,
                rx_0_o   => rx_0_o,
                rx_0_ack => rx_0_ack,
                tx_0_en  => tx_0_en,
                tx_0_i   => tx_0_i,
                tx_0_fin => tx_0_fin,
                tx_0_rdy => tx_0_rdy,
                rx_1_av  => rx_1_av,
                rx_1_o   => rx_1_o,
                rx_1_ack => rx_1_ack,
                tx_1_en  => tx_1_en,
                tx_1_i   => tx_1_i,
                tx_1_fin => tx_1_fin,
                tx_1_rdy => tx_1_rdy
        );



    i_toplevel : entity work.toplevel
        port map(
            clk     => clk,
            rst     => rst,
            en      => ens,
            o       => o,
            ten     => ten,
            doe     => doe,
            dmo     => dmo,
            dmi     => dmi,
            re_cmd  => re_cmd,
            re_addr => re_addr,
            re_i    => re_i,
            re_o    => re_o,
            mmoi    => mmoi,
            mmoo    => mmoo,
            muoi    => muoi,
            muoo    => muoo,
                ms0w0  => ms0w0,
                ms0a0  => ms0a0,
                ms0i0  => ms0i0,
                ms0o0  => ms0o0,
                ms0w1  => ms0w1,
                ms0a1  => ms0a1,
                ms0i1  => ms0i1,
                ms0o1  => ms0o1,
                ms1w0  => ms1w0,
                ms1a0  => ms1a0,
                ms1i0  => ms1i0,
                ms1o0  => ms1o0,
                ms1w1  => ms1w1,
                ms1a1  => ms1a1,
                ms1i1  => ms1i1,
                ms1o1  => ms1o1,
                ss0w0  => ss0w0,
                ss0a0  => ss0a0,
                ss0i0  => ss0i0,
                ss0o0  => ss0o0,
                ss0w1  => ss0w1,
                ss0a1  => ss0a1,
                ss0i1  => ss0i1,
                ss0o1  => ss0o1,
                ss1w0  => ss1w0,
                ss1a0  => ss1a0,
                ss1i0  => ss1i0,
                ss1o0  => ss1o0,
                ss1w1  => ss1w1,
                ss1a1  => ss1a1,
                ss1i1  => ss1i1,
                ss1o1  => ss1o1
    );
    
    -- MMIO
        -- UART
            mm_uart : entity work.MMuartIf
                port map(
                    clk      => clk,
                    rst      => rst,
                    rx_av    => rx_1_av,
                    rx_o     => rx_1_o,
                    rx_ack   => rx_1_ack,
                    ux_ticks => ticks,
                    tx_en    => tx_1_en,
                    tx_i     => tx_1_i,
                    tx_rdy   => tx_1_rdy,
                    tx_fin   => tx_1_fin,
                    mmstp    => uart_mmstp,
                    mustp    => uart_mustp,
                    mmmu     => uart_mmmu,
                    mmmo     => uart_mmmo,
                    mmsu     => uart_mmsu,
                    mmmi     => uart_mmmi,
                    mmmc     => uart_mmmc,
                    mmuc     => uart_mmuc
                );

            mmoi(MM_A_STP) <= uart_mmstp & "000" & x"0";
            muoi(MM_A_STP) <= uart_mustp or uart_mmsu(0);

            mmoi(MM_A_URX) <= uart_mmmi;
            muoi(MM_A_URX) <= uart_mmsu(1);

            uart_mmmo <= mmoo(MM_A_UTX);
            uart_mmmu <= muoo(MM_A_UTX);

            uart : for i in 1 to MM_A_UXO'length-1 generate
                uart_mmmc(i-1) <= mmoo(MM_A_UXO(i));
            end generate;

            uart_mmuc <= or muoo(MM_A_UXO(3) downto MM_A_UXO(1));

        -- T3
            t3_ma <= mmoo(MM_A_T3A);
            t3_mb <= mmoo(MM_A_T3B);
            t3_mp <= muoo(MM_A_T3A);
            
            mmoi(MM_A_T3Q) <= t3_mq;
            muoi(MM_A_T3Q) <= t3_mu;

            
        -- GPSMI
            gpsmiif : entity work.GPSMIIf
                port map(
                    clk        => clk,
                    rst        => rst,
                    gpsmi_mm_i => mmoo(MM_A_GPSMIO(0) to MM_A_GPSMIO(MM_A_GPSMIO'length-1)),
                    gpsmi_mm_u => muoo(MM_A_GPSMIO(MM_A_GPSMIO'length-1) downto MM_A_GPSMIO(0)),
                    gpsmi_mm_o => mmoi(MM_A_GPSMII(0) to MM_A_GPSMII(MM_A_GPSMII'length-1)),
                    gpsmi_mm_n => muoi(MM_A_GPSMII(MM_A_GPSMII'length-1) downto MM_A_GPSMII(0)),
                    gpsmi_i    => gpsmi_i,
                    gpsmi_o    => gpsmi_o
            );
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
    signal rst, rst_s :  std_ulogic;
    signal o   :  std_ulogic_vector(1 downto 0);
    signal en  :  std_ulogic;

    signal tx : std_ulogic;
    signal rx : std_ulogic;

    signal pin_o : std_ulogic_vector(GPSMI_W-1 downto 0);
    signal pin_i : std_ulogic_vector(GPSMI_W-1 downto 0);

    signal ten :  std_ulogic;
    signal doe :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmo :  std_ulogic_vector(SM_W-1 downto 0);
    signal dmi :  std_ulogic_vector(SM_W-1 downto 0);

    signal ms0w0   :  std_ulogic;
    signal ms0a0   :  unsigned(6 downto 0);
    signal ms0i0   :  std_ulogic_vector(7 downto 0);
    signal ms0o0   :  std_ulogic_vector(7 downto 0);
    signal ms0w1   :  std_ulogic;
    signal ms0a1   :  unsigned(6 downto 0);
    signal ms0i1   :  std_ulogic_vector(7 downto 0);
    signal ms0o1   :  std_ulogic_vector(7 downto 0);
    signal ms1w0   :  std_ulogic;
    signal ms1a0   :  unsigned(6 downto 0);
    signal ms1i0   :  std_ulogic_vector(7 downto 0);
    signal ms1o0   :  std_ulogic_vector(7 downto 0);
    signal ms1w1   :  std_ulogic;
    signal ms1a1   :  unsigned(6 downto 0);
    signal ms1i1   :  std_ulogic_vector(7 downto 0);
    signal ms1o1   :  std_ulogic_vector(7 downto 0);
    signal ss0w0   :  std_ulogic;
    signal ss0a0   :  unsigned(6 downto 0);
    signal ss0i0   :  std_ulogic_vector(7 downto 0);
    signal ss0o0   :  std_ulogic_vector(7 downto 0);
    signal ss0w1   :  std_ulogic;
    signal ss0a1   :  unsigned(6 downto 0);
    signal ss0i1   :  std_ulogic_vector(7 downto 0);
    signal ss0o1   :  std_ulogic_vector(7 downto 0);
    signal ss1w0   :  std_ulogic;
    signal ss1a0   :  unsigned(6 downto 0);
    signal ss1i0   :  std_ulogic_vector(7 downto 0);
    signal ss1o0   :  std_ulogic_vector(7 downto 0);
    signal ss1w1   :  std_ulogic;
    signal ss1a1   :  unsigned(6 downto 0);
    signal ss1i1   :  std_ulogic_vector(7 downto 0);
    signal ss1o1   :  std_ulogic_vector(7 downto 0);
    

begin
    rst_sync : entity work.rst_sync
        generic map(
            POL => "ah"
        )
        port map(
            clk => clk,
            ri  => rst,
            ro  => rst_s
        );


    sram : entity work.SramBank
        port map(
            clk  => clk,
            saw0 => ms0w0,
            saa0 => ms0a0,
            sai0 => ms0i0,
            sao0 => ms0o0,
            saw1 => ms0w1,
            saa1 => ms0a1,
            sai1 => ms0i1,
            sao1 => ms0o1,
            sbw0 => ms1w0,
            sba0 => ms1a0,
            sbi0 => ms1i0,
            sbo0 => ms1o0,
            sbw1 => ms1w1,
            sba1 => ms1a1,
            sbi1 => ms1i1,
            sbo1 => ms1o1,
            scw0 => ss0w0,
            sca0 => ss0a0,
            sci0 => ss0i0,
            sco0 => ss0o0,
            scw1 => ss0w1,
            sca1 => ss0a1,
            sci1 => ss0i1,
            sco1 => ss0o1,
            sdw0 => ss1w0,
            sda0 => ss1a0,
            sdi0 => ss1i0,
            sdo0 => ss1o0,
            sdw1 => ss1w1,
            sda1 => ss1a1,
            sdi1 => ss1i1,
            sdo1 => ss1o1
        );


    asic : entity work.asic_harness
        port map(
            clk     => clk,
            rst     => rst_s,
            en      => en,
            o       => o,
            ten     => ten,
            doe     => doe,
            dmo     => dmo,
            dmi     => dmi,
            gpsmi_o => pin_o,
            gpsmi_i => pin_i,
            rx      => rx,
            tx      => tx,
            t3_ma  => open,
            t3_mb  => open,
            t3_mp  => open,
            t3_mq  => (others => '0'),
            t3_mu  => '0',
                ms0w0  => ms0w0,
                ms0a0  => ms0a0,
                ms0i0  => ms0i0,
                ms0o0  => ms0o0,
                ms0w1  => ms0w1,
                ms0a1  => ms0a1,
                ms0i1  => ms0i1,
                ms0o1  => ms0o1,
                ms1w0  => ms1w0,
                ms1a0  => ms1a0,
                ms1i0  => ms1i0,
                ms1o0  => ms1o0,
                ms1w1  => ms1w1,
                ms1a1  => ms1a1,
                ms1i1  => ms1i1,
                ms1o1  => ms1o1,
                ss0w0  => ss0w0,
                ss0a0  => ss0a0,
                ss0i0  => ss0i0,
                ss0o0  => ss0o0,
                ss0w1  => ss0w1,
                ss0a1  => ss0a1,
                ss0i1  => ss0i1,
                ss0o1  => ss0o1,
                ss1w0  => ss1w0,
                ss1a0  => ss1a0,
                ss1i0  => ss1i0,
                ss1o0  => ss1o0,
                ss1w1  => ss1w1,
                ss1a1  => ss1a1,
                ss1i1  => ss1i1,
                ss1o1  => ss1o1
        );

    rst <= not rst_n;

    uo_out <= tx & pin_o(5 downto 0) & (or o);
    rx <= ui_in(7);
    en <= ui_in(0);

    pin_i <= ui_in(6 downto 1);

    uio_out <= dmo;
    uio_oe <= doe;
    dmi <= uio_in;
end architecture rtl;

-- END toplevel/tt_um_opi_siliconpudx.vhdl
