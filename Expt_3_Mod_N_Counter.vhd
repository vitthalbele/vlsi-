library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;
use IEEE.STD_LOGIC_arith.ALL;
entity mod5 is
    Port ( clk,clr : in  STD_LOGIC;
           q : out  STD_LOGIC_VECTOR (2 downto 0));
end mod5;
architecture Behavioral of mod5 is
signal count: std_logic_vector(2 downto 0);
signal count1: std_logic_vector(22 downto 0);
signal clk1:std_logic;
begin
process(clk)
begin
if rising_edge(clk) then
count1<= count1+1;
END IF;
clk1<= count1(20);
end process;
process (clk1,clr)
begin
if (clr='1') then count<="000"; 
elsif rising_edge(clk1) then
if count="100" then
count<="000";
else count <=Count+'1';
end if;
end if;
q<=count;
end process;
end Behavioral;
 





LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
ENTITY dddd IS
END dddd; 
ARCHITECTURE behavior OF dddd IS 
    COMPONENT mod5
    PORT(
         clk : IN  std_logic;
         clr : IN  std_logic;
         q : OUT  std_logic_vector(2 downto 0)
        );
    END COMPONENT;
   --Inputs
   signal clk : std_logic := '0';
   signal clr : std_logic := '0';
 	--Outputs
   signal q : std_logic_vector(2 downto 0);
   -- Clock period definitions
   constant clk_period : time := 10 ns;
 BEGIN 
	-- Instantiate the Unit Under Test (UUT)
   uut: mod5 PORT MAP (
          clk => clk,
          clr => clr,
          q => q
        );

   -- Clock process definitions
   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process; 
  -- Stimulus process
   stim_proc: process
   begin		
	clr<='1';
      -- hold reset state for 100 ns.
      wait for 100 ns;	
clr<='0';
      -- hold reset state for 100 ns.
      wait for 100 ns;	
      wait for clk_period*10;
      -- insert stimulus here 
      wait;
   end process;
END;


 
net clk loc=p183;
net clr loc=p102;
net q(0) loc=p171;
net q(1) loc=p172;
net q(2) loc=p175;

