library ieee;
use ieee.std_logic_1164.all;


entity detector is
    port(
    clk : in std_logic;
    salida : out std_logic;
    entrada : in std_logic
    );

end detector;


architecture arch of detector  is
    
signal estado_futuro : std_logic;
signal estado_anterior : std_logic := '0';

begin


respuesta: process (clk)
    begin
        if rising_edge(clk) then
            if entrada = '1' and estado_anterior = '0' then salida = '0'; end if ;
            
        else
            salida = '0';

        end if ;


        
    end process;

end arch ; -- arch