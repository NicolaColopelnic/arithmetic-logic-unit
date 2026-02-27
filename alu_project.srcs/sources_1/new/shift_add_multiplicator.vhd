library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity shift_add_multiplier is
    Port ( 
        CLK : in  std_logic;
        RST : in  std_logic;
        START : in  std_logic;
        X : in  std_logic_vector(31 downto 0);
        Y : in  std_logic_vector(31 downto 0);
        RESULT : out std_logic_vector(63 downto 0);
        DONE : out std_logic
    );
end shift_add_multiplier;

architecture behavioral of shift_add_multiplier is
    signal A: signed(63 downto 0);
    signal B: signed(63 downto 0);
    signal Q: signed(31 downto 0);
    signal N: integer range 0 to 32;
    signal sign: std_logic;

    
    type state_type is (IDLE, COMPUTE, APPLY_SIGN, FINISH);
    signal state : state_type;
    
begin
    
    process(CLK, RST)
    begin
        if RST = '1' then
            A <= (others => '0');
            B <= (others => '0');
            Q <= (others => '0');
            N <= 0;
            state <= IDLE;
            DONE <= '0';
            
        elsif rising_edge(CLK) then
            case state is
                when IDLE =>
                    DONE <= '0';
                    if START = '1' then
                        sign <= X(31) xor Y(31);
                        A <= (others => '0');
                        B <= resize(abs(signed(X)), 64);
                        Q <= abs(signed(Y));
                        N <= 32;
                        state <= COMPUTE;
                    end if;
                    
                when COMPUTE =>
                    if N = 0 then
                        state <= APPLY_SIGN;
                    else
                        if Q(0) = '1' then
                            A <= A + B;
                        end if;
                        
                        B <= B(62 downto 0) & '0';
                        Q <= '0' & Q(31 downto 1);
                        
                        N <= N - 1;
                    end if;
                    
                when APPLY_SIGN =>
                    if sign = '1' then
                        A <= -A;
                    end if;
                    state <= FINISH;
                    
                when FINISH =>
                    DONE <= '1';
                    RESULT <= std_logic_vector(A);
                    state <= IDLE;
                    
            end case;
        end if;
    end process;
    
end behavioral;