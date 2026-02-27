library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_logic_unit is
end tb_logic_unit;

architecture Behavioral of tb_logic_unit is

component logic_unit
     Port (
          OP : in  STD_LOGIC_VECTOR(2 downto 0);
          X : in  STD_LOGIC_VECTOR(31 downto 0);
          Y : in  STD_LOGIC_VECTOR(31 downto 0);
          RESULT : out STD_LOGIC_VECTOR(31 downto 0)
        );
end component;

    signal CLK: STD_LOGIC := '0';
    signal OP: STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
    signal X: STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal Y: STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal RESULT : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');

    constant CLK_PERIOD : time := 10 ns;

begin

    U: logic_unit
        port map (
            OP => OP,
            X => X,
            Y => Y,
            RESULT => RESULT
        );

    stim_process: process
    begin
        -- AND (OP = 000)
        X <= x"AAAAAAAA";
        Y <= x"0F0F0F0F";
        OP <= "000";
        wait for 10 ns;

        -- OR (OP = 001)
        OP <= "001";
        wait for 10 ns;

        -- NOT (OP = 010)
        OP <= "010";
        wait for 10 ns;

        -- Rotate Left (OP = 011)
        X <= x"80000001";
        OP <= "011";
        wait for 10 ns;

        -- Rotate Right (OP = 100)
        X <= x"80000001";
        OP <= "100";
        wait for 10 ns;

        wait;
    end process;

end Behavioral;
