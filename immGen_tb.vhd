library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity immGen_tb is
end immGen_tb;

architecture behavior of immGen_tb is

    component immGen
        Port (
            instr : in  STD_LOGIC_VECTOR(31 downto 0);
            imm   : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal instr_tb : STD_LOGIC_VECTOR(31 downto 0);
    signal imm_tb   : STD_LOGIC_VECTOR(31 downto 0);

begin

    uut: immGen
        port map (
            instr => instr_tb,
            imm   => imm_tb
        );

    process
    begin

        -- I-type (addi x0, x0, 10)
        instr_tb <= x"00A00013";  
        wait for 10 ns;

        -- S-type (sw)
        instr_tb <= x"00A12023";
        wait for 10 ns;

        -- B-type (beq)
        instr_tb <= x"00208663";
        wait for 10 ns;

        -- U-type (lui)
        instr_tb <= x"0000A037";
        wait for 10 ns;

        -- J-type (jal)
        instr_tb <= x"004000EF";
        wait for 10 ns;

        wait;
    end process;

end behavior;