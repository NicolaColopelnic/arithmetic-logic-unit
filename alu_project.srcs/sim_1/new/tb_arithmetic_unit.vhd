library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_arithmetic_unit is
end tb_arithmetic_unit;

architecture TB of tb_arithmetic_unit is

    signal X: STD_LOGIC_VECTOR(31 downto 0);
    signal Y: STD_LOGIC_VECTOR(31 downto 0);
    signal OP: STD_LOGIC_VECTOR(2 downto 0);
    signal RESULT: STD_LOGIC_VECTOR(31 downto 0);
    signal COUT: STD_LOGIC;
    
    component arithmetic_unit is
    Port(
        X : in  STD_LOGIC_VECTOR(31 downto 0);
        Y : in  STD_LOGIC_VECTOR(31 downto 0);
        OP: in  STD_LOGIC_VECTOR(2 downto 0);
        RESULT : out STD_LOGIC_VECTOR(31 downto 0);
        COUT : out STD_LOGIC
    );
    end component;
    
begin
    U: arithmetic_unit
        port map(
            X => X,
            Y => Y,
            OP => OP,
            RESULT => RESULT,
            COUT => COUT
        );

    stim_process: process
    begin
    
        X  <= (others => '0');
        Y  <= (others => '0');
        OP <= (others => '0');
        wait for 10 ns;

        -- Addition 15 + 5 = 20
        X  <= std_logic_vector(to_signed(15, 32));
        Y  <= std_logic_vector(to_signed(5, 32));
        OP <= "000";
        wait for 20 ns;
        
        -- Addition with carry: 0xFFFFFFFF + 1
        X <= x"FFFFFFFF";
        Y <= x"00000001";
        OP <= "000";
        wait for 20 ns;
        
        -- Subtraction 10 - 12 = -2
        X  <= std_logic_vector(to_signed(10, 32));
        Y  <= std_logic_vector(to_signed(12, 32));
        OP <= "001";
        wait for 20 ns;

        -- Increment 10 => 11
        X  <= std_logic_vector(to_signed(10, 32));
        --Y  <= (others => '0');
        OP <= "010";
        wait for 20 ns;

        -- Decrement 10 => 9 
        X  <= std_logic_vector(to_signed(10, 32));
        OP <= "011";
        wait for 20 ns;

        -- Negation 10 => -10
        X  <= std_logic_vector(to_signed(10, 32));
        OP <= "100";
        wait for 20 ns;

        wait;
    end process;

end TB;
