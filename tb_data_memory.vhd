library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_data_memory is
end tb_data_memory;

architecture Behavioral of tb_data_memory is

    signal clk        : STD_LOGIC := '0';

    signal MemRead    : STD_LOGIC := '0';
    signal MemWrite   : STD_LOGIC := '0';

    signal addr       : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');

    signal write_data : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');

    signal read_data  : STD_LOGIC_VECTOR(31 downto 0);

begin

    ------------------------------------------------
    -- CLOCK (20 ns period)
    ------------------------------------------------
    clk <= not clk after 10 ns;

    ------------------------------------------------
    -- DUT
    ------------------------------------------------
    uut: entity work.data_memory
    port map (
        clk        => clk,
        MemRead    => MemRead,
        MemWrite   => MemWrite,
        addr       => addr,
        write_data => write_data,
        read_data  => read_data
    );

    ------------------------------------------------
    -- STIMULUS
    ------------------------------------------------
    process
    begin

        ------------------------------------------------
        -- WRITE 1 : addr = 0x04
        ------------------------------------------------
        addr       <= x"00000004";
        write_data <= x"12345678";

        MemWrite   <= '1';
        MemRead    <= '0';

        wait until rising_edge(clk);

        MemWrite <= '0';

        wait for 20 ns;

        ------------------------------------------------
        -- WRITE 2 : addr = 0x0C
        ------------------------------------------------
        addr       <= x"00000008";
        write_data <= x"0243302A";

        MemWrite   <= '1';
        MemRead    <= '0';

        wait until rising_edge(clk);

        MemWrite <= '0';

        wait for 20 ns;

        ------------------------------------------------
        -- WRITE 3 : addr = 0x10
        ------------------------------------------------
        addr       <= x"0000000c";
        write_data <= x"02D47280";

        MemWrite   <= '1';
        MemRead    <= '0';

        wait until rising_edge(clk);

        MemWrite <= '0';

        wait for 20 ns;

        ------------------------------------------------
        -- READ 1 : addr = 0x04
        ------------------------------------------------
        addr      <= x"00000004";

        MemWrite  <= '0';
        MemRead   <= '1';

        wait for 20 ns;

        ------------------------------------------------
        -- READ 2 : addr = 0x0C
        ------------------------------------------------
        addr <= x"00000008";

        wait for 20 ns;

        ------------------------------------------------
        -- READ 3 : addr = 0x10
        ------------------------------------------------
        addr <= x"0000000c";

        wait for 20 ns;

        ------------------------------------------------
        -- DISABLE READ
        ------------------------------------------------
        MemRead <= '0';

        wait;

    end process;

end Behavioral;