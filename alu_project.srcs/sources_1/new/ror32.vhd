library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ror32 is
    Port( A : in STD_LOGIC_VECTOR(31 downto 0);
          R : out STD_LOGIC_VECTOR(31 downto 0)
         );
end ror32;

architecture rtl of ror32 is
begin
    R <= A(0) & A(31 downto 1);
end rtl;
