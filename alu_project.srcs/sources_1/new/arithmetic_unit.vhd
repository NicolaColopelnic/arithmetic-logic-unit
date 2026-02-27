library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity arithmetic_unit is
    Port(
        X : in  STD_LOGIC_VECTOR(31 downto 0);
        Y : in  STD_LOGIC_VECTOR(31 downto 0);
        OP: in  STD_LOGIC_VECTOR(2 downto 0);
        RESULT : out STD_LOGIC_VECTOR(31 downto 0);
        COUT : out STD_LOGIC
    );
end arithmetic_unit;

architecture STRUCT of arithmetic_unit is

    component ripple_carry_adder
        Port(
            X : in  STD_LOGIC_VECTOR(31 downto 0);
            Y : in  STD_LOGIC_VECTOR(31 downto 0);
            CIN : in  STD_LOGIC;
            SUM : out STD_LOGIC_VECTOR(31 downto 0);
            COUT : out STD_LOGIC
        );
    end component;
    
    component mux
    generic (
        N : integer := 32
    );
    Port (
        IN0 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN1 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN2 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN3 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN4 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN5 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN6 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        IN7 : in  STD_LOGIC_VECTOR(N-1 downto 0);
        SEL : in  STD_LOGIC_VECTOR(2 downto 0);
        RES : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
    end component;
    
    signal X_NEW: STD_LOGIC_VECTOR(31 downto 0);
    signal Y_NEW: STD_LOGIC_VECTOR(31 downto 0);
    signal cin_m: STD_LOGIC_VECTOR(0 downto 0);
    signal not_X: STD_LOGIC_VECTOR(31 downto 0);
    signal not_Y: STD_LOGIC_VECTOR(31 downto 0);
    
    constant ZERO32 : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    constant ONE32  : STD_LOGIC_VECTOR(31 downto 0) := (others => '1');
    
begin
    not_X <= not X;
    not_Y <= not Y;
    
    X_MUX: mux
        generic map(N => 32)
        port map(
            IN0 => X,
            IN1 => X,
            IN2 => X,
            IN3 => X,
            IN4 => not_X,
            IN5 => ZERO32,
            IN6 => ZERO32,
            IN7 => ZERO32,
            SEL => OP,
            RES => X_NEW
        );
    
    Y_MUX: mux
        generic map(N => 32)
        port map(
            IN0 => Y,
            IN1 => not_Y,
            IN2 => ZERO32,
            IN3 => ONE32,
            IN4 => ZERO32,
            IN5 => ZERO32,
            IN6 => ZERO32,
            IN7 => ZERO32,
            SEL => OP,
            RES => Y_NEW
        );

    CIN_MUX: mux
        generic map(N => 1)
        port map(
            IN0 => "0", -- 000: ADD (Cin=0)
            IN1 => "1",  -- 001: SUB (Cin=1)
            IN2 => "1",  -- 010: INC (Cin=1)
            IN3 => "0", -- 011: DEC (Cin=0)
            IN4 => "1",  -- 100: NEG (Cin=1)
            IN5 => "0",
            IN6 => "0",
            IN7 => "0",
            SEL => OP,
            RES => cin_m
        );
            
    U: ripple_carry_adder
        port map(
            X => X_NEW,
            Y => Y_NEW,
            CIN => cin_m(0),
            SUM => RESULT,
            COUT => COUT
        );
        
end STRUCT;