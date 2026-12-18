LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE work.ALL;
USE std.textio.ALL; --- libreria para manipulacion de archivos (file, line, readline/read, writeline/write, endfile)
USE std.env.finish;
USE ieee.std_logic_textio.ALL; -- read/write for std_logic types (hex/binary); in 1164 since 2008

ENTITY alu_tb IS

END ENTITY;

ARCHITECTURE arch OF alu_tb IS

    --Zona declarativa

    CONSTANT w : NATURAL := 32;
    CONSTANT periodo : TIME := 10 ns;
    CONSTANT nombre_archivo : STRING := "vectores_prueba.txt";

    SIGNAL clk : STD_LOGIC;
    SIGNAL a : STD_LOGIC_VECTOR (w - 1 DOWNTO 0);
    SIGNAL b : STD_LOGIC_VECTOR (w - 1 DOWNTO 0);
    SIGNAL y : STD_LOGIC_VECTOR (w - 1 DOWNTO 0);
    SIGNAL z : STD_LOGIC;
    SIGNAL sel_fn : STD_LOGIC_VECTOR(3 DOWNTO 0);

BEGIN
    DUT : ENTITY alu
        GENERIC MAP(
            w => w
        )

        PORT MAP(
            a => a,
            b => b,
            y => y,
            z => z,
            sel_fn => sel_fn
        );

    prueba : PROCESS
        FILE archivo : text OPEN read_mode IS nombre_archivo;
        VARIABLE L : line; --Variable para guardar momentaneamente una linea
        -- VECTORES PARA LEER CADA ELEMENTO
        VARIABLE va, vb, vy : STD_LOGIC_VECTOR(w - 1 DOWNTO 0);
        VARIABLE vsel : STD_LOGIC_VECTOR(3 DOWNTO 0);
        VARIABLE vz : STD_LOGIC;
        VARIABLE check : BOOLEAN; --Leido

    BEGIN
        WHILE NOT endfile (archivo) LOOP
            readline (archivo, L); --Los argumentos son el archivo y la variable donde guardo la linea
            -- hread lee formato en hexadecimal
            hread(L, va, check);
            IF NOT check THEN
                NEXT;
            END IF;

            --Con los if vamos a ignorar los valores defectuosos

            hread(L, vb, check);
            IF NOT check THEN
                NEXT;
            END IF;
            hread(L, vsel, check);
            IF NOT check THEN
                NEXT;
            END IF;
            hread(L, vy, check);
            IF NOT check THEN
                NEXT;
            END IF;
            read(L, vz, check);
            IF NOT check THEN
                NEXT;
            END IF;

            a <= va;
            b <= vb;
            sel_fn <= vsel;

            WAIT FOR periodo;

            --Verifica los resultados

            ASSERT vy = y REPORT "y distinto al esperado"
            SEVERITY error;
            ASSERT vz = z REPORT "z distinto al esperado"
            SEVERITY error;
        END LOOP;

        WAIT FOR periodo;
        finish;

    END PROCESS;

END arch;