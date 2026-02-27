library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity execution_unit is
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
end execution_unit;

architecture STRUCT of execution_unit is

    component arithmetic_unit
        Port(
            X : in  STD_LOGIC_VECTOR(31 downto 0);             
            Y : in  STD_LOGIC_VECTOR(31 downto 0);
            OP : in  STD_LOGIC_VECTOR(2 downto 0);
            RESULT : out STD_LOGIC_VECTOR(31 downto 0);
            COUT : out STD_LOGIC
        );
    end component;

    component logic_unit
        Port(
            OP : in STD_LOGIC_VECTOR(2 downto 0);
            X : in STD_LOGIC_VECTOR(31 downto 0);
            Y : in STD_LOGIC_VECTOR(31 downto 0);
            RESULT : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component shift_add_multiplier
        Port(
            CLK : in std_logic;
            RST : in std_logic;
            START : in std_logic;
            X : in std_logic_vector(31 downto 0);
            Y : in std_logic_vector(31 downto 0);
            RESULT : out std_logic_vector(63 downto 0);
            DONE : out std_logic
        );
    end component;

    component restoring_division
        Port(
            CLK : in std_logic;
            RST : in std_logic;
            START : in std_logic;
            X,Y : in std_logic_vector(31 downto 0);
            QUOTIENT : out std_logic_vector(31 downto 0);
            REMAINDER: out std_logic_vector(31 downto 0);
            DONE : out std_logic;
            DIV_BY_ZERO : out std_logic
        );
    end component;
    
    component mux
    generic (
        N : integer := 32
    );
    Port (
        IN0 : in STD_LOGIC_VECTOR(N-1 downto 0);
        IN1 : in STD_LOGIC_VECTOR(N-1 downto 0);
        IN2 : in STD_LOGIC_VECTOR(N-1 downto 0);
        IN3 : in STD_LOGIC_VECTOR(N-1 downto 0);
        IN4 : in STD_LOGIC_VECTOR(N-1 downto 0);
        IN5 : in STD_LOGIC_VECTOR(N-1 downto 0);
        IN6 : in STD_LOGIC_VECTOR(N-1 downto 0);
        IN7 : in STD_LOGIC_VECTOR(N-1 downto 0);
        SEL : in STD_LOGIC_VECTOR(2 downto 0);
        RES : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
    end component;
    
    component sign_extension
    Port (
        X : in STD_LOGIC_VECTOR(31 downto 0);
        Y : out STD_LOGIC_VECTOR(63 downto 0)
    );
    end component;

    component zero_extension
    Port (
        X : in STD_LOGIC_VECTOR(31 downto 0);
        Y : out STD_LOGIC_VECTOR(63 downto 0)
    );
    end component;

    component zero_detector
    generic (N : integer := 64);
    Port (
        X : in STD_LOGIC_VECTOR(N-1 downto 0);
        ZERO : out STD_LOGIC
    );
    end component;

    component overflow_detection
    Port (
        OP : in  STD_LOGIC_VECTOR(2 downto 0);
        A : in  STD_LOGIC_VECTOR(31 downto 0);
        B : in  STD_LOGIC_VECTOR(31 downto 0);
        RESULT : in  STD_LOGIC_VECTOR(31 downto 0);
        OVERFLOW : out STD_LOGIC
    );
    end component;

    signal arith_res: STD_LOGIC_VECTOR(31 downto 0);
    signal logic_res: STD_LOGIC_VECTOR(31 downto 0);
    signal mul_res: STD_LOGIC_VECTOR(63 downto 0);
    signal div_q: STD_LOGIC_VECTOR(31 downto 0);
    signal div_r: STD_LOGIC_VECTOR(31 downto 0);

    signal arith_ext: STD_LOGIC_VECTOR(63 downto 0);
    signal logic_ext: STD_LOGIC_VECTOR(63 downto 0);
    signal div_ext: STD_LOGIC_VECTOR(63 downto 0);

    signal zero_flag: STD_LOGIC;
    signal neg_flag: STD_LOGIC;
    signal carry_flag: STD_LOGIC;
    signal ovf_flag: STD_LOGIC;
    signal div0_flag: STD_LOGIC;

    signal result_int: STD_LOGIC_VECTOR(63 downto 0);
    signal s_sel: STD_LOGIC_VECTOR(2 downto 0);

begin

    AU: arithmetic_unit
        port map (
            X => OPERAND1,
            Y => OPERAND2,
            OP => ARITH_OP,
            RESULT => arith_res,
            COUT => carry_flag
        );

    LU: logic_unit
        port map (
            OP => LOGIC_OP,
            X => OPERAND1,
            Y => OPERAND2,
            RESULT => logic_res
        );

    MUL: shift_add_multiplier
        port map (
            CLK => CLK,
            RST => RST,
            START => START_MUL,
            X => OPERAND1,
            Y => OPERAND2,
            RESULT => mul_res,
            DONE => MUL_DONE
        );

    DIV: restoring_division
        port map (
            CLK => CLK,
            RST => RST,
            START => START_DIV,
            X => OPERAND1,
            Y => OPERAND2,
            QUOTIENT => div_q,
            REMAINDER => div_r,
            DONE => DIV_DONE,
            DIV_BY_ZERO => div0_flag
        );

    ARITH: sign_extension
        port map (X => arith_res, Y => arith_ext);

    LOGIC: zero_extension
        port map (X => logic_res, Y => logic_ext);

    div_ext <= div_r & div_q;

    s_sel <= '0' & SEL_RESULT;
    RESULT_MUX: mux
        generic map (N => 64)
        port map (
            IN0 => arith_ext,
            IN1 => logic_ext,
            IN2 => mul_res,
            IN3 => div_ext,
            IN4 => (others => '0'),
            IN5 => (others => '0'),
            IN6 => (others => '0'),
            IN7 => (others => '0'),
            SEL => s_sel,
            RES => result_int
        );

    RESULT <= result_int;
    
    ZERO_DET: zero_detector
        generic map (N => 64)
        port map (X => result_int, ZERO => zero_flag);

    neg_flag <= result_int(63);

    OVF_DET: overflow_detection
        port map (
            OP => ARITH_OP,
            A => OPERAND1,
            B => OPERAND2,
            RESULT => arith_res,
            OVERFLOW => ovf_flag
        );

    FLAGS <= div0_flag & ovf_flag & carry_flag & neg_flag & zero_flag;

end STRUCT;
