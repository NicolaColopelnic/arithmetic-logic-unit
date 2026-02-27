library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity logic_unit is
    Port (
        OP : in  STD_LOGIC_VECTOR(2 downto 0);
        X : in  STD_LOGIC_VECTOR(31 downto 0);
        Y : in  STD_LOGIC_VECTOR(31 downto 0);
        RESULT : out STD_LOGIC_VECTOR(31 downto 0)
     );
end logic_unit;

architecture Structural of logic_unit is

    signal s_and, s_or, s_not, s_rol, s_ror : STD_LOGIC_VECTOR(31 downto 0);
    
    signal mux_out : STD_LOGIC_VECTOR(31 downto 0);
    constant ZERO32 : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');

    component and32 port(A,B:in STD_LOGIC_VECTOR(31 downto 0); R:out STD_LOGIC_VECTOR(31 downto 0)); end component;
    component or32  port(A,B:in STD_LOGIC_VECTOR(31 downto 0); R:out STD_LOGIC_VECTOR(31 downto 0)); end component;
    component not32 port(A:in STD_LOGIC_VECTOR(31 downto 0); R:out STD_LOGIC_VECTOR(31 downto 0)); end component;
    component rol32 port(A:in STD_LOGIC_VECTOR(31 downto 0); R:out STD_LOGIC_VECTOR(31 downto 0)); end component;
    component ror32 port(A:in STD_LOGIC_VECTOR(31 downto 0); R:out STD_LOGIC_VECTOR(31 downto 0)); end component;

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

begin

    u_and : and32 port map(A => X, B => Y, R => s_and);
    u_or : or32 port map(A => X, B => Y, R => s_or);
    u_not : not32 port map(A => X, R => s_not);
    u_rol : rol32 port map(A => X, R => s_rol);
    u_ror : ror32 port map(A => X, R => s_ror);

    u_mux : mux
    generic map(N => 32)
    port map(
            IN0 => s_and,
            IN1 => s_or,
            IN2 => s_not,
            IN3 => s_rol,
            IN4 => s_ror,
            IN5 => ZERO32,
            IN6 => ZERO32,
            IN7 => ZERO32,
            SEL => OP,
            RES => mux_out
        );
        
   RESULT <= mux_out;

end Structural;
