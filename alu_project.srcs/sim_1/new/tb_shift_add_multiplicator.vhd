library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_shift_add_multiplier is
end tb_shift_add_multiplier;

architecture testbench of tb_shift_add_multiplier is

    component shift_add_multiplier is
        Port (
            CLK : in  std_logic;
            RST : in  std_logic;
            START : in  std_logic;
            X : in  std_logic_vector(31 downto 0);
            Y : in  std_logic_vector(31 downto 0);
            RESULT : out std_logic_vector(63 downto 0);
            DONE : out std_logic
        );
    end component;
    
    constant CLK_PERIOD : time := 10 ns;
    
    signal CLK: std_logic := '0';
    signal RST: std_logic := '0';
    signal START: std_logic := '0';
    signal X: std_logic_vector(31 downto 0) := (others => '0');
    signal Y: std_logic_vector(31 downto 0) := (others => '0');
    signal RESULT: std_logic_vector(63 downto 0);
    signal DONE: std_logic;
        
begin
    
    U: shift_add_multiplier
        port map (
            CLK => CLK,
            RST => RST,
            START => START,
            X => X,
            Y => Y,
            RESULT => RESULT,
            DONE => DONE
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
    
            RST <= '1';
            wait for CLK_PERIOD * 2;
            RST <= '0';
            wait for CLK_PERIOD * 2;
            
            -- 5 * 3 = 15
            X <= std_logic_vector(to_signed(5, 32));
            Y <= std_logic_vector(to_signed(3, 32));
            
            start <= '1';
            wait for CLK_PERIOD;
            start <= '0';
        
            wait until done = '1';
            wait for CLK_PERIOD;

            wait for CLK_PERIOD * 2;
        
            -- 100 * 0 = 0
            X <= std_logic_vector(to_signed(100, 32));
            Y <= std_logic_vector(to_signed(0, 32));
            
            start <= '1';
            wait for CLK_PERIOD;
            start <= '0';
        
            wait until done = '1';
            wait for CLK_PERIOD;

            wait for CLK_PERIOD * 2;
        
            -- 65536 * 65536 = 4,294,967,296
            X <= std_logic_vector(to_signed(65536, 32));
            Y <= std_logic_vector(to_signed(65536, 32));
            
            start <= '1';
            wait for CLK_PERIOD;
            start <= '0';
        
            wait until done = '1';
            wait for CLK_PERIOD;

            wait for CLK_PERIOD * 2;
            
            -- -5 * 2 = -10
            X <= std_logic_vector(to_signed(-5, 32));
            Y <= std_logic_vector(to_signed(2, 32));
            
            start <= '1';
            wait for CLK_PERIOD;
            start <= '0';
        
            wait until done = '1';
            wait for CLK_PERIOD;

            wait for CLK_PERIOD * 2;
            
            -- -5 * -5 = 25
            X <= std_logic_vector(to_signed(-5, 32));
            Y <= std_logic_vector(to_signed(-5, 32));
            
            start <= '1';
            wait for CLK_PERIOD;
            start <= '0';
        
            wait until done = '1';
            wait for CLK_PERIOD;

            wait for CLK_PERIOD * 2;
        

        wait;
    end process;
    
end testbench;