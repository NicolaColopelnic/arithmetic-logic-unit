library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux is
    generic (
        N : integer := 32
    );
    Port (
        IN0 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN1 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN2 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN3 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN4 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN5 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN6 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN7 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        SEL : in  STD_LOGIC_VECTOR(2 downto 0);
        RES : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end mux;

architecture Behavioral of mux is
begin
    with SEL select
        RES <= IN0 when "000",
               IN1 when "001",
               IN2 when "010",
               IN3 when "011",
               IN4 when "100",
               IN5 when "101",
               IN6 when "110",
               IN7 when others;
end Behavioral;
