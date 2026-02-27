library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg is
    generic(N : integer := 32);
    Port (
        CLK : in std_logic;
        RST : in std_logic;
        WE : in std_logic;
        D : in std_logic_vector(N-1 downto 0);
        Q : out std_logic_vector(N-1 downto 0)
    );
end reg;

architecture rtl of reg is
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            if RST='1' then
                Q <= (others=>'0');
            elsif WE='1' then
                Q <= D;
            end if;
        end if;
    end process;
end rtl;
