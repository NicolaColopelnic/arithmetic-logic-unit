library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_arith_logic_unit is
end tb_arith_logic_unit;

architecture TB of tb_arith_logic_unit is

    signal CLK : std_logic := '0';
    signal RST : std_logic := '0';
    signal OPCODE : std_logic_vector(4 downto 0) := (others => '0');
    signal OPERAND1 : std_logic_vector(31 downto 0) := (others => '0');
    signal OPERAND2 : std_logic_vector(31 downto 0) := (others => '0');
    signal ACC_OUT : std_logic_vector(63 downto 0);
    signal OP2_OUT: std_logic_vector(31 downto 0);
    signal FLAGS_OUT: std_logic_vector(4 downto 0);

    constant CLK_PERIOD : time := 10 ns;

    component arithmetic_logic_unit
        Port (
            CLK : in  std_logic;
            RST : in  std_logic;
            OPCODE : in  std_logic_vector(4 downto 0);
            OPERAND1 : in  std_logic_vector(31 downto 0);
            OPERAND2 : in  std_logic_vector(31 downto 0);
            ACC_OUT : out std_logic_vector(63 downto 0);
            OP2_OUT : out std_logic_vector(31 downto 0);
            FLAGS_OUT : out std_logic_vector(4 downto 0)
        );
    end component;

begin

    clock_process : process
    begin
        CLK <= '0'; wait for CLK_PERIOD/2;
        CLK <= '1'; wait for CLK_PERIOD/2;
    end process;

    U: arithmetic_logic_unit
        port map(
            CLK => CLK,
            RST => RST,
            OPCODE => OPCODE,
            OPERAND1 => OPERAND1,
            OPERAND2 => OPERAND2,
            ACC_OUT => ACC_OUT,
            OP2_OUT => OP2_OUT,
            FLAGS_OUT => FLAGS_OUT
        );

    stim: process
    begin
        RST <= '1';
        wait for 3*CLK_PERIOD;
        RST <= '0';
        wait for CLK_PERIOD;

        -- ADD: 5 + 3
        OPERAND1 <= std_logic_vector(to_signed(5, 32));
        OPERAND2 <= std_logic_vector(to_signed(3, 32));
        OPCODE <= "00000";
        wait for 10*CLK_PERIOD;

        -- SUB
        OPERAND1 <= std_logic_vector(to_signed(20, 32));
        OPERAND2 <= std_logic_vector(to_signed(7, 32));
        OPCODE <= "00001";
        wait for 10*CLK_PERIOD;

        -- AND
        OPERAND1 <= x"FF00FF00";
        OPERAND2 <= x"0F0F0F0F";
        OPCODE <= "01000";
        wait for 10*CLK_PERIOD;

        -- MUL
        OPERAND1 <= std_logic_vector(to_signed(6, 32));
        OPERAND2 <= std_logic_vector(to_signed(7, 32));
        OPCODE <= "10000";
        wait for 80*CLK_PERIOD;

        -- DIV
        OPERAND1 <= std_logic_vector(to_signed(50, 32));
        OPERAND2 <= std_logic_vector(to_signed(8, 32));
        OPCODE <= "11000";
        wait for 80*CLK_PERIOD;

        wait;
    end process;

end TB;
