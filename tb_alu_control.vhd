library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_alu_control is
end tb_alu_control;

architecture Behavioral of tb_alu_control is

    signal ALUOp   : STD_LOGIC_VECTOR(1 downto 0);
    signal funct3  : STD_LOGIC_VECTOR(2 downto 0);
    signal funct7  : STD_LOGIC_VECTOR(6 downto 0);

    signal ALUCtrl : STD_LOGIC_VECTOR(2 downto 0);

begin

    uut: entity work.alu_control
    port map (
        ALUOp   => ALUOp,
        funct3  => funct3,
        funct7  => funct7,
        ALUCtrl => ALUCtrl
    );

    process
    begin

        ------------------------------------------------
        -- LW / SW / ADDI
        ------------------------------------------------
        ALUOp  <= "00";
        funct3 <= "000";
        funct7 <= "0000000";
        wait for 20 ns;

        ------------------------------------------------
        -- BEQ
        ------------------------------------------------
        ALUOp  <= "01";
        wait for 20 ns;

        ------------------------------------------------
        -- ADD
        ------------------------------------------------
        ALUOp  <= "10";
        funct3 <= "000";
        funct7 <= "0000000";
        wait for 20 ns;

        ------------------------------------------------
        -- SUB
        ------------------------------------------------
        ALUOp  <= "10";
        funct3 <= "000";
        funct7 <= "0100000";
        wait for 20 ns;

        ------------------------------------------------
        -- AND
        ------------------------------------------------
        ALUOp  <= "10";
        funct3 <= "111";
        funct7 <= "0000000";
        wait for 20 ns;

        ------------------------------------------------
        -- OR
        ------------------------------------------------
        ALUOp  <= "10";
        funct3 <= "110";
        funct7 <= "0000000";
        wait for 20 ns;

        wait;

    end process;

end Behavioral;