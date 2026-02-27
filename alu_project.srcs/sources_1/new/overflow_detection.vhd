library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity overflow_detection is
    Port (
        OP : in  std_logic_vector(2 downto 0);
        A : in  std_logic_vector(31 downto 0);
        B : in  std_logic_vector(31 downto 0);
        RESULT : in  std_logic_vector(31 downto 0);
        OVERFLOW : out std_logic
    );
end overflow_detection;

architecture BEHAV of overflow_detection is
begin
    process(OP, A, B, RESULT)
    begin
        OVERFLOW <= '0';

        case OP is
            when "000" => -- add
                if (A(31) = B(31)) and (RESULT(31) /= A(31)) then
                    OVERFLOW <= '1';
                end if;

            when "001" => -- sub
                if (A(31) /= B(31)) and (RESULT(31) /= A(31)) then
                    OVERFLOW <= '1';
                end if;

            when "010" => -- inc
                if (A(31) = '0') and (RESULT(31) = '1') then
                    OVERFLOW <= '1';
                end if;

            when "011" => -- dec
                if (A(31) = '1') and (RESULT(31) = '0') then
                    OVERFLOW <= '1';
                end if;

            when "100" => -- neg
                if A = x"80000000" then
                    OVERFLOW <= '1';
                end if;

            when others =>
                OVERFLOW <= '0';
        end case;
    end process;
end BEHAV;
