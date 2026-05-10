library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2x1_32_tb is
end mux2x1_32_tb;

architecture Behavioral of mux2x1_32_tb is

component mux2x1_32
port(
A: in std_logic_vector(31 downto 0);
B: in std_logic_vector(31 downto 0);
sel:in std_logic;
Y:out std_logic_vector(31 downto 0)
);
end component;

signal A_tb:std_logic_vector(31 downto 0);
signal B_tb:std_logic_vector(31 downto 0);
signal sel_tb:std_logic;
signal Y_tb:std_logic_vector(31 downto 0);


begin
 -- Instantiate MUX
    uut: mux2x1_32
        port map (
            A   => A_tb,
            B   => B_tb,
            sel => sel_tb,
            Y   => Y_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test Case 1: sel = 0 ? output A
        A_tb <= x"AAAAAAAA";
        B_tb <= x"55555555";
        sel_tb <= '0';
        wait for 10 ns;

        -- Test Case 2: sel = 1 ? output B
        sel_tb <= '1';
        wait for 10 ns;

        -- Test Case 3: Change inputs
        A_tb <= x"12345678";
        B_tb <= x"87654321";
        sel_tb <= '0';
        wait for 10 ns;

        sel_tb <= '1';
        wait for 10 ns;

        wait;
    end process;


end Behavioral;