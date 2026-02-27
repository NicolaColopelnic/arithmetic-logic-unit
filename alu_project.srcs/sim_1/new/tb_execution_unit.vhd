library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_execution_unit is
end tb_execution_unit;

architecture TB of tb_execution_unit is

    signal CLK : std_logic := '0';
    signal RST : std_logic := '0';
    signal ARITH_OP : std_logic_vector(2 downto 0) := (others => '0');
    signal LOGIC_OP: std_logic_vector(2 downto 0) := (others => '0');
    signal START_MUL : std_logic := '0';
    signal START_DIV : std_logic := '0';
    signal SEL_RESULT : std_logic_vector(1 downto 0) := "00";
    signal OPERAND1 : std_logic_vector(31 downto 0) := (others => '0');
    signal OPERAND2 : std_logic_vector(31 downto 0) := (others => '0');
    signal RESULT : std_logic_vector(63 downto 0);
    signal FLAGS : std_logic_vector(4 downto 0);
    signal MUL_DONE : std_logic;
    signal DIV_DONE : std_logic;

    constant CLK_PERIOD : time := 10 ns;

    component execution_unit
        Port ( 
            CLK : in std_logic;
            RST : in std_logic;
            ARITH_OP : in STD_LOGIC_VECTOR(2 downto 0);
            LOGIC_OP : in STD_LOGIC_VECTOR(2 downto 0);
            START_MUL : in std_logic;
            START_DIV : in std_logic;
            SEL_RESULT : in STD_LOGIC_VECTOR(1 downto 0);
            OPERAND1 : in STD_LOGIC_VECTOR(31 downto 0);
            OPERAND2 : in STD_LOGIC_VECTOR(31 downto 0);
            RESULT : out STD_LOGIC_VECTOR(63 downto 0);
            FLAGS : out STD_LOGIC_VECTOR(4 downto 0);
            MUL_DONE : out std_logic;
            DIV_DONE : out std_logic
        );
    end component;

begin

    clock_process : process
    begin
        CLK <= '0'; wait for CLK_PERIOD/2;
        CLK <= '1'; wait for CLK_PERIOD/2;
    end process;

    U: execution_unit
        port map(
            CLK => CLK,
            RST => RST,
            ARITH_OP => ARITH_OP,
            LOGIC_OP => LOGIC_OP,
            START_MUL => START_MUL,
            START_DIV => START_DIV,
            SEL_RESULT => SEL_RESULT,
            OPERAND1 => OPERAND1,
            OPERAND2 => OPERAND2,
            RESULT => RESULT,
            FLAGS => FLAGS,
            MUL_DONE => MUL_DONE,
            DIV_DONE => DIV_DONE
        );

    stim: process
    begin
        RST <= '1';
        START_MUL <= '0';
        START_DIV <= '0';
        wait for 3*CLK_PERIOD;
        wait until falling_edge(CLK);
        RST <= '0';

        wait until falling_edge(CLK);
        OPERAND1 <= std_logic_vector(to_signed(5,32));
        OPERAND2 <= std_logic_vector(to_signed(3,32));
        ARITH_OP <= "000";
        LOGIC_OP <= "000";
        SEL_RESULT <= "00";
        wait for 3*CLK_PERIOD;

        wait until falling_edge(CLK);
        OPERAND1 <= std_logic_vector(to_signed(10,32));
        OPERAND2 <= std_logic_vector(to_signed(4,32));
        ARITH_OP <= "001";
        SEL_RESULT <= "00";
        wait for 3*CLK_PERIOD;

        wait until falling_edge(CLK);
        OPERAND1 <= x"FF00FF00";
        OPERAND2 <= x"0F0F0F0F";
        LOGIC_OP <= "000";
        ARITH_OP <= "000";
        SEL_RESULT <= "01";
        wait for 3*CLK_PERIOD;

        wait until falling_edge(CLK);
        OPERAND1 <= std_logic_vector(to_signed(7,32));
        OPERAND2 <= std_logic_vector(to_signed(6,32));
        SEL_RESULT <= "10";

        wait until falling_edge(CLK);
        START_MUL <= '1';
        wait until rising_edge(CLK);
        wait until falling_edge(CLK);
        START_MUL <= '0';

        wait until MUL_DONE = '1';
        wait for 2*CLK_PERIOD;

        wait until falling_edge(CLK);
        OPERAND1 <= std_logic_vector(to_signed(50,32));
        OPERAND2 <= std_logic_vector(to_signed(8,32));
        SEL_RESULT <= "11";

        wait until falling_edge(CLK);
        START_DIV <= '1';
        wait until rising_edge(CLK);
        wait until falling_edge(CLK);
        START_DIV <= '0';

        wait until DIV_DONE = '1';
        wait for 2*CLK_PERIOD;

        wait;
    end process;

end TB;
