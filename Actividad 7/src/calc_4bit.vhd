LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE work.ALL;

ENTITY calc_4bit IS
    PORT (
        clk : IN STD_LOGIC;
        x : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        display : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END calc_4bit;


ARCHITECTURE arch OF calc_4bit IS

    -- Para el detector de flancos
    SIGNAL flanco_4 : STD_LOGIC := '0';
    SIGNAL flanco_5 : STD_LOGIC := '0';
    SIGNAL flanco_6 : STD_LOGIC := '0';

    -- PARA LA ALU
    SIGNAL a : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL b : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL sel_fn : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL y : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL z : STD_LOGIC;
    CONSTANT w : INTEGER := 4;
    signal estado_sig_a: std_logic_vector (3 downto 0);
    signal estado_sig_b: std_logic_vector (3 downto 0);


    -- PARA EL DECODER 
    SIGNAL entrada_hex : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL salida_display : STD_LOGIC_VECTOR (6 DOWNTO 0);


BEGIN

    sel_fn <= x(3 DOWNTO 0);

    -- Inicializo puertos a ( => ) señales

    alu : ENTITY work.alu
        GENERIC MAP(w => w)
        PORT MAP(
            a => a,
            b => b,
            y => y,
            z => z,
            sel_fn => sel_fn
        );

    detector_4 : ENTITY work.detector
        PORT MAP(
            clk => clk,
            salida => flanco_4,
            entrada => x(4)
        );

    decoder : ENTITY work.hex_7seg
        PORT MAP(
            display_out => salida_display,
            hex_input => entrada_hex
        );
    detector_5 : ENTITY work.detector
        PORT MAP(
            clk => clk,
            salida => flanco_5,
            entrada => x(5)
        );
    detector_6 : ENTITY work.detector
        PORT MAP(
            clk => clk,
            salida => flanco_6,
            entrada => x(6)
        );


-- ARMO LOS REGISTROS SINCRONOS (ESTA MAL, MEZCLO REGISTROS Y MULTIPLEXORES)
--    registros : PROCESS (clk)
--    BEGIN
--        IF (rising_edge (clk)) THEN
--            IF ((flanco_4 = '1') AND (flanco_6 = '0')) THEN
--                a <= x(3 DOWNTO 0);
--            ELSIF (flanco_6 = '1') THEN
--                a <= y;
--            END IF;
--            IF (flanco_5 = '1') THEN
--                b <= x(3 DOWNTO 0);
--            END IF;
--        END IF;
--    END PROCESS; -- Los registros 



    -- LOGICA PARA EL DISPLAY (Se podia resumir en una linea)  (Logica secuencial)
    display <= z & salida_display(6 DOWNTO 0);

    pantalla : PROCESS (all)
    BEGIN
        IF x(7) = '1' THEN
            entrada_hex <= b;
        ELSE
            entrada_hex <= a;
        END IF;
    END PROCESS; -- Del display


-- Para los multiplexores (Cada multiplexor es un when/else) (Logica concurrente)


estado_sig_b <= x(3 downto 0) when flanco_5 else b;

estado_sig_a <= y when flanco_6 else
                x(3 downto 0) when flanco_4 else a; 


-- REGISTROS A Y B

registros : process(clk)
begin
    if rising_edge(clk) then
    a <= estado_sig_a;
    b <= estado_sig_b;
    end if ;
end process;


END arch; -- arch


-- Dijo el profesor que cuando se haga muy compleja la lógica para describir cierta función se emplea los procesos.

-- Dijo que un proceso sin lista de sensibilidad no es sintetizable