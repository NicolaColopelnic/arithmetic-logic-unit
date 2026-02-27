library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rol32 is
    Port( A : in STD_LOGIC_VECTOR(31 downto 0);
          R : out STD_LOGIC_VECTOR(31 downto 0) 
          );
end rol32;

architecture rtl of rol32 is
begin
    R <= A(30 downto 0) & A(31);
end rtl;
