library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_carry_adder is
    Port ( 
        X: in STD_LOGIC_VECTOR(31 downto 0);
        Y: in STD_LOGIC_VECTOR(31 downto 0);
        CIN: in STD_LOGIC;
        SUM: out STD_LOGIC_VECTOR(31 downto 0);
        COUT: out STD_LOGIC
    );
end ripple_carry_adder;

architecture Behavioral of ripple_carry_adder is

signal CARRY : STD_LOGIC_VECTOR(32 downto 0);

component full_adder
    Port ( X: in STD_LOGIC;
           Y: in STD_LOGIC;
           CIN: in STD_LOGIC;
           SUM: out STD_LOGIC;
           COUT: out STD_LOGIC
         );
end component;

begin

    CARRY(0) <= CIN;
    
    adders: for i in 0 to 31 generate
    U: full_adder 
       port map ( X => X(i),
            Y => Y(i),
            CIN => CARRY(i),
            SUM => SUM(i),
            COUT => CARRY(i+1)
       );
    end generate;

    COUT <= CARRY(32);
    
end Behavioral;
