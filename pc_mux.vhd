library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pc_mux is
    Port (
        pc_plus4      : in  STD_LOGIC_VECTOR(31 downto 0);
        branch_target : in  STD_LOGIC_VECTOR(31 downto 0);

        PCSrc         : in  STD_LOGIC;

        next_pc       : out STD_LOGIC_VECTOR(31 downto 0)
    );
end pc_mux;

architecture Behavioral of pc_mux is
begin

    process(pc_plus4, branch_target, PCSrc)
    begin

        if PCSrc = '0' then
            next_pc <= pc_plus4;
        else
            next_pc <= branch_target;
        end if;

    end process;

end Behavioral;