library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.finish;



entity  conjunto_registros_32x32_tb is end conjunto_registros_32x32_tb;


architecture arch of conjunto_registros_32x32_tb is

signal clk, we, re : std_logic;
signal read_address_1, read_address_2, write_address : std_logic_vector(4 downto 0);
signal data_in, data_out_1, data_out_2: std_logic_vector (31 downto 0);

constant periodo : time := 10 ns;
constant nombre_del_archivo: string := "../src/archivo_de_inicializacion_32x32.txt";

begin

DUT : entity work.conjunto_registros_32x32
    generic map(nombre_del_archivo => nombre_del_archivo)
    port map (
    clk             => clk,
    we              => we,
    re              => re,
    read_address_1  => read_address_1,
    read_address_2  => read_address_2,
    write_address   => write_address,
    data_in         => data_in,
    data_out_1      => data_out_1,
    data_out_2      => data_out_2
  ) ;

reloj : process
begin
    clk <= '0';
    wait for periodo/2;
    clk <= '1';
    wait for periodo/2;
end process;


prueba : process
begin
    we             <= '0';
    re             <= '1';
    write_address  <= (others => '0');
    data_in        <= (others => '0');
    read_address_1 <= "00000"; -- registro 0
    read_address_2 <= "00001"; -- registro 1
    wait for periodo; -- 1 ciclo de latencia para ver data_out_1 y data_out_2
    wait for periodo;

    -- Escribo el registro 5
    we            <= '1';
    re            <= '0';
    write_address <= "00101";
    data_in       <= x"AAAAAAAA";
    wait for periodo; -- flanco de escritura

    -- Leo los registros 5 y 2
    we             <= '0';
    re             <= '1';
    read_address_1 <= "00101";
    read_address_2 <= "00010";
    wait for periodo; 
    wait for periodo;

    assert data_out_1 = x"AAAAAAAA"
        report "Error en el registro 5: " & to_hstring(data_out_1) severity note;
    finish;
end process prueba;


end arch ; -- conjunto_registros_32x32_tb