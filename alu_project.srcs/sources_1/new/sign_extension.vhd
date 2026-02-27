library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sign_extension is
    Port (
        X : in  std_logic_vector(31 downto 0);
        Y : out std_logic_vector(63 downto 0)
    );
end sign_extension;

architecture BEHAV of sign_extension is
begin
    Y <= (31 downto 0 => X(31)) & X;
end BEHAV;
