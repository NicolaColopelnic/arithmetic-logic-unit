library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity or32 is
    Port ( A, B : in STD_LOGIC_VECTOR(31 downto 0);
           R : out STD_LOGIC_VECTOR(31 downto 0) );
end or32;

architecture rtl of or32 is
begin
    R <= A or B;
end rtl;
