library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_control is
    Port (
        ALUOp   : in  STD_LOGIC_VECTOR(1 downto 0);
        funct3  : in  STD_LOGIC_VECTOR(2 downto 0);
        funct7  : in  STD_LOGIC_VECTOR(6 downto 0);

        ALUCtrl : out STD_LOGIC_VECTOR(2 downto 0)
    );
end alu_control;

architecture Behavioral of alu_control is
begin

    process(ALUOp, funct3, funct7)
    begin

        case ALUOp is

            ------------------------------------------------
            -- LW, SW, ADDI
            ------------------------------------------------
            when "00" =>
                ALUCtrl <= "000";   -- ADD

            ------------------------------------------------
            -- BEQ
            ------------------------------------------------
            when "01" =>
                ALUCtrl <= "001";   -- SUB

            ------------------------------------------------
            -- R-TYPE
            ------------------------------------------------
            when "10" =>

                case funct3 is

                    ----------------------------------------
                    -- ADD / SUB
                    ----------------------------------------
                    when "000" =>

                        if funct7 = "0000000" then
                            ALUCtrl <= "000"; -- ADD

                        elsif funct7 = "0100000" then
                            ALUCtrl <= "001"; -- SUB

                        else
                            ALUCtrl <= "000";
                        end if;

                    ----------------------------------------
                    -- AND
                    ----------------------------------------
                    when "111" =>
                        ALUCtrl <= "010";

                    ----------------------------------------
                    -- OR
                    ----------------------------------------
                    when "110" =>
                        ALUCtrl <= "011";

                    ----------------------------------------
                    -- DEFAULT
                    ----------------------------------------
                    when others =>
                        ALUCtrl <= "000";

                end case;

            ------------------------------------------------
            -- DEFAULT
            ------------------------------------------------
            when others =>
                ALUCtrl <= "000";

        end case;

    end process;

end Behavioral;
