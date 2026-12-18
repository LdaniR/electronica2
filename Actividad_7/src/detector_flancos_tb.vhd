LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
use work.all;
use std.env.finish;


entity detector_tb is end;


architecture arch of detector_tb is
    constant periodo: time := 10 ns;
    signal clk: std_logic;
    signal salida: std_logic; 
    signal entrada: std_logic;
--    signal test: std_logic := '0';

begin

DUT: entity work.detector
    port map(
    clk => clk,
    salida => salida,
    entrada => entrada
    );

reloj: process
begin 
    clk <= '0';
    wait for periodo/2;
    clk <= '1';
    wait for periodo/2;
end process;


estimulo: process 
begin 

-- Empiezo con la señal apagada
    entrada <= '0';
    wait for 2* periodo;

    entrada <= '1';
    wait for 3 * periodo;
    
    entrada <= '0';
    wait for periodo;

    finish; 
end process;

end arch ; -- detector tb