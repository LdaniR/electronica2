LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY hex_7seg IS
    PORT (
        display : OUT STD_LOGIC_VECTOR(6 DOWNTO 0);
        hex : IN STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END hex_7seg;

ARCHITECTURE arch OF hex_7seg IS

BEGIN

    WITH hex SELECT
        display <= "1111110" WHEN "0000", -- 0
        "0110000" WHEN "0001", -- 1
        "1101101" WHEN "0010", -- 2
        "1111001" WHEN "0011", -- 3
        "0110011" WHEN "0100", -- 4                
        "1011011" WHEN "0101", -- 5
        "1011111" WHEN "0110", -- 6
        "1110000" WHEN "0111", -- 7
        "1111111" WHEN "1000", -- 8
        "1110011" WHEN "1001", -- 9
        "1110111" WHEN "1010", -- A
        "0011111" WHEN "1011", -- B
        "1001110" WHEN "1100", -- C
        "0111101" WHEN "1101", -- D
        "1001111" WHEN "1110", -- E
        "1000111" WHEN "1111", -- F
        "0000000" WHEN OTHERS; -- Otros valores residuales
END arch; -- arch