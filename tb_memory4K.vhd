library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Memory4K is
end tb_Memory4K;

architecture Behavioral of tb_Memory4K is

    component Memory4K
        Port (
            clk  : in  STD_LOGIC;
            we   : in  STD_LOGIC;
            re   : in  STD_LOGIC;
            addr : in  STD_LOGIC_VECTOR(31 downto 0);
            din  : in  STD_LOGIC_VECTOR(31 downto 0);
            dout : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal clk  : STD_LOGIC := '0';
    signal we   : STD_LOGIC := '0';
    signal re   : STD_LOGIC := '0';
    signal addr : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal din  : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal dout : STD_LOGIC_VECTOR(31 downto 0);

begin

    uut: Memory4K
        port map (
            clk  => clk,
            we   => we,
            re   => re,
            addr => addr,
            din  => din,
            dout => dout
        );

    -- Clock generation (10 ns period)
    clk_process : process
    begin
        while true loop
            clk <= '1';
            wait for 10 ns;
            clk <= '0';
            wait for 10 ns;
        end loop;
    end process;

    -- Stimulus process
    stim_proc : process
    begin

        -- Write to address 0
        addr <= x"00000000";
        din  <= x"00000034";
        we   <= '1';
        re   <= '0';
        wait for 10 ns;

        we <= '0';
        wait for 10 ns;

        -- Write to address 4
        addr <= x"00000004";
        din  <= x"00000FF8";
        we   <= '1';
        wait for 20 ns;

        we <= '0';
        wait for 20 ns;

        -- Read from address 0
        addr <= x"00000000";
        re   <= '1';
        wait for 20 ns;

        re <= '0';
        wait for 20 ns;

        -- Read from address 4
        addr <= x"00000004";
        re   <= '1';
        wait for 20 ns;

        re <= '0';
        wait for 20 ns;

        -- Overwrite address 0
        addr <= x"00000000";
        din  <= x"0000002A";
        we   <= '1';
        wait for 20 ns;

        we <= '0';
        wait for 20 ns;

        -- Read updated value from address 0
        re <= '1';
        wait for 20 ns;

        re <= '0';

        wait;

    end process;

end Behavioral;