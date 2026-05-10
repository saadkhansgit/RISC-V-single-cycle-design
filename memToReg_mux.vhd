library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity memToReg_mux is
    Port (
        alu_result   : in  STD_LOGIC_VECTOR(31 downto 0);
        memory_data  : in  STD_LOGIC_VECTOR(31 downto 0);

        MemToReg     : in  STD_LOGIC;

        write_data   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end memToReg_mux;

architecture Behavioral of memToReg_mux is
begin

    process(alu_result, memory_data, MemToReg)
    begin

        if MemToReg = '0' then
            write_data <= alu_result;

        else
            write_data <= memory_data;

        end if;

    end process;

end Behavioral;