library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity control_unit is
    Port (
        opcode    : in  STD_LOGIC_VECTOR(6 downto 0);

        RegWrite  : out STD_LOGIC;
        ALUSrc    : out STD_LOGIC;
        MemRead   : out STD_LOGIC;
        MemWrite  : out STD_LOGIC;
        MemToReg  : out STD_LOGIC;
        Branch    : out STD_LOGIC;
        ALUOp     : out STD_LOGIC_VECTOR(1 downto 0)
    );
end control_unit;

architecture Behavioral of control_unit is
begin

    process(opcode)
    begin

        -- DEFAULT VALUES
        RegWrite <= '0';
        ALUSrc   <= '0';
        MemRead  <= '0';
        MemWrite <= '0';
        MemToReg <= '0';
        Branch   <= '0';
        ALUOp    <= "00";

        case opcode is

            ------------------------------------------------
            -- R-TYPE
            -- add, sub, and, or
            ------------------------------------------------
            when "0110011" =>
                RegWrite <= '1';
                ALUSrc   <= '0';
                MemToReg <= '0';
                ALUOp    <= "10";

            ------------------------------------------------
            -- I-TYPE
            -- addi
            ------------------------------------------------
            when "0010011" =>
                RegWrite <= '1';
                ALUSrc   <= '1';
                MemToReg <= '0';
                ALUOp    <= "00";

            ------------------------------------------------
            -- LOAD
            -- lw
            ------------------------------------------------
            when "0000011" =>
                RegWrite <= '1';
                ALUSrc   <= '1';
                MemRead  <= '1';
                MemToReg <= '1';
                ALUOp    <= "00";

            ------------------------------------------------
            -- STORE
            -- sw
            ------------------------------------------------
            when "0100011" =>
                RegWrite <= '0';
                ALUSrc   <= '1';
                MemWrite <= '1';
                ALUOp    <= "00";

            ------------------------------------------------
            -- BRANCH
            -- beq
            ------------------------------------------------
            when "1100011" =>
                Branch <= '1';
                ALUOp  <= "01";

            ------------------------------------------------
            -- DEFAULT
            ------------------------------------------------
            when others =>
                null;

        end case;

    end process;

end Behavioral;