library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity branch_adder is
    Port (
        pc         : in  STD_LOGIC_VECTOR(31 downto 0);
        imm        : in  STD_LOGIC_VECTOR(31 downto 0);

        branch_out : out STD_LOGIC_VECTOR(31 downto 0)
    );
end branch_adder;

architecture Behavioral of branch_adder is
begin

    ------------------------------------------------
    -- BRANCH TARGET = PC + IMMEDIATE
    ------------------------------------------------
    process(pc, imm)
    begin
        branch_out <= std_logic_vector(
            unsigned(pc) + unsigned(imm)
        );
    end process;

end Behavioral;