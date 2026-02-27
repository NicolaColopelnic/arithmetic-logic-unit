library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity arithmetic_logic_unit is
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
end arithmetic_logic_unit;

architecture STRUCT of arithmetic_logic_unit is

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

    component execution_unit is
       Port ( 
        CLK : in std_logic;
        RST : in std_logic;
        ARITH_OP  : in STD_LOGIC_VECTOR(2 downto 0);
        LOGIC_OP  : in STD_LOGIC_VECTOR(2 downto 0);
        START_MUL : in std_logic;
        START_DIV : in std_logic;
        SEL_RESULT: in STD_LOGIC_VECTOR(1 downto 0);
        OPERAND1  : in STD_LOGIC_VECTOR(31 downto 0);
        OPERAND2  : in STD_LOGIC_VECTOR(31 downto 0);
        RESULT : out STD_LOGIC_VECTOR(63 downto 0);
        FLAGS  : out STD_LOGIC_VECTOR(4 downto 0);
        MUL_DONE : out std_logic;
        DIV_DONE : out std_logic
    );
    end component;

    component reg is
        generic(N : integer := 32);
        Port (
            CLK : in std_logic;
            RST : in std_logic;
            WE : in std_logic;
            D : in std_logic_vector(N-1 downto 0);
            Q : out std_logic_vector(N-1 downto 0)
        );
    end component;

    signal acc_s: std_logic_vector(63 downto 0);
    signal op2_s: std_logic_vector(31 downto 0);
    signal flags_s: std_logic_vector(4 downto 0);

    signal sel_result: std_logic_vector(1 downto 0);
    signal start_mul: std_logic;
    signal start_div: std_logic;
    signal arith_op: std_logic_vector(2 downto 0);
    signal logic_op: std_logic_vector(2 downto 0);
    signal acc_we: std_logic;
    signal op2_we: std_logic;
    signal flags_we: std_logic;

    signal exe_result: std_logic_vector(63 downto 0);
    signal exe_flags: std_logic_vector(4 downto 0);
    
    signal exe_mul_done: std_logic;
    signal exe_div_done: std_logic;
    
begin
    
    CU: control_unit
    port map(
        CLK => CLK,
        RST => RST,
        OPCODE => OPCODE,
        MUL_DONE => exe_mul_done,
        DIV_DONE => exe_div_done,
        SEL_RESULT => sel_result,
        START_MUL => start_mul,
        START_DIV => start_div,
        ARITH_OP => arith_op,
        LOGIC_OP => logic_op,
        ACC_WE => acc_we,
        OP2_WE => op2_we,
        FLAGS_WE => flags_we
    );

    ACC_REG : reg
        generic map(N => 64)
        port map(
            CLK => CLK,
            RST => RST,
            WE => acc_we,
            D => exe_result,
            Q => acc_s
        );

    OP2_REG : reg
        generic map(N => 32)
        port map(
            CLK => CLK,
            RST => RST,
            WE => op2_we,
            D => OPERAND2,
            Q => op2_s
        );

    FLAGS_REG : reg
        generic map(N => 5)
        port map(
            CLK => CLK,
            RST => RST,
            WE => flags_we,
            D => exe_flags,
            Q => flags_s
        );

    EU: execution_unit
    port map(
        CLK => CLK,
        RST => RST,
        ARITH_OP => arith_op,
        LOGIC_OP => logic_op,
        START_MUL => start_mul,
        START_DIV => start_div,
        SEL_RESULT => sel_result,
        OPERAND1  => OPERAND1,
        OPERAND2  => op2_s,
        RESULT => exe_result,
        FLAGS => exe_flags,
        MUL_DONE => exe_mul_done,
        DIV_DONE => exe_div_done
    );

    ACC_OUT <= acc_s;
    OP2_OUT <= op2_s;
    FLAGS_OUT <= flags_s;

end STRUCT;
