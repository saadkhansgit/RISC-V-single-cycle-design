library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_memToReg_mux is
end tb_memToReg_mux;

architecture Behavioral of tb_memToReg_mux is

    signal alu_result  : STD_LOGIC_VECTOR(31 downto 0);
    signal memory_data : STD_LOGIC_VECTOR(31 downto 0);

    signal MemToReg    : STD_LOGIC;

    signal write_data  : STD_LOGIC_VECTOR(31 downto 0);

begin

    ------------------------------------------------
    -- DUT
    ------------------------------------------------
    uut: entity work.memToReg_mux
    port map (
        alu_result  => alu_result,
        memory_data => memory_data,

        MemToReg    => MemToReg,

        write_data  => write_data
    );

    ------------------------------------------------
    -- STIMULUS
    ------------------------------------------------
    process
    begin

        ------------------------------------------------
        -- SELECT ALU RESULT
        ------------------------------------------------
        alu_result  <= x"11111111";
        memory_data <= x"AAAAAAAA";

        MemToReg <= '0';

        wait for 20 ns;

        ------------------------------------------------
        -- SELECT MEMORY DATA
        ------------------------------------------------
        MemToReg <= '1';

        wait for 20 ns;

        ------------------------------------------------
        -- CHANGE VALUES
        ------------------------------------------------
        alu_result  <= x"12345678";
        memory_data <= x"87654321";

        MemToReg <= '0';

        wait for 20 ns;

        ------------------------------------------------
        -- MEMORY OUTPUT AGAIN
        ------------------------------------------------
        MemToReg <= '1';

        wait for 20 ns;

        wait;

    end process;

end Behavioral;