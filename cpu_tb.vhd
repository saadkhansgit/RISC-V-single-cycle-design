library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_cpu_single_cycle is
end tb_cpu_single_cycle;

architecture Behavioral of tb_cpu_single_cycle is

    ------------------------------------------------
    -- DUT signals
    ------------------------------------------------
    signal clk   : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '1';

    signal pc_out        : STD_LOGIC_VECTOR(31 downto 0);
    signal instr_out     : STD_LOGIC_VECTOR(31 downto 0);
    signal alu_out       : STD_LOGIC_VECTOR(31 downto 0);
    signal writeback_out : STD_LOGIC_VECTOR(31 downto 0);
    signal reg_out1      : STD_LOGIC_VECTOR(31 downto 0);
    signal reg_out2      : STD_LOGIC_VECTOR(31 downto 0);

begin

    ------------------------------------------------
    -- CLOCK GENERATION (10 ns period)
    ------------------------------------------------
    clk <= not clk after 5 ns;

    ------------------------------------------------
    -- DUT (YOUR CPU)
    ------------------------------------------------
    uut: entity work.cpu_single_cycle
    port map (
        clk           => clk,
        reset         => reset,

        pc_out        => pc_out,
        instr_out     => instr_out,
        alu_out       => alu_out,
        writeback_out => writeback_out,
        reg_out1      => reg_out1,
        reg_out2      => reg_out2
    );

    ------------------------------------------------
    -- STIMULUS
    ------------------------------------------------
    process
    begin

        ------------------------------------------------
        -- RESET CPU
        ------------------------------------------------
        reset <= '1';
        wait for 20 ns;

        reset <= '0';

        ------------------------------------------------
        -- LET CPU RUN INSTRUCTIONS FROM MEMORY
        ------------------------------------------------
        wait for 200 ns;

        ------------------------------------------------
        -- OBSERVE RESULTS
        ------------------------------------------------
        wait;

    end process;

end Behavioral;