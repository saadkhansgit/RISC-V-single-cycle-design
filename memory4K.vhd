library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Memory4K is
    Port (
        clk  : in  STD_LOGIC;
        we   : in  STD_LOGIC;
        re   : in  STD_LOGIC;
        addr : in  STD_LOGIC_VECTOR(31 downto 0);
        din  : in  STD_LOGIC_VECTOR(31 downto 0);
        dout : out STD_LOGIC_VECTOR(31 downto 0)
    );
end Memory4K;

architecture Behavioral of Memory4K is

    type ram_type is array (0 to 4095) of STD_LOGIC_VECTOR(31 downto 0);

    signal ram : ram_type := (
    
        0 => x"00000000",
        1 => x"00700093", -- addi x1, x0, 5
        2 => x"00102023", -- add x3, x1, x2
        4 => x"00002103", -- add x3, x1, x2
        
        others => x"00000013"
    );

    signal addr_int : integer range 0 to 4095;

begin

    addr_int <= to_integer(unsigned(addr(13 downto 2))); 
    -- IMPORTANT: word aligned (better than 11 downto 0)

    ---------------------------------------------------
    -- WRITE (synchronous)
    ---------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                ram(addr_int) <= din;
            end if;
        end if;
    end process;

    ---------------------------------------------------
    -- READ (combinational - FIX)
    ---------------------------------------------------
    dout <= ram(addr_int) when re = '1' else (others => '0');

end Behavioral;