library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_control_unit is
end tb_control_unit;

architecture TB of tb_control_unit is

    signal CLK: std_logic := '0';
    signal RST: std_logic := '0';

    signal OPCODE : std_logic_vector(4 downto 0) := (others => '0');
    signal MUL_DONE : std_logic := '0';
    signal DIV_DONE: std_logic := '0';

    signal SEL_RESULT: std_logic_vector(1 downto 0);
    signal START_MUL: std_logic;
    signal START_DIV : std_logic;
    signal ARITH_OP : std_logic_vector(2 downto 0);
    signal LOGIC_OP: std_logic_vector(2 downto 0);
    signal ACC_WE : std_logic;
    signal OP2_WE : std_logic;
    signal FLAGS_WE : std_logic;

    constant CLK_PERIOD : time := 10 ns;

    component control_unit is
        Port (
            CLK : in  STD_LOGIC;
            RST : in  STD_LOGIC;
            OPCODE : in  STD_LOGIC_VECTOR(4 downto 0);
            MUL_DONE : in  STD_LOGIC;
            DIV_DONE : in  STD_LOGIC;
            SEL_RESULT : out STD_LOGIC_VECTOR(1 downto 0);
            START_MUL : out STD_LOGIC;
            START_DIV : out STD_LOGIC;
            ARITH_OP : out STD_LOGIC_VECTOR(2 downto 0);
            LOGIC_OP : out STD_LOGIC_VECTOR(2 downto 0);
            ACC_WE : out STD_LOGIC;
            OP2_WE : out STD_LOGIC;
            FLAGS_WE : out STD_LOGIC
        );
    end component;

begin

    clk_proc : process
    begin
        CLK <= '0'; wait for CLK_PERIOD/2;
        CLK <= '1'; wait for CLK_PERIOD/2;
    end process;

    U: control_unit
        port map(
            CLK => CLK,
            RST => RST,
            OPCODE => OPCODE,
            MUL_DONE => MUL_DONE,
            DIV_DONE => DIV_DONE,
            SEL_RESULT => SEL_RESULT,
            START_MUL => START_MUL,
            START_DIV => START_DIV,
            ARITH_OP => ARITH_OP,
            LOGIC_OP => LOGIC_OP,
            ACC_WE => ACC_WE,
            OP2_WE => OP2_WE,
            FLAGS_WE => FLAGS_WE
        );

    stim: process
    begin
        RST <= '1';
        wait for 3*CLK_PERIOD;
        RST <= '0';
        wait for CLK_PERIOD;

        -- ARITH
        wait until falling_edge(CLK);
        OPCODE <= "00000";
        MUL_DONE <= '0'; DIV_DONE <= '0';
        wait for 2*CLK_PERIOD;

        -- ARITH
        wait until falling_edge(CLK);
        OPCODE <= "00001";
        wait for 2*CLK_PERIOD;

        -- LOGIC
        wait until falling_edge(CLK);
        OPCODE <= "01000";
        wait for 2*CLK_PERIOD;

        -- MUL: enter WAIT_MUL, then pulse MUL_DONE so it exits
        wait until falling_edge(CLK);
        OPCODE <= "10000";
        MUL_DONE <= '0';
        wait for 3*CLK_PERIOD;

        -- pulse done for one clock
        wait until falling_edge(CLK);
        MUL_DONE <= '1';
        wait until falling_edge(CLK);
        MUL_DONE <= '0';
        wait for 2*CLK_PERIOD;

        -- DIV: enter WAIT_DIV, then pulse DIV_DONE so it exits
        wait until falling_edge(CLK);
        OPCODE <= "11000";
        DIV_DONE <= '0';
        wait for 3*CLK_PERIOD;

        wait until falling_edge(CLK);
        DIV_DONE <= '1';
        wait until falling_edge(CLK);
        DIV_DONE <= '0';
        wait for 2*CLK_PERIOD;

        wait;
    end process;

end TB;
