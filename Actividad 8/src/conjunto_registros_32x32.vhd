-- Conjunto de registros de 32x32 bit de tres puertos, dos de lectura y uno de escritura

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
USE ieee.std_logic_textio.ALL;

entity conjunto_registros_32x32 is
generic( nombre_del_archivo: string := "");
port (
read_address_1: in std_logic_vector(4 downto 0);
read_address_2: in std_logic_vector(4 downto 0);
write_address: in std_logic_vector(4 downto 0);
we: in std_logic;
re: in std_logic;
data_in: in std_logic_vector(31 downto 0);
data_out_1: out std_logic_vector(31 downto 0);
clk: in std_logic;
data_out_2: out std_logic_vector(31 downto 0)
);
end conjunto_registros_32x32;



architecture arch of conjunto_registros_32x32 is

type ram_type is array (31 downto 0) of std_logic_vector(31 downto 0);

IMPURE FUNCTION inicializa_ram RETURN ram_type IS

FILE archivo_contenido_ram : text; -- Es un tipo de dato el cual es un archivo .txt lleno de cadenas de caracteres (strings).     
VARIABLE contenido_ram : ram_type := (OTHERS => (OTHERS => '0')); -- Lleno la memoria de ceros.
VARIABLE palabra : STD_LOGIC_VECTOR (31 DOWNTO 0); -- La palabra leida
VARIABLE linea_leida : line; -- Line es un tipo de dato puntero que apunta a un string
VARIABLE indice_direccion : INTEGER := 0;
VARIABLE valida : BOOLEAN;
VARIABLE estado : file_open_status; -- Un tipo de dato con mensajes.  

    BEGIN
        IF nombre_del_archivo /= "" THEN

            file_open(estado, archivo_contenido_ram, nombre_del_archivo, read_mode);
            IF estado = open_ok THEN

                WHILE NOT endfile(archivo_contenido_ram) AND indice_direccion < 32 LOOP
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


signal ram : ram_type := inicializa_ram;

begin

escritura: process(clk)
variable i: integer;

begin
if rising_edge(clk) then
    if we = '1' then
       i := to_integer(unsigned(write_address));
       ram (i) <= data_in;
    end if ;
end if ;
end process;


lectura: process(clk)

begin
if rising_edge(clk) then
    if re = '1' then
        data_out_1 <= ram(to_integer(unsigned(read_address_1)));
        data_out_2 <= ram(to_integer(unsigned(read_address_2)));
    end if ;
end if ;
end process;
end arch ; -- CONJUNTO DE REGISTROS