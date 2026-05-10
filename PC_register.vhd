library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ProgramCounter is
    Port (
        clk          : in  STD_LOGIC;
        reset        : in  STD_LOGIC;
        enable       : in  STD_LOGIC;
        load         : in  STD_LOGIC;
        pc_in        : in  STD_LOGIC_VECTOR(31 downto 0);

        pc_out       : out STD_LOGIC_VECTOR(31 downto 0);
        pc_next_in   : out STD_LOGIC_VECTOR(31 downto 0)  
    );
end ProgramCounter;

architecture Behavioral of ProgramCounter is

    signal pc_reg : UNSIGNED(31 downto 0) := (others => '0');

begin

    pc_next_in <= STD_LOGIC_VECTOR(pc_reg + 4);

    process(clk, reset)
    begin
        if reset = '1' then
            pc_reg <= (others => '0');

        elsif rising_edge(clk) then

            if load = '1' then
                pc_reg <= UNSIGNED(pc_in);

            elsif enable = '1' then
                pc_reg <= pc_reg + 4;

            end if;

        end if;
    end process;

    -- Output current PC
    pc_out <= STD_LOGIC_VECTOR(pc_reg);

end Behavioral;