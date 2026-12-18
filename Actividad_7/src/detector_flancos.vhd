LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY detector IS
    PORT (
        clk : IN STD_LOGIC;
        salida : OUT STD_LOGIC;
        entrada : IN STD_LOGIC
    );

END detector;


ARCHITECTURE arch OF detector IS

    --signal estado_actual : std_logic := '0';
    SIGNAL estado_anterior : STD_LOGIC := '0';

BEGIN
    respuesta : PROCESS (clk)
    BEGIN

        IF rising_edge(clk) THEN
            --            estado_actual <= entrada;
            IF entrada = '1' AND estado_anterior = '0' THEN
                salida <= '1';
            ELSE
                salida <= '0';
            END IF;

            estado_anterior <= entrada;
        END IF;
    END PROCESS;

END arch; -- arch