library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_control_unit is
end tb_control_unit;

architecture Behavioral of tb_control_unit is

    -- DUT Signals
    signal opcode    : STD_LOGIC_VECTOR(6 downto 0);

    signal RegWrite  : STD_LOGIC;
    signal ALUSrc    : STD_LOGIC;
    signal MemRead   : STD_LOGIC;
    signal MemWrite  : STD_LOGIC;
    signal MemToReg  : STD_LOGIC;
    signal Branch    : STD_LOGIC;
    signal ALUOp     : STD_LOGIC_VECTOR(1 downto 0);

begin

    -- Instantiate DUT
    uut: entity work.control_unit
    port map (
        opcode    => opcode,
        RegWrite  => RegWrite,
        ALUSrc    => ALUSrc,
        MemRead   => MemRead,
        MemWrite  => MemWrite,
        MemToReg  => MemToReg,
        Branch    => Branch,
        ALUOp     => ALUOp
    );

    -- Test Process
    process
    begin

        ------------------------------------------------
        -- R-TYPE
        ------------------------------------------------
        opcode <= "0110011";
        wait for 20 ns;

        ------------------------------------------------
        -- I-TYPE
        ------------------------------------------------
        opcode <= "0010011";
        wait for 20 ns;

        ------------------------------------------------
        -- LOAD
        ------------------------------------------------
        opcode <= "0000011";
        wait for 20 ns;

        ------------------------------------------------
        -- STORE
        ------------------------------------------------
        opcode <= "0100011";
        wait for 20 ns;

        ------------------------------------------------
        -- BRANCH
        ------------------------------------------------
        opcode <= "1100011";
        wait for 20 ns;

        ------------------------------------------------
        -- INVALID OPCODE
        ------------------------------------------------
        opcode <= "1111111";
        wait for 20 ns;

        wait;

    end process;

end Behavioral;