library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_pc_mux is
end tb_pc_mux;

architecture Behavioral of tb_pc_mux is

    signal pc_plus4      : STD_LOGIC_VECTOR(31 downto 0);
    signal branch_target : STD_LOGIC_VECTOR(31 downto 0);
    signal PCSrc         : STD_LOGIC;

    signal next_pc       : STD_LOGIC_VECTOR(31 downto 0);

begin

    uut: entity work.pc_mux
    port map (
        pc_plus4      => pc_plus4,
        branch_target => branch_target,
        PCSrc         => PCSrc,
        next_pc       => next_pc
    );

    process
    begin

        ------------------------------------------------
        -- NORMAL EXECUTION (PC + 4)
        ------------------------------------------------
        pc_plus4      <= x"00000004";
        branch_target <= x"00000020";
        PCSrc         <= '0';

        wait for 20 ns;

        ------------------------------------------------
        -- BRANCH TAKEN
        ------------------------------------------------
        PCSrc <= '1';

        wait for 20 ns;

        ------------------------------------------------
        -- CHANGE VALUES
        ------------------------------------------------
        pc_plus4      <= x"00000008";
        branch_target <= x"00000040";
        PCSrc         <= '0';

        wait for 20 ns;

        PCSrc <= '1';

        wait;

    end process;

end Behavioral;