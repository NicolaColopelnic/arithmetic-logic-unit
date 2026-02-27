library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity zero_detector is
    generic (
        N : integer := 64 );
    Port ( X : in  std_logic_vector(N-1 downto 0);
           ZERO : out std_logic
    );
end zero_detector;

architecture BEHAV of zero_detector is
begin
    ZERO <= '1' when X = (X'range => '0') else '0';
end BEHAV;
