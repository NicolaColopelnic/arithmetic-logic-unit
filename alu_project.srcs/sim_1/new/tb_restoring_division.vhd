library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_restoring_division is
end tb_restoring_division;

architecture testbench of tb_restoring_division is
    component restoring_division is
        Port (
            CLK : in  std_logic;
            RST : in  std_logic;
            START : in  std_logic;
            X : in  std_logic_vector(31 downto 0);
            Y : in  std_logic_vector(31 downto 0);
            QUOTIENT : out std_logic_vector(31 downto 0);
            REMAINDER : out std_logic_vector(31 downto 0);
            DONE : out std_logic;
            DIV_BY_ZERO : out std_logic
        );
    end component;
    
    constant CLK_PERIOD : time := 10 ns;
    
    signal CLK: std_logic := '0';
    signal RST: std_logic := '0';
    signal START: std_logic := '0';
    signal X: std_logic_vector(31 downto 0) := (others => '0');
    signal Y: std_logic_vector(31 downto 0) := (others => '0');
    signal QUOTIENT: std_logic_vector(31 downto 0);
    signal REMAINDER: std_logic_vector(31 downto 0);
    signal DONE: std_logic;
    signal DIV_BY_ZERO: std_logic;
            
begin
    U: restoring_division
        port map (
            CLK => CLK,
            RST => RST,
            START => START,
            X => X,
            Y => Y,
            QUOTIENT => QUOTIENT,
            REMAINDER => REMAINDER,
            DONE => DONE,
            DIV_BY_ZERO => DIV_BY_ZERO
        );
    
    CLK_process : process
    begin
        CLK <= '0';
        wait for CLK_PERIOD/2;
        CLK <= '1';
        wait for CLK_PERIOD/2;
    end process;
    
    stim_process: process
    begin
        
        -- Reset
        RST <= '1';
        wait for CLK_PERIOD * 2;
        RST <= '0';
        wait for CLK_PERIOD * 2;
        
        -- 15 : 3 = 5, 0
        X <= std_logic_vector(to_signed(32, 32));
        Y <= std_logic_vector(to_signed(8, 32));
            
        START <= '1';
        wait for CLK_PERIOD;
        START <= '0';
            
        wait until DONE = '1' or DIV_BY_ZERO = '1';
        wait for CLK_PERIOD;
        
        -- 17 : 3 = 5, 2
        X <= std_logic_vector(to_signed(17, 32));
        Y <= std_logic_vector(to_signed(3, 32));
            
        START <= '1';
        wait for CLK_PERIOD;
        START <= '0';
            
        wait until DONE = '1' or DIV_BY_ZERO = '1';
        wait for CLK_PERIOD;
            
        -- 5 : 10 = 0, 5
        X <= std_logic_vector(to_signed(5, 32));
        Y <= std_logic_vector(to_signed(10, 32));
            
        START <= '1';
        wait for CLK_PERIOD;
        START <= '0';
            
        wait until DONE = '1' or DIV_BY_ZERO = '1';
        wait for CLK_PERIOD;          
        
        -- 10 : -4 = -2, 2
        X <= std_logic_vector(to_signed(10, 32));
        Y <= std_logic_vector(to_signed(-4, 32));
            
        START <= '1';
        wait for CLK_PERIOD;
        START <= '0';
            
        wait until DONE = '1' or DIV_BY_ZERO = '1';
        wait for CLK_PERIOD;
        
         -- -10 : -3 = 3, -1
        X <= std_logic_vector(to_signed(-10, 32));
        Y <= std_logic_vector(to_signed(-3, 32));
            
        START <= '1';
        wait for CLK_PERIOD;
        START <= '0';
            
        wait until DONE = '1' or DIV_BY_ZERO = '1';
        wait for CLK_PERIOD*5;
        
        -- 20 : 0, division by zero flag
        X <= std_logic_vector(to_signed(20, 32));
        Y <= std_logic_vector(to_signed(0, 32));
            
        START <= '1';
        wait for CLK_PERIOD;
        START <= '0';
            
        wait until DONE = '1' or DIV_BY_ZERO = '1';
        wait for CLK_PERIOD;
          
        wait;
    end process;
    
end testbench;