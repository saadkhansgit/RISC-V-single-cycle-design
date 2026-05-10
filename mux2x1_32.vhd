library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2x1_32 is
 Port (
 A: in std_logic_vector(31 downto 0);
 B: in std_logic_vector(31 downto 0);
 sel: in std_logic;
 Y: out std_logic_vector(31 downto 0)
 );
end mux2x1_32;

architecture Behavioral of mux2x1_32 is
begin
    process(A,B,sel)
    begin
        if sel='0' then
            Y<=A;
        else
            Y<=B;
        end if;
    end process;
end behavioral;