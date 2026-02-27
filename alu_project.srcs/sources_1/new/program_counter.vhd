library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity program_counter is
   Port (
        CLK : in std_logic;
        RST : in std_logic;
        NEXT_INSTR : in std_logic;    
        PREV : in std_logic;    
        PC : out std_logic_vector(5 downto 0)
    );
end program_counter;

architecture Behavioral of program_counter is

    signal pc_reg : unsigned(5 downto 0) := (others => '0');
    
begin

    process(CLK)
begin
    if rising_edge(CLK) then
        if RST = '1' then
            pc_reg <= (others => '0');

        elsif NEXT_INSTR = '1' then
            if pc_reg = 34 then
                pc_reg <= (others => '0');
            else
                pc_reg <= pc_reg + 1;
            end if;

        elsif PREV = '1' then
            if pc_reg = 0 then
                pc_reg <= to_unsigned(34, 6);
            else
                pc_reg <= pc_reg - 1;
            end if;

        end if;
    end if;
end process;


PC <= std_logic_vector(pc_reg);

end Behavioral;

