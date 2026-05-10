library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity immGen is
    Port (
        instr : in  STD_LOGIC_VECTOR(31 downto 0);
        imm   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end immGen;

architecture Behavioral of immGen is
    signal opcode : STD_LOGIC_VECTOR(6 downto 0);
begin

    opcode <= instr(6 downto 0);

    process(instr, opcode)
        variable temp : SIGNED(31 downto 0);
    begin
        case opcode is

            -- I-type (e.g., addi, lw)
            when "0010011" | "0000011" =>
                temp := resize(signed(instr(31 downto 20)), 32);

            -- S-type (sw)
            when "0100011" =>
                temp := resize(signed(instr(31 downto 25) & instr(11 downto 7)), 32);

            -- B-type (beq)
            when "1100011" =>
                temp := resize(signed(
                        instr(31) &
                        instr(7) &
                        instr(30 downto 25) &
                        instr(11 downto 8) &
                        '0'
                    ), 32);

            -- U-type (lui)
            when "0110111" =>
                temp := signed(instr(31 downto 12) & x"000");

            -- J-type (jal)
            when "1101111" =>
                temp := resize(signed(
                        instr(31) &
                        instr(19 downto 12) &
                        instr(20) &
                        instr(30 downto 21) &
                        '0'
                    ), 32);

            when others =>
                temp := (others => '0');

        end case;

        imm <= std_logic_vector(temp);
    end process;

end Behavioral;