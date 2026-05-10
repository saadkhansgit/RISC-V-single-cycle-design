library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_reg_file is
end tb_reg_file;

architecture Behavioral of tb_reg_file is

    component reg_file
        Port (
            clk         : in  STD_LOGIC;
            reg_write   : in  STD_LOGIC;
            rs1         : in  STD_LOGIC_VECTOR(4 downto 0);
            rs2         : in  STD_LOGIC_VECTOR(4 downto 0);
            rd          : in  STD_LOGIC_VECTOR(4 downto 0);
            write_data  : in  STD_LOGIC_VECTOR(31 downto 0);
            read_data1  : out STD_LOGIC_VECTOR(31 downto 0);
            read_data2  : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal clk         : STD_LOGIC := '0';
    signal reg_write   : STD_LOGIC := '0';
    signal rs1, rs2, rd : STD_LOGIC_VECTOR(4 downto 0);
    signal write_data  : STD_LOGIC_VECTOR(31 downto 0);
    signal read_data1, read_data2 : STD_LOGIC_VECTOR(31 downto 0);

begin

    uut: reg_file
        port map (
            clk => clk,
            reg_write => reg_write,
            rs1 => rs1,
            rs2 => rs2,
            rd => rd,
            write_data => write_data,
            read_data1 => read_data1,
            read_data2 => read_data2
        );

    -- ? Clock generation (10ns period)
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for 10 ns;
            clk <= '1';
            wait for 10 ns;
        end loop;
    end process;

    -- ? Stimulus
    stim_proc: process
    begin
        -- Write 10 to x1
        wait for 10 ns;
        reg_write <= '1';
        rd <= "00001";  -- x1
        write_data <= x"0000000A";
        wait for 20 ns;

        -- Write 20 to x2
        rd <= "00010";  -- x2
        write_data <= x"00000014";
        wait for 20 ns;

        -- Disable write
        reg_write <= '0';

        -- Read x1 and x2
        rs1 <= "00001";
        rs2 <= "00010";
        wait for 20 ns;

        -- Try writing to x0 (should NOT change)
       -- reg_write <= '1';
        --rd <= "00000";
       -- write_data <= x"FFFFFFFF";
       -- wait for 10 ns;

       -- reg_write <= '0';
        --rs1 <= "00000";  -- read x0
       -- wait for 10 ns;

        -- Finish
        wait;
    end process;

end Behavioral;