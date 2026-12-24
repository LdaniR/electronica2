-- Consigna: Memoria RAM de dos puertos de 512x32 bit con máscara de escritura para cada bloque de 8 bit (byte).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_textio.all;
use std.textio.all;

entity memoria_512x32 is
generic( constant nombre_del_archivo : string := "");
port (
    we : in std_logic;
    re :in std_logic;
    read_address: in std_logic_vector(8 downto 0);
    write_address: in std_logic_vector(8 downto 0);
    clk: in std_logic;
    data_in: in std_logic_vector(31 downto 0);
    mascara: in std_logic_vector(3 downto 0);
    data_out: out std_logic_vector(31 downto 0)
);
    end memoria_512x32;

architecture arch of memoria_512x32 is

type ram_type is array (511 downto 0) of std_logic_vector(31 downto 0);

impure function inicializa_ram return ram_type is 
file archivo_contenido_ram : text;
variable contenido_ram : ram_type := (OTHERS => (OTHERS => '0'));
variable palabra : std_logic_vector (31 downto 0);
variable linea_leida: line; 
variable indice_direccion : integer :=0 ;
variable valida: boolean;
variable estado: file_open_status;

begin
    if nombre_del_archivo /= "" then
        file_open(estado,archivo_contenido_ram, nombre_del_archivo,read_mode);
        IF estado = open_ok THEN
                WHILE NOT endfile(archivo_contenido_ram) AND indice_direccion < 512 LOOP
                    readline(archivo_contenido_ram, linea_leida);
                    hread(linea_leida, palabra, valida);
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
end function inicializa_ram;

signal ram : ram_type := inicializa_ram; -- Se ejecuta la funcion.

begin

lectura: process(clk)
variable i: integer;
begin 
if rising_edge(clk) then
    if re = '1' then
        i := to_integer(unsigned(read_address));
        data_out <= ram(i);
    end if ;
end if ;
end process; -- Lectura

escritura : process(clk)
        variable j : integer;
begin
        if rising_edge(clk) then
            if we = '1' then
                j := to_integer(unsigned(write_address));
                if mascara(0) = '0' then
                    ram(j)(7 downto 0)   <= data_in(7 downto 0);
                end if;
                if mascara(1) = '0' then
                    ram(j)(15 downto 8)  <= data_in(15 downto 8);
                end if;
                if mascara(2) = '0' then
                    ram(j)(23 downto 16) <= data_in(23 downto 16);
                end if;
                if mascara(3) = '0' then
                    ram(j)(31 downto 24) <= data_in(31 downto 24);
                end if;
            end if;
        end if;
    end process; --Escritura

end arch ; -- memoria_512x32    