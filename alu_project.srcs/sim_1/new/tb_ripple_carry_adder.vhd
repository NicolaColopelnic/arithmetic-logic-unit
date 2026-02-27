library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ripple_carry_adder is
end tb_ripple_carry_adder;

architecture Behavioral of tb_ripple_carry_adder is

component ripple_carry_adder
    Port ( X: in STD_LOGIC_VECTOR(31 downto 0);
           Y: in STD_LOGIC_VECTOR(31 downto 0);
           CIN: in STD_LOGIC;
           SUM: out STD_LOGIC_VECTOR(31 downto 0);
           COUT: out STD_LOGIC
         );
end component;

signal X, Y, SUM : STD_LOGIC_VECTOR(31 downto 0);
signal CIN, COUT : STD_LOGIC;

begin

    U: ripple_carry_adder
       port map ( X => X,
                  Y => Y,
                  CIN => CIN,
                  SUM => SUM,
                  COUT => COUT
                );
    stim_process: process
    begin
        -- 5 + 3
        X <= STD_LOGIC_VECTOR(to_unsigned(5, 32));
        Y <= STD_LOGIC_VECTOR(to_unsigned(3, 32));
        CIN <= '0';
        wait for 10 ns;
        -- SUM = 8, COUT = 0

        -- 15 + 10
        X <= STD_LOGIC_VECTOR(to_unsigned(15, 32));
        Y <= STD_LOGIC_VECTOR(to_unsigned(10, 32));
        CIN <= '0';
        wait for 10 ns;
        -- SUM = 25, COUT = 0

        -- 0xFFFFFFFF + 1 (Overflow)
        X <= (others => '1');  -- 4294967295
        Y <= STD_LOGIC_VECTOR(to_unsigned(1, 32));
        CIN <= '0';
        wait for 10 ns;
        -- SUM = 0x00000000, COUT = 1

        -- 1000 + 999, CIN = 1
        X <= STD_LOGIC_VECTOR(to_unsigned(1000, 32));
        Y <= STD_LOGIC_VECTOR(to_unsigned(999, 32));
        CIN <= '1';
        wait for 10 ns;
        -- SUM = 2000, COUT = 0

        wait;
    end process;

end Behavioral;
