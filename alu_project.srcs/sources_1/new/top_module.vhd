library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_module is
    Port (
        CLK : in  std_logic;
        BTN_NEXT : in  std_logic;
        BTN_PREV : in  std_logic;
        BTN_PAGE : in  std_logic;
        RST : in  std_logic;
        CAT : out std_logic_vector(6 downto 0);
        AN : out std_logic_vector(3 downto 0);
        LEDS : out std_logic_vector(4 downto 0)
    );
end top_module;

architecture Structural of top_module is

    signal pc_s: std_logic_vector(5 downto 0);
    signal opcode_s: std_logic_vector(4 downto 0);
    signal op1_s: std_logic_vector(31 downto 0);
    signal op2_s: std_logic_vector(31 downto 0);
    signal acc_out: std_logic_vector(63 downto 0);
    signal op2_out: std_logic_vector(31 downto 0);
    signal flags_out: std_logic_vector(4 downto 0);
    signal step_next: std_logic;
    signal step_prev: std_logic;
    signal page_step: std_logic;
    signal page: std_logic_vector(1 downto 0) := "00";
    signal digit0, digit1, digit2, digit3: std_logic_vector(3 downto 0);

    component debouncer is
        Port (
            clk : in std_logic;
            btn : in std_logic;
            en : out std_logic
        );
    end component;

    component program_counter is
        Port (
            clk : in  std_logic;
            rst : in  std_logic;
            next_instr : in  std_logic;
            prev : in  std_logic;
            pc : out std_logic_vector(5 downto 0)
        );
    end component;

    component instruction_memory is
        Port (
            pc : in  std_logic_vector(5 downto 0);
            opcode : out std_logic_vector(4 downto 0);
            op1 : out std_logic_vector(31 downto 0);
            op2 : out std_logic_vector(31 downto 0)
        );
    end component;

    component arithmetic_logic_unit is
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
    end component;

    component display_7seg is
        Port (
            digit0 : in STD_LOGIC_VECTOR (3 downto 0);
            digit1 : in STD_LOGIC_VECTOR (3 downto 0);
            digit2 : in STD_LOGIC_VECTOR (3 downto 0);
            digit3 : in STD_LOGIC_VECTOR (3 downto 0);
            clk : in STD_LOGIC;
            cat : out STD_LOGIC_VECTOR (6 downto 0);
            an : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

begin

    db_next : debouncer 
        port map(
        clk => clk, 
        btn => btn_next, 
        en => step_next
        );
        
    db_prev : debouncer 
        port map(
        clk => clk, 
        btn => btn_prev, 
        en => step_prev
        );
        
    db_page : debouncer 
    port map(
    clk => clk, 
    btn => btn_page, 
    en => page_step
    );

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                page <= "00";
            elsif page_step = '1' then
                page <= std_logic_vector(unsigned(page) + 1);
            end if;
        end if;
    end process;

    pc_inst : program_counter
        port map(
            clk => clk,
            rst => rst,
            next_instr => step_next,
            prev => step_prev,
            pc => pc_s
        );

    im_inst : instruction_memory
        port map(
            pc => pc_s,
            opcode => opcode_s,
            op1 => op1_s,
            op2 => op2_s
        );

    alu_inst : arithmetic_logic_unit
        port map(
            CLK => clk,
            RST => rst,
            OPCODE => opcode_s,
            OPERAND1 => op1_s,
            OPERAND2 => op2_s,
            ACC_OUT => acc_out,
            OP2_OUT => op2_out,
            FLAGS_OUT => flags_out
        );

    process(page, acc_out)
    begin
        case page is
            when "00" =>
                digit0 <= acc_out( 3 downto  0);
                digit1 <= acc_out( 7 downto  4);
                digit2 <= acc_out(11 downto  8);
                digit3 <= acc_out(15 downto 12);

            when "01" =>
                digit0 <= acc_out(19 downto 16);
                digit1 <= acc_out(23 downto 20);
                digit2 <= acc_out(27 downto 24);
                digit3 <= acc_out(31 downto 28);

            when "10" =>
                digit0 <= acc_out(35 downto 32);
                digit1 <= acc_out(39 downto 36);
                digit2 <= acc_out(43 downto 40);
                digit3 <= acc_out(47 downto 44);

            when others =>
                digit0 <= acc_out(51 downto 48);
                digit1 <= acc_out(55 downto 52);
                digit2 <= acc_out(59 downto 56);
                digit3 <= acc_out(63 downto 60);
        end case;
    end process;


    ssd_inst : display_7seg
        port map(
            digit0 => digit0,
            digit1 => digit1,
            digit2 => digit2,
            digit3 => digit3,
            clk => clk,
            cat => cat,
            an => an
        );

    leds <= flags_out;

end Structural;
