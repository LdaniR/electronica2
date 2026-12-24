library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.finish;
use std.textio.all;
use ieee.std_logic_textio.all;

entity memoria_512x8_tb is end memoria_512x8_tb;

architecture arch of memoria_512x8_tb is

    -- Para la memoria
    signal we, re : STD_LOGIC;
    signal clk : STD_LOGIC := '0';
    signal read_address, write_address : std_logic_vector (8 downto 0);
    signal data_in, data_out : std_logic_vector (7 downto 0 );

    constant periodo : time := 10 ns;
    constant nombre_del_archivo: string := "../src/archivo_memoria_512x8.txt";

begin

DUT : entity work.memoria_512x8
    generic map(nombre_del_archivo => nombre_del_archivo)
    port map (
    clk             => clk,
    we              => we,
    re              => re,
    read_address    => read_address,
    write_address   => write_address,
    data_in         => data_in,
    data_out        => data_out
  ) ;

reloj : process
begin
    clk <= '0';
    wait for periodo/2;
    clk <= '1';
    wait for periodo/2;
end process;


-- La prueba sera manual para ser más simple.
prueba: process
begin
-- Voy a verificar que la memoria pueda leer algunos valores.
we <= '0';
re <= '1';
read_address <= "000000000";
wait for periodo;
assert data_out = x"00" report "Error, se esperaba leer 00 en la posición 0 , se obtuvo :" & to_hstring(data_out) severity note; 
-- Ahora otro valor
read_address <= "000001001";
wait for periodo;
assert data_out = x"ab" report "Error, se esperaba leer AB en la posición 10 , se obtuvo :" & to_hstring(data_out) severity note;
-- Ahora voy a escribir en la direccion número 200.
we <= '1';
re <= '1';
write_address <= "011001000";
data_in <= x"aa";
wait for periodo;
read_address <= "011001000";
wait for periodo;
assert data_out = x"aa" report "Error, se esperaba leer AA en la posición 200 , se obtuvo :" & to_hstring(data_out) severity note;
finish;
end process;

end arch ; --memoria_512x8_tb
