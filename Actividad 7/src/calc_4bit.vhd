library ieee;
use ieee.std_logic_1164;


entity calc_4bit is
    port(
        clk : in std_logic;
        x : in std_logic_vector(7 downto 0);
        display : out std_logic_vector(7 downto 0)
        );
end calc_4bit;


architecture arch of calc_4bit is

    signal switch_4:  std_logic := '0';
    signal switch_5: std_logic := '0';
    signal switch_6: std_logic := '0';
    signal switch_7: std_logic := '0';
    signal a: std_logic_vector (3 downto 0);
    signal b: std_logic_vector (3 downto 0);
    signal 


    begin






end arch ; -- arch