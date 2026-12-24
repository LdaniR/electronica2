library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.finish;
use std.textio.all;
use ieee.std_logic_textio.all;

entity memoria_512x32_tb is end memoria_512x32_tb;


architecture arch of memoria_512x32_tb is

signal we, re : STD_LOGIC;
signal clk : STD_LOGIC := '0';
signal read_address, write_address : std_logic_vector (8 downto 0);
signal data_in, data_out : std_logic_vector (31 downto 0 );
signal mascara: std_logic_vector(3 downto 0);

constant periodo : time := 10 ns;
constant nombre_del_archivo: string := "../src/archivo_de_inicializacion_512x32.txt";

begin

DUT : entity work.memoria_512x32
    generic map(nombre_del_archivo => nombre_del_archivo)
    port map (
    clk             => clk,
    we              => we,
    re              => re,
    read_address    => read_address,
    write_address   => write_address,
    data_in         => data_in,
    mascara         => mascara,
    data_out        => data_out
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
        -- Leo dos valores
        we <= '0';
        re <= '1';
        read_address <= "000000000"; -- posicion 0.
        wait for periodo;
        wait for periodo;
        assert data_out = x"00000000" report "Error,se esperaba 000000000: se obtuvo " & to_hstring(data_out) severity note;

        read_address <= "000001010"; -- posicion 10. 
        wait for periodo;
        wait for periodo;
        assert data_out = x"0000000A" report "Error,se esperaba 0000000A se obtuvo " & to_hstring(data_out) severity note;

        -- Escribo 4 valores distintos con mascara en posición 10.
        we            <= '1';
        re            <= '0';
        write_address <= "000001010";

        data_in <= x"00000011"; mascara <= "1110"; wait for periodo; -- byte 0 -> 00000011      mascara(0)
        data_in <= x"00002200"; mascara <= "1101"; wait for periodo; -- byte 1 -> 00002211      mascara(1)
        data_in <= x"00330000"; mascara <= "1011"; wait for periodo; -- byte 2 -> 00332211      mascara(2)
        data_in <= x"44000000"; mascara <= "0111"; wait for periodo; -- byte 3 -> 44332211      mascara(3)

        --Leo posicion 10 para confirmar la mascara
        we <= '0';
        re <= '1';
        read_address <= "000001010";
        wait for periodo;
        wait for periodo;
        assert data_out = x"44332211"
            report "Error, escritura con mascara, se esperada 44332211, se obtuvo " & to_hstring(data_out) severity note;
        finish;
end process prueba;

end arch ; -- memoria_512x32_tb