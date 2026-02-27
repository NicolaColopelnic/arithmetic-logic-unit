library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    Port ( X: in STD_LOGIC;
           Y: in STD_LOGIC;
           CIN: in STD_LOGIC;
           SUM: out STD_LOGIC;
           COUT: out STD_LOGIC
         );
end full_adder;

architecture Behavioral of full_adder is

begin

    SUM <= X xor Y xor CIN;
    COUT <= (X and Y) or (X and CIN) or (Y and CIN);

end Behavioral;
