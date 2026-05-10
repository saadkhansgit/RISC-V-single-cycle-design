library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity data_memory is
    Port (
        clk       : in  STD_LOGIC;

        MemRead   : in  STD_LOGIC;
        MemWrite  : in  STD_LOGIC;

        addr      : in  STD_LOGIC_VECTOR(31 downto 0);

        write_data : in  STD_LOGIC_VECTOR(31 downto 0);

        read_data  : out STD_LOGIC_VECTOR(31 downto 0)
    );
end data_memory;

architecture Behavioral of data_memory is

    ------------------------------------------------
    -- MEMORY ARRAY
    ------------------------------------------------
    type memory_array is array (0 to 255)
        of STD_LOGIC_VECTOR(31 downto 0);

    signal RAM : memory_array := (
        others => (others => '0')
    );
    

begin

    ------------------------------------------------
    -- WRITE OPERATION
    ------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then

            if MemWrite = '1' then

                RAM(
                    to_integer(unsigned(addr(9 downto 2)))
                ) <= write_data;

            end if;

        end if;
    end process;

    ------------------------------------------------
    -- READ OPERATION
    ------------------------------------------------
    process(MemRead, addr, RAM)
    begin

        if MemRead = '1' then

            read_data <= RAM(
                to_integer(unsigned(addr(9 downto 2)))
            );

        else
            read_data <= (others => '0');

        end if;

    end process;

end Behavioral;
   