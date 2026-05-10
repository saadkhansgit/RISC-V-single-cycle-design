library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_alu is
end tb_alu;

architecture Behavioral of tb_alu is

    component alu
        Port (
            A        : in  STD_LOGIC_VECTOR(31 downto 0);
            B        : in  STD_LOGIC_VECTOR(31 downto 0);
            ALUCtrl  : in  STD_LOGIC_VECTOR(2 downto 0);
            Result   : out STD_LOGIC_VECTOR(31 downto 0);
            Zero     : out STD_LOGIC
        );
    end component;

    signal A, B     : STD_LOGIC_VECTOR(31 downto 0);
    signal ALUCtrl  : STD_LOGIC_VECTOR(2 downto 0);
    signal Result   : STD_LOGIC_VECTOR(31 downto 0);
    signal Zero     : STD_LOGIC;

begin

    uut: alu
        port map (
            A => A,
            B => B,
            ALUCtrl => ALUCtrl,
            Result => Result,
            Zero => Zero
        );

    process
    begin
        -- Test ADD
        A <= x"0000000A"; -- 10
        B <= x"00000005"; -- 5
        ALUCtrl <= "000"; -- ADD
        wait for 10 ns;

        -- Test SUB
        ALUCtrl <= "001";
        wait for 10 ns;

        -- Test AND
        ALUCtrl <= "010";
        wait for 10 ns;

        -- Test OR
        ALUCtrl <= "011";
        wait for 10 ns;

        -- Test SLT
        A <= x"00000003";
        B <= x"00000005";
        ALUCtrl <= "100";
        wait for 10 ns;

        -- End
        wait;
    end process;

end Behavioral;