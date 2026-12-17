library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
entity module is
    Port (
        enwr, enr, clk, rst : in STD_LOGIC;
        data_in  : in STD_LOGIC_VECTOR(3 downto 0);
        data_out : out STD_LOGIC_VECTOR(3 downto 0);
        full, empty : out STD_LOGIC
    );
end module;
architecture Behavioral of module is
    type memory_type is array (0 to 7) of
        STD_LOGIC_VECTOR(3 downto 0);
    signal memory : memory_type;
    signal readptr, writeptr : integer range 0 to 7 := 0;
    signal count : integer range 0 to 8 := 0;
    signal count1 : unsigned(22 downto 0) := (others => '0');
    signal clk1 : std_logic;
begin
    full  <= '1' when count = 8 else '0';
    empty <= '1' when count = 0 else '0';
    -- Clock divider
    process(clk, rst)
    begin
        if rst = '1' then
            count1 <= (others => '0');
        elsif rising_edge(clk) then
            count1 <= count1 + 1;
        end if;
    end process;
    clk1 <= count1(20);
    -- FIFO process
    process(clk1, rst)
        variable do_read  : boolean;
        variable do_write : boolean;
    begin
        if rising_edge(clk1) then
            if rst = '1' then
                readptr  <= 0;
                writeptr <= 0;
                count    <= 0;
                data_out <= "0000";
            else
                do_read := (enr = '1' and count > 0);

                do_write := (
                    enwr = '1' and
                    (count < 8 or do_read)
                );
                if do_write then
                    memory(writeptr) <= data_in;
                    if writeptr = 7 then
                        writeptr <= 0;
                    else
                        writeptr <= writeptr + 1;
                    end if;
                end if;
                if do_read then
                    data_out <= memory(readptr);

                    if readptr = 7 then
                        readptr <= 0;
                    else
                        readptr <= readptr + 1;
                    end if;
                end if;
                if do_write and not do_read then
                    count <= count + 1;
                elsif do_read and not do_write then
                    count <= count - 1;
                end if;
            end if;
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
            enwr     : IN  std_logic;
            enr      : IN  std_logic;
            clk      : IN  std_logic;
            rst      : IN  std_logic;
            data_in  : IN  std_logic_vector(3 downto 0);
            data_out : OUT std_logic_vector(3 downto 0);
            full     : OUT std_logic;
            empty    : OUT std_logic
        );
    END COMPONENT;

    SIGNAL enwr     : std_logic := '0';
    SIGNAL enr      : std_logic := '0';
    SIGNAL clk      : std_logic := '0';
    SIGNAL rst      : std_logic := '0';
    SIGNAL data_in  : std_logic_vector(3 downto 0) := "0000";
    SIGNAL data_out : std_logic_vector(3 downto 0);
    SIGNAL full     : std_logic;
    SIGNAL empty    : std_logic;

    CONSTANT clk_period : time := 10 ns;

BEGIN

    -- Instantiate FIFO
    uut: module PORT MAP (
        enwr     => enwr,
        enr      => enr,
        clk      => clk,
        rst      => rst,
        data_in  => data_in,
        data_out => data_out,
        full     => full,
        empty    => empty
    );

    -- Clock generation
    clk_process: PROCESS
    BEGIN
        clk <= '0';
        WAIT FOR clk_period / 2;
        clk <= '1';
        WAIT FOR clk_period / 2;
    END PROCESS;

    -- Test stimulus
    stim_proc: PROCESS
    BEGIN

        -- Step 1: Reset FIFO
        rst <= '1';
        enwr <= '0';
        enr <= '0';

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        rst <= '0';

        -- Step 2: Write 8 values into FIFO
        enwr <= '1';

        data_in <= "0001";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        data_in <= "0010";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        data_in <= "0011";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        data_in <= "0100";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        data_in <= "0101";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        data_in <= "0110";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        data_in <= "0111";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        data_in <= "1000";
        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;

        -- Stop writing and check full
        enwr <= '0';
        WAIT FOR 1 ns;

        -- Step 3: Read 8 values from FIFO
        enr <= '1';

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 0001

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 0010

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 0011

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 0100

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 0101

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 0110

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 0111

        WAIT UNTIL rising_edge(clk);
        WAIT FOR 1 ns;
        -- Expected data_out = 1000

        -- Stop reading
        enr <= '0';
        WAIT FOR 1 ns;

        -- Simulation completed
        REPORT "FIFO WRITE AND READ TEST COMPLETED"
            SEVERITY note;

        WAIT;
    END PROCESS;

END behavior;
 
net clk loc = p183;
net rst loc = p102;
net enr loc = p101;
net enwr loc = p100;
net data_in(0) loc = p96;
net data_in(1) loc = p95;
net data_in(2) loc = p94;
net data_in(3) loc = p93;

net data_out(0) loc = p175;
net data_out(1) loc = p172;
net data_out(2) loc = p171;
net data_out(3) loc = p168;

net empty loc = p161;
net full loc = p156;

