library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    Port (
        PC : in  std_logic_vector(5 downto 0);
        OPCODE : out std_logic_vector(4 downto 0);
        OP1 : out std_logic_vector(31 downto 0);
        OP2 : out std_logic_vector(31 downto 0)
    );
end instruction_memory;

architecture Behavioral of instruction_memory is

    type rom_t is array(0 to 34) of std_logic_vector(68 downto 0);

    constant ROM : rom_t := (    
    
        -- 0: ADD normal: 5 + 3 = 8
        0 => "00000" & x"00000005" & x"00000003",
        -- RESULT = 0000_0000_0000_0008
        -- FLAGS  = 00000
    
        -- 1: ADD zero result: -5 + 5 = 0
        1 => "00000" & x"FFFFFFFB" & x"00000005",
        -- RESULT = 0000_0000_0000_0000
        -- FLAGS  = 00101
    
        -- 2: ADD carry without signed overflow: 0xFFFFFFFF + 1
        2 => "00000" & x"FFFFFFFF" & x"00000001",
        -- RESULT = 0000_0000_0000_0000
        -- FLAGS  = 00101
    
        -- 3: ADD signed overflow: 0x7FFFFFFF + 1
        3 => "00000" & x"7FFFFFFF" & x"00000001",
        -- RESULT = FFFF_FFFF_8000_0000
        -- FLAGS  = 01010
        
        -- 4: ADD both negative numbers: (-10) + (-20) = -30
        4 => "00000" & x"FFFFFFF6" & x"FFFFFFEC",
        -- RESULT = FFFF_FFFF_FFFF_FFE2
        -- FLAGS  = 00110
    
        -- 5: SUB normal: 20 - 7 = 13
        5 => "00001" & x"00000014" & x"00000007",
        -- RESULT = 0000_0000_0000_000D
        -- FLAGS  = 00100
    
        -- 6: SUB negative result: 5 - 20 = -15
        6 => "00001" & x"00000005" & x"00000014",
        -- RESULT = FFFF_FFFF_FFFF_FFF1
        -- FLAGS  = 00010
    
        -- 7: SUB zero result: 1234 - 1234 = 0
        7 => "00001" & x"000004D2" & x"000004D2",
        -- RESULT = 0000_0000_0000_0000
        -- FLAGS  = 00101
        
        -- 8: SUB both negative numbers: (-20) - (-5) = -15
        8 => "00001" & x"FFFFFFEC" & x"FFFFFFFB",
        -- RESULT = FFFF_FFFF_FFFF_FFF1
        -- FLAGS  = 00010
    
        -- 9: SUB one negative operand: 10 - (-5) = 15
        9 => "00001" & x"0000000A" & x"FFFFFFFB",
        -- RESULT = 0000_0000_0000_000F
        -- FLAGS  = 00000
    
        -- 10: SUB signed overflow: 0x80000000 - 1
        10 => "00001" & x"80000000" & x"00000001",
        -- RESULT = 0000_0000_7FFF_FFFF
        -- FLAGS  = 01100
    
        -- 11: INC normal: 10 + 1 = 11
        11 => "00010" & x"0000000A" & x"00000000",
        -- RESULT = 0000_0000_0000_000B
        -- FLAGS  = 00000
    
        -- 12: INC signed overflow: 0x7FFFFFFF + 1
        12 => "00010" & x"7FFFFFFF" & x"00000000",
        -- RESULT = FFFF_FFFF_8000_0000
        -- FLAGS  = 01010  (OVF + NEG)
        
        -- 13: DEC random value: 123 - 1 = 122
        13 => "00011" & x"0000007B" & x"00000000",
        -- RESULT = 0000_0000_0000_007A
        -- FLAGS  = 00100
    
        -- 14: DEC zero to negative: 0 - 1 = -1
        14 => "00011" & x"00000000" & x"00000000",
        -- RESULT = FFFF_FFFF_FFFF_FFFF
        -- FLAGS  = 00010
    
        -- 15: NEG normal: -(-5) = 5
        15 => "00100" & x"FFFFFFFB" & x"00000000",
        -- RESULT = 0000_0000_0000_0005
        -- FLAGS  = 00000
        
        -- 16: NEG positive number: -(7) = -7
        16 => "00100" & x"00000007" & x"00000000",
        -- RESULT = FFFF_FFFF_FFFF_FFF9
        -- FLAGS  = 00010 (NEG)
    
        -- 17: MUL normal: 6 * 7 = 42
        17 => "10000" & x"00000006" & x"00000007",
        -- RESULT = 0000_0000_0000_002A
        -- FLAGS  = 00000
    
        -- 18: MUL negative: -5 * 2 = -10
        18 => "10000" & x"FFFFFFFB" & x"00000002",
        -- RESULT = FFFF_FFFF_FFFF_FFF6
        -- FLAGS  = 00010
        
        -- 19: MUL both negative numbers: (-6) * (-7) = 42
        19 => "10000" & x"FFFFFFFA" & x"FFFFFFF9",
        -- RESULT = 0000_0000_0000_002A
        -- FLAGS  = 00000
    
        -- 20: DIV normal: 32 / 8 = 4, 0
        20 => "11000" & x"00000020" & x"00000008",
        -- RESULT = 0000_0000_0000_0004
        -- FLAGS  = 00000
        
        -- 21: DIV with positive remainder: 17 / 4 = 4, 1
        21 => "11000" & x"00000011" & x"00000004",
        -- RESULT = 0000_0001_0000_0004
        -- FLAGS  = 00000
        
        -- 22: DIV with negative remainder: (-17) / 5 = -3 remainder -2
        22 => "11000" & x"FFFFFFEF" & x"00000005",
        -- RESULT = FFFF_FFFE_FFFF_FFFD   (R = -2, Q = -3)
        -- FLAGS  = 00010
    
        -- 23: DIV negative quotient and remainder: (-17) / (-4) = 4 remainder -1
        23 => "11000" & x"FFFFFFEF" & x"FFFFFFFC",
        -- RESULT = FFFF_FFFF_0000_0004   (R = -1, Q = 4)
        -- FLAGS  = 00010
        
        -- 24: DIV by zero
        24 => "11000" & x"00000014" & x"00000000",
        -- RESULT = 0000_0000_0000_0000
        -- FLAGS  = 10001

        -- 25: AND zero result: F0F0F0F0 & 0F0F0F0F = 0
        25 => "01000" & x"F0F0F0F0" & x"0F0F0F0F",
        -- RESULT = 0000_0000_0000_0000
        -- FLAGS  = 00001

        -- 26: AND logical: 80000001 & FFFFFFFF = 80000001
        26 => "01000" & x"80000001" & x"FFFFFFFF",
        -- RESULT = 0000_0000_8000_0001
        -- FLAGS  = 00000

        -- 27: OR normal: 12340000 | 00005678 = 12345678
        27 => "01001" & x"12340000" & x"00005678",
        -- RESULT = 0000_0000_1234_5678
        -- FLAGS  = 00000

        -- 28: OR negative: 80000000 | 00000001 = 80000001
        28 => "01001" & x"80000000" & x"00000001",
        -- RESULT = 0000_0000_8000_0001
        -- FLAGS  = 00000

        -- 29: NOT zero input: FFFFFFFF = 00000000
        29 => "01010" & x"FFFFFFFF" & x"00000000",
        -- RESULT = 0000_0000_0000_0000
        -- FLAGS  = 00001

        -- 30: NOT normal: 00000000 = FFFFFFFF
        30 => "01010" & x"00000000" & x"00000000",
        -- RESULT = 0000_0000_FFFF_FFFF
        -- FLAGS  = 00000

        -- 31: ROL normal: ROL(00000001) = 00000002
        31 => "01011" & x"00000001" & x"00000000",
        -- RESULT = 0000_0000_0000_0002
        -- FLAGS  = 00000

        -- 32: ROL logical: ROL(40000000) = 80000000
        32 => "01011" & x"40000000" & x"00000000",
        -- RESULT = 0000_0000_8000_0000
        -- FLAGS  = 00000
        
        -- 33: ROR normal: ROR(00000002) = 00000001
        33 => "01100" & x"00000002" & x"00000000",
        -- RESULT = 0000_0000_0000_0001
        -- FLAGS  = 00000

        -- 34: ROR negative: ROR(00000001) = 80000000
        34 => "01100" & x"00000001" & x"00000000"
        -- RESULT = 0000_0000_8000_0000
        -- FLAGS  = 00000
    );
    signal instr: std_logic_vector(68 downto 0);

begin
    instr <= ROM(to_integer(unsigned(pc)));

    OPCODE <= instr(68 downto 64);
    OP1 <= instr(63 downto 32);
    OP2 <= instr(31 downto 0);

end Behavioral;
