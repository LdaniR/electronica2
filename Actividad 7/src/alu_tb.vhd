library ieee;
use ieee.std_logic_1164.all;
use work.all;
use std.textio.all;                 --- libreria para manipulacion de archivos (file, line, readline/read, writeline/write, endfile)
use std.env.finish;
use ieee.std_logic_textio.all       -- read/write for std_logic types (hex/binary); in 1164 since 2008

entity alu_tb is

    end entity;

architecture arch of alu_tb is

--Zona declarativa

constant w : natural := 32;
signal clk: std_logic;
signal a: std_logic_vector (w-1 downto 0);
signal b: std_logic_vector (w-1 downto 0);
signal y: std_logic_vector (w-1 downto 0);
signal z: std_logic;
signal sel_fn: std_logic_vector(3 downto 0);
    
constant periodo : time := 10 ns;  


begin
DUT : entity alu  
    generic map (
    w => w
    )

    port map (
        a => a,
        b => b,
        y => y,
        z => z,
        sel_fn => sel_fn
    );

reloj: process
    begin
        clk <= '0';
        wait for periodo/2;
        clk <= '1';
        wait for periodo/2;
    end process;


prueba: process 

file archivo: text open read_mode is "vectores_prueba.txt";
variable L : line;                          --Variable para guardar momentaneamente una linea
-- VECTORES PARA LEER CADA ELEMENTO
variable va, vb, vy: std_logic_vector(w-1 downto 0);
variable vsel : std_logic_vector(3 downto 0);
variable vz: std_logic;
variable check: boolean; --Leido

while not endfile (archivo) loop

    readline (archivo, L);          --Los argumentos son el archivo y la variable donde guardo la linea
    -- hread lee formato en hexadecimal
    hread(L, va, check);
    if not check then
       next; 
    end if ;

    --Con los if vamos a ignorar los valores defectuosos

    hread(L, vb, check);
    if not check then next; end if;
    hread(L, vsel ,check);
    if not check then next; end if;
    hread(L, vy, check);
    if not check then next; end if;
    hread(L, vz, check);
    if not check then next; end if;

    a <= va;
    b <= vb;
    sel_fn <= vsel;
    
    wait for periodo;

    assert vy = y report "y distinto al esperado"
    severity error;
    assert vz = z report "z distinto al esperado"
    severity error;


    end loop;

    wait for periodo;
    finish;

    end process prueba;

end arch;

