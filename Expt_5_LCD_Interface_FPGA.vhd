library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
entity module is
    Port (
        rs, en, rw : out STD_LOGIC;
        data       : out STD_LOGIC_VECTOR(7 downto 0);
        clk, rst   : in STD_LOGIC
    );
end module;
architecture Behavioral of module is
    signal clk1 : STD_LOGIC := '0';
    type state_type is (
        s0, s1, s2, s3, s4, s5, s6, s7, s8, s9,
        s10, s11, s12, s13, s14, s15, s16, s17, s18, s19
    );
    signal state : state_type := s0;
    signal count : unsigned(22 downto 0) := (others => '0');
begin
    -- LCD read/write control
    rw <= '0';
    -- Clock divider
    process(clk, rst)
    begin
        if rst = '1' then
            count <= (others => '0');
        elsif rising_edge(clk) then
            count <= count + 1;
        end if;
    end process;
    -- Divided clock output
    clk1 <= count(16);
    -- FSM process
    process(clk1, rst)
    begin
        if rst = '1' then
            data  <= "00000000";
            rs    <= '0';
            en    <= '0';
            state <= s0;
        elsif rising_edge(clk1) then
            case state is
                when s0 =>
                    rs    <= '0';
                    en    <= '1';
                    data  <= "00110000"; -- Function set
                    state <= s1;
                when s1 =>
                    en    <= '0';
                    state <= s2;
                when s2 =>
                    rs    <= '0';
                    en    <= '1';
                    data  <= "00001111"; -- Display and cursor control
                    state <= s3;
                when s3 =>
                    en    <= '0';
                    state <= s4;
                when s4 =>
                    rs    <= '0';
                    en    <= '1';
                    data  <= "00000001"; -- Clear LCD
                    state <= s5;
                when s5 =>
                    en    <= '0';
                    state <= s6;
                when s6 =>
                    rs    <= '0';
                    en    <= '1';
                    data  <= "10000100"; -- Cursor position
                    state <= s7;
                when s7 =>
                    en    <= '0';
                    state <= s8;
                when s8 =>
                    rs    <= '1';
                    en    <= '1';
                    data  <= "01010000"; -- P
                    state <= s9;
                when s9 =>
                    en    <= '0';
                    state <= s10;
                when s10 =>
                    rs    <= '1';
                    en    <= '1';
                    data  <= "01010010"; -- R
                    state <= s11;
                when s11 =>
                    en    <= '0';
                    state <= s12;
                when s12 =>
                    rs    <= '1';
                    en    <= '1';
                    data  <= "01000001"; -- A
                    state <= s13;
                when s13 =>
                    en    <= '0';
                    state <= s14;
                when s14 =>
                    rs    <= '1';
                    en    <= '1';
                    data  <= "01010011"; -- S
                    state <= s15;
                when s15 =>
                    en    <= '0';
                    state <= s16;
                when s16 =>
                    rs    <= '1';
                    en    <= '1';
                    data  <= "01000001"; -- A
                    state <= s17;
                when s17 =>
                    en    <= '0';
                    state <= s18;
                when s18 =>
                    rs    <= '1';
                    en    <= '1';
                    data  <= "01000100"; -- D
                    state <= s19;
                when s19 =>
                    en    <= '0';
                    state <= s0;
                when others =>
                    rs    <= '0';
                    en    <= '0';
                    data  <= "00000000";
                    state <= s0;

            end case;
        end if;
    end process;
end Behavioral;

 



LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
ENTITY test_bench IS
END test_bench;
ARCHITECTURE behavior OF test_bench IS
    COMPONENT module
        PORT (
            rs   : OUT std_logic;
            en   : OUT std_logic;
            rw   : OUT std_logic;
            data : OUT std_logic_vector(7 downto 0);
            clk  : IN  std_logic;
            rst  : IN  std_logic
        );
    END COMPONENT;
    SIGNAL rs   : std_logic;
    SIGNAL en   : std_logic;
    SIGNAL rw   : std_logic;
    SIGNAL data : std_logic_vector(7 downto 0);
    SIGNAL clk  : std_logic := '0';
    SIGNAL rst  : std_logic := '0';
    CONSTANT clk_period : time := 10 ns;
BEGIN
    -- Instantiate LCD controller
    uut: module PORT MAP (
        rs   => rs,
        en   => en,
        rw   => rw,
        data => data,
        clk  => clk,
        rst  => rst
    );
    -- Clock generation
    clk_process: PROCESS
    BEGIN
        clk <= '0';
        WAIT FOR clk_period / 2;
        clk <= '1';
        WAIT FOR clk_period / 2;
    END PROCESS;
    -- Reset and test process
    stim_proc: PROCESS
    BEGIN
        -- Apply reset
        rst <= '1';
        WAIT FOR 20 ns;
        rst <= '0';
        -- Allow FSM to execute all 20 states
        WAIT FOR clk_period * 25;
        -- End simulation
        REPORT "LCD CONTROLLER TEST COMPLETED"
            SEVERITY note;
        WAIT;
    END PROCESS;
END behavior;
 

net clk loc = p183;
net rst loc = p102;
net rs LOC = p57;
net en LOC = p61;
net rw LOC = p58;
net data(0) LOC = p62;
net data(1)_LOC = p63;
net data(2) LOC = p64;
NET data(3__ LOC = p65;
NET data(4) LOC = p67;
NET data(5) LOC = p68;
NET data(6) LOC = p71;
NET data(7) LOC = p72;

