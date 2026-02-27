library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity zero_extension is
    Port (
        X : in  std_logic_vector(31 downto 0);
        Y : out std_logic_vector(63 downto 0)
    );
end zero_extension;

architecture BEHAV of zero_extension is
begin
    Y <= x"00000000" & X;
end BEHAV;
