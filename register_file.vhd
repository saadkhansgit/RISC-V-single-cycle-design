library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity reg_file is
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
end reg_file;

architecture Behavioral of reg_file is

    type reg_array is array (31 downto 0) of STD_LOGIC_VECTOR(31 downto 0);
    signal regs : reg_array := (others => (others => '0'));

begin
            read_data1 <= regs(to_integer(unsigned(rs1)));
            read_data2 <= regs(to_integer(unsigned(rs2)));
    process(clk)
    begin
        if rising_edge(clk) then
            if reg_write = '1' then
                if rd /= "00000" then   -- x0 is always zero
                    regs(to_integer(unsigned(rd))) <= write_data;
                end if;
            end if;
        end if;
    end process;
   

end Behavioral;