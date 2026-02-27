library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and32 is
    Port ( A, B : in STD_LOGIC_VECTOR(31 downto 0);
           R : out STD_LOGIC_VECTOR(31 downto 0) );
end and32;

architecture rtl of and32 is
begin
    R <= A and B;
end rtl;
