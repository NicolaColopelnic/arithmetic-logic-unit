library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux32 is
    Port (
        IN0 : in  STD_LOGIC_VECTOR(31 downto 0);
        IN1 : in  STD_LOGIC_VECTOR(31 downto 0);
        IN2 : in  STD_LOGIC_VECTOR(31 downto 0);
        IN3 : in  STD_LOGIC_VECTOR(31 downto 0);
        IN4 : in  STD_LOGIC_VECTOR(31 downto 0);
        IN5 : in  STD_LOGIC_VECTOR(31 downto 0);
        IN6 : in  STD_LOGIC_VECTOR(31 downto 0);
        IN7 : in  STD_LOGIC_VECTOR(31 downto 0);
        SEL : in  STD_LOGIC_VECTOR(2 downto 0);
        RES : out STD_LOGIC_VECTOR(31 downto 0)
    );
end mux32;

architecture STRUCT of mux32 is
begin
    process(IN0, IN1, IN2, IN3, IN4, IN5, IN6, IN7, SEL)
    begin
        case SEL is
            when "000" => RES <= IN0;
            when "001" => RES <= IN1;
            when "010" => RES <= IN2;
            when "011" => RES <= IN3;
            when "100" => RES <= IN4;
            when "101" => RES <= IN5;
            when "110" => RES <= IN6;
            when "111" => RES <= IN7;
            when others => RES <= (others => '0');
        end case;
    end process;
end STRUCT;
