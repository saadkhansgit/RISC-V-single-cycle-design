library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_ProgramCounter is
end tb_ProgramCounter;

architecture Behavioral of tb_ProgramCounter is

    component ProgramCounter
        Port (
            clk        : in  STD_LOGIC;
            reset      : in  STD_LOGIC;
            enable     : in  STD_LOGIC;
            load       : in  STD_LOGIC;
            pc_in      : in  STD_LOGIC_VECTOR(31 downto 0);
            pc_out     : out STD_LOGIC_VECTOR(31 downto 0);
            pc_next_in : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal clk        : STD_LOGIC := '0';
    signal reset      : STD_LOGIC := '0';
    signal enable     : STD_LOGIC := '0';
    signal load       : STD_LOGIC := '0';
    signal pc_in      : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal pc_out     : STD_LOGIC_VECTOR(31 downto 0);
    signal pc_next_in : STD_LOGIC_VECTOR(31 downto 0);

begin

    uut: ProgramCounter
        port map (
            clk        => clk,
            reset      => reset,
            enable     => enable,
            load       => load,
            pc_in      => pc_in,
            pc_out     => pc_out,
            pc_next_in => pc_next_in
        );

    -- Clock generation
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for 10 ns;
            clk <= '1';
            wait for 10 ns;
        end loop;
    end process;

    -- Stimulus
    stim_proc : process
    begin
        -- reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        -- load 8
        pc_in <= x"00000080";
        load <= '1';
        wait for 20 ns;
        load <= '0';

        wait for 20 ns;

        -- increment
        enable <= '1';
        wait for 60 ns;
        enable <= '0';

        wait for 20 ns;

        -- load A8
        pc_in <= x"000000A0";
        load <= '1';
        wait for 20 ns;
        load <= '0';

        wait for 20 ns;

        -- increment again
        enable <= '1';
        wait for 60 ns;
        enable <= '0';

        wait;
    end process;

end Behavioral;