library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity restoring_division is
    Port (
        CLK : in std_logic;
        RST : in std_logic;
        START : in std_logic;
        X : in std_logic_vector(31 downto 0);
        Y : in std_logic_vector(31 downto 0);
        QUOTIENT : out std_logic_vector(31 downto 0);
        REMAINDER : out std_logic_vector(31 downto 0);
        DONE : out std_logic;
        DIV_BY_ZERO : out std_logic
    );
end restoring_division;

architecture Behavioral of restoring_division is

    type state_type is (IDLE, INIT, COMPUTE, FINISH);
    signal state: state_type := IDLE;

    signal A: unsigned(31 downto 0) := (others => '0');
    signal B: unsigned(31 downto 0) := (others => '0');
    signal Q: unsigned(31 downto 0) := (others => '0');

    signal q_sign: std_logic; 
    signal r_sign: std_logic; 
    signal N: integer range 0 to 32 := 0;

begin

    process (CLK)
        variable A_shifted: unsigned(31 downto 0);
        variable A_temp: unsigned(31 downto 0);
    begin
        if rising_edge(CLK) then
            if RST = '1' then
                state <= IDLE;
                A <= (others => '0');
                B <= (others => '0');
                Q <= (others => '0');
                N <= 0;
                DONE <= '0';
                DIV_BY_ZERO <= '0';
            else
                case state is
                    when IDLE =>
                        DONE <= '0';
                        DIV_BY_ZERO <= '0';
                        if START = '1' then
                            state <= INIT;
                        end if;

                    when INIT =>
                        q_sign <= X(31) xor Y(31);
                        r_sign <= X(31);
                        A <= (others => '0');
                        B <= unsigned(abs(signed(Y)));
                        Q <= unsigned(abs(signed(X)));
                        N <= 0;
                        
                        if unsigned(abs(signed(Y))) = 0 then
                            DIV_BY_ZERO <= '1';
                            DONE <= '1';
                            QUOTIENT  <= (others => '0');
                            REMAINDER <= (others => '0');
                            state <= IDLE;
                        else
                            state <= COMPUTE;
                        end if;

                    when COMPUTE =>
                        A_shifted := A(30 downto 0) & Q(31);
                        A_temp := A_shifted - B;
                        Q <= Q(30 downto 0) & '0';
                        
                        if A_temp(31) = '1' then
                            A <= A_shifted;
                            Q(0) <= '0';
                        else
                            A <= A_temp;
                            Q(0) <= '1';
                        end if;
                        
                        N <= N + 1;
                        
                        if N = 31 then
                            state <= FINISH;
                        end if;

                    when FINISH =>
                        DONE <= '1';
                        
                        if q_sign = '1' then
                            QUOTIENT <= std_logic_vector(-signed(Q));
                        else
                            QUOTIENT <= std_logic_vector(Q);
                        end if;
                        
                        if r_sign = '1' then
                            REMAINDER <= std_logic_vector(-signed(A));
                        else
                            REMAINDER <= std_logic_vector(A);
                        end if;
                        
                        state <= IDLE;

                    when others =>
                        state <= IDLE;

                end case;
            end if;
        end if;
    end process;

end Behavioral;