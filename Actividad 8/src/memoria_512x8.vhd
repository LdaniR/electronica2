-- Se llama memoria 512x8 en referencia que tiene 512 posiciones y 8 es el ancho de la palabra.
-- El objetivo es inferir una memoria en la FPGA lattice FPGA iCE40. (La fpga usara una memoria propia para implementar la entidad)
-- En la FPGA las memorias son sincronicas.

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;    -- Para el std_logic_vector
USE ieee.numeric_std.ALL;       -- Para el to_integer
USE std.textio.ALL;
USE ieee.std_logic_textio.ALL;

ENTITY memoria_512x8 IS
    GENERIC (
        CONSTANT nombre_del_archivo : STRING := ""
    );
    PORT (
        -- La mascara es para escribir secciones de una palabra cada un byte (8 bits), por eso no la uso acá.
        we : IN STD_LOGIC;
        re : IN STD_LOGIC;
        read_address : IN STD_LOGIC_VECTOR (8 DOWNTO 0); -- Log2(512)= 9, nececito 9 bits para expresar 512 combinaciones. 
        write_address : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
        clk : IN STD_LOGIC;
        data_in : IN STD_LOGIC_VECTOR (7 DOWNTO 0); -- Cada palabra tiene 8 bits de ancho.   
        data_out : OUT STD_LOGIC_VECTOR (7 DOWNTO 0)
    );
END memoria_512x8;


ARCHITECTURE arch OF memoria_512x8 IS

    -- La mejor representacion de una memoria es un vector de vectores, no una matriz.
    TYPE ram_type IS ARRAY (511 DOWNTO 0) OF STD_LOGIC_VECTOR (7 DOWNTO 0); -- Creo un tipo de dato para la memoria.  
    -- No se usa array of array porque no existe arreglos anidados en vhdl.

    IMPURE FUNCTION inicializa_ram RETURN ram_type IS

        FILE archivo_contenido_ram : text; -- Es un tipo de dato el cual es un archivo .txt lleno de cadenas de caracteres (strings).     
        VARIABLE contenido_ram : ram_type := (OTHERS => (OTHERS => '0')); -- Lleno la memoria de ceros.
        VARIABLE palabra : STD_LOGIC_VECTOR(7 DOWNTO 0); -- La palabra leida
        VARIABLE linea_leida : line; -- Line es un tipo de dato puntero que apunta a un string
        VARIABLE indice_direccion : INTEGER := 0;
        VARIABLE valida : BOOLEAN;
        VARIABLE estado : file_open_status; -- Un tipo de dato con mensajes.  

    BEGIN
        IF nombre_del_archivo /= "" THEN

            file_open(estado, archivo_contenido_ram, nombre_del_archivo, read_mode);
            IF estado = open_ok THEN

                WHILE NOT endfile(archivo_contenido_ram) AND indice_direccion < 512 LOOP
                    readline(archivo_contenido_ram, linea_leida);
                    --Lee un renglón completo de un archivo de texto (TEXT) hasta el salto de línea y deja el contenido apuntado por una variable de tipo LINE (puntero a STRING).

                    hread(linea_leida, palabra, valida); -- Si la conversion de string a hex es correcta la guarda en palabra

                    IF valida THEN
                        contenido_ram(indice_direccion) := palabra;
                        indice_direccion := indice_direccion + 1;
                    ELSE
                        REPORT "Error al leer el archivo de inicialización en la línea " & INTEGER'image(indice_direccion + 1) SEVERITY note;
                    END IF;
                END LOOP;
                file_close(archivo_contenido_ram);

            ELSE
                REPORT "Error al intentar abrir el archivo de inicialización de la memoria: " & nombre_del_archivo;
            END IF;
        ELSE
            REPORT "No se especificó el nombre del archivo de inicialización de la memoria";
        END IF;
        RETURN contenido_ram;
    END FUNCTION inicializa_ram;

    SIGNAL ram : ram_type := inicializa_ram; -- Se ejecuta la funcion.

BEGIN

    escritura : PROCESS (clk)
    variable i : integer;
    begin

        IF rising_edge(clk) THEN        
            if we = '1' then
                i := to_integer(unsigned(write_address));
                ram(i) <= data_in;
            END IF;
        END IF;

    END PROCESS;

    lectura : PROCESS (clk)
    variable j : integer;
    begin
        IF rising_edge(clk) THEN        
            if re = '1' then
                j := to_integer(unsigned(read_address));
                data_out <= ram(j);
            END IF;    
        END IF;
    END PROCESS;
END arch; -- arch