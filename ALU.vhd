library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port (
        A        : in  STD_LOGIC_VECTOR(31 downto 0);
        B        : in  STD_LOGIC_VECTOR(31 downto 0);
        ALUCtrl  : in  STD_LOGIC_VECTOR(2 downto 0);

        Result   : out STD_LOGIC_VECTOR(31 downto 0);
        Zero     : out STD_LOGIC
    );
end alu;

architecture Behavioral of alu is
begin

    ------------------------------------------------
    -- COMBINATIONAL ALU
    ------------------------------------------------
    process(A, B, ALUCtrl)
        variable temp : STD_LOGIC_VECTOR(31 downto 0);
    begin

        case ALUCtrl is

            ------------------------------------------------
            -- ADD
            ------------------------------------------------
            when "000" =>
                temp := std_logic_vector(unsigned(A) + unsigned(B));

            ------------------------------------------------
            -- SUB
            ------------------------------------------------
            when "001" =>
                temp := std_logic_vector(unsigned(A) - unsigned(B));

            ------------------------------------------------
            -- AND
            ------------------------------------------------
            when "010" =>
                temp := A and B;

            ------------------------------------------------
            -- OR
            ------------------------------------------------
            when "011" =>
                temp := A or B;

            ------------------------------------------------
            -- SLT (signed less than)
            ------------------------------------------------
            when "100" =>
                if signed(A) < signed(B) then
                    temp := x"00000001";
                else
                    temp := x"00000000";
                end if;

            ------------------------------------------------
            -- DEFAULT
            ------------------------------------------------
            when others =>
                temp := (others => '0');

        end case;

        ------------------------------------------------
        -- OUTPUT RESULT
        ------------------------------------------------
        Result <= temp;

        ------------------------------------------------
        -- ZERO FLAG
        ------------------------------------------------
        if temp = x"00000000" then
            Zero <= '1';
        else
            Zero <= '0';
        end if;

    end process;

end Behavioral;