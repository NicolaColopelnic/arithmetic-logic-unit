library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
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
end control_unit;

architecture FSM of control_unit is

    type state_type is (
        IDLE,
        EXEC_ARITH,
        EXEC_LOGIC,
        WAIT_LOGIC,
        EXEC_MUL,
        WAIT_MUL,
        EXEC_DIV,
        WAIT_DIV
    );

    signal state, next_state : state_type := IDLE;

    signal opcode_high : STD_LOGIC_VECTOR(1 downto 0);
    signal opcode_low  : STD_LOGIC_VECTOR(2 downto 0);

begin

    opcode_high <= OPCODE(4 downto 3);  -- 00 = arith, 01 = logic, 10 = mul, 11 = div
    opcode_low  <= OPCODE(2 downto 0);

    process (CLK, RST)
    begin
        if RST = '1' then
            state <= IDLE;
        elsif rising_edge(CLK) then
            state <= next_state;
        end if;
    end process;

    process (state, opcode_high, opcode_low, MUL_DONE, DIV_DONE)
    begin
        SEL_RESULT <= "00";
        START_MUL <= '0';
        START_DIV <= '0';
        ARITH_OP <= (others => '0');
        LOGIC_OP <= (others => '0');
        ACC_WE <= '0';
        OP2_WE <= '0';
        FLAGS_WE <= '0';

        next_state <= state;

        case state is
            when IDLE =>
                case opcode_high is
                    when "00" =>    -- arithmetic
                        next_state <= EXEC_ARITH;

                    when "01" =>    -- logic
                        next_state <= EXEC_LOGIC;

                    when "10" =>    -- multiplication
                        next_state <= EXEC_MUL;

                    when "11" =>    -- division
                        next_state <= EXEC_DIV;

                    when others =>
                        next_state <= IDLE;
                end case;

            when EXEC_ARITH =>
                SEL_RESULT <= "00";
                ARITH_OP <= opcode_low;
                ACC_WE <= '1';
                OP2_WE <= '1';
                FLAGS_WE <= '1';
                next_state <= IDLE;

            when EXEC_LOGIC =>
                SEL_RESULT <= "01";
                LOGIC_OP <= opcode_low;
                ACC_WE <= '1';
                OP2_WE <= '1';
                FLAGS_WE <= '1';
                next_state <= IDLE;

            when EXEC_MUL =>
                SEL_RESULT <= "10";
                START_MUL <= '1';
                OP2_WE <= '1';
                next_state <= WAIT_MUL;

            when WAIT_MUL =>
                SEL_RESULT <= "10";
                if MUL_DONE = '1' then
                    ACC_WE <= '1';
                    FLAGS_WE <= '1';
                    next_state <= IDLE;
                else
                    next_state <= WAIT_MUL;
                end if;

            when EXEC_DIV =>
                START_DIV <= '1';
                OP2_WE <= '1';
                next_state <= WAIT_DIV;

            when WAIT_DIV =>
                if DIV_DONE = '1' then
                    SEL_RESULT <= "11";
                    ACC_WE <= '1';
                    FLAGS_WE <= '1';
                    next_state <= IDLE;
                else
                    next_state <= WAIT_DIV;
                end if;

            when others =>
                next_state <= IDLE;

        end case;
    end process;

end FSM;
