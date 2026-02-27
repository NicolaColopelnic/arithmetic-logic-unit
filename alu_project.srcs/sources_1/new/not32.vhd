library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity not32 is
    Port ( A : in STD_LOGIC_VECTOR(31 downto 0);
           R : out STD_LOGIC_VECTOR(31 downto 0) );
end not32;

architecture rtl of not32 is
begin
    R <= not A;
end rtl;
