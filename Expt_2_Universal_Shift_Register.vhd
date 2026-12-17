
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;
use IEEE.STD_LOGIC_arith. ALL;
entity usr is
    Port ( si,clk,rst : in  STD_LOGIC;
           so : out  STD_LOGIC;
           pi : in  STD_LOGIC_VECTOR (3 downto 0);
           po : out  STD_LOGIC_VECTOR (3 downto 0);
           md : in  STD_LOGIC_VECTOR (1 downto 0));
end usr;
architecture Behavioral of usr is
signal temp : std_logic_vector(3 downto 0);
signal count: std_logic_vector (22 downto 0);
signal clk1: std_logic;
begin
process(clk)
begin
if(clk'event and clk='1') then
count<=Count+'1';
end if;
clk1<= count(20);
end process;
process (clk1,rst)
begin

if(rst='1') then
temp<="0000";
elsif (clk1'event and clk1='1') then
case md is
when "00"=> temp(3)<=si;
temp(2 downto 0)<= temp(3 downto 1);
so<=temp(0);
when "01"=> temp(3)<=si;
temp(2 downto 0)<= temp(3 downto 1);
po<=temp;
when "10"=>po<=pi;
when "11"=>temp<=pi;
temp(2 downto 0)<= temp(3 downto 1);
so<=temp(0);
when others => null;
end case;
end if;
end process;
end Behavioral;





 








LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
ENTITY dddd IS
END dddd; 
ARCHITECTURE behavior OF dddd IS 
    COMPONENT usr
    PORT(
         si : IN  std_logic;
         clk : IN  std_logic;
         rst : IN  std_logic;
         so : OUT  std_logic;
         pi : IN  std_logic_vector(3 downto 0);
         po : OUT  std_logic_vector(3 downto 0);
         md : IN  std_logic_vector(1 downto 0)
        );
    END COMPONENT;
   --Inputs
   signal si : std_logic := '0';
   signal clk : std_logic := '0';
   signal rst : std_logic := '0';
   signal pi : std_logic_vector(3 downto 0) := (others => '0');
   signal md : std_logic_vector(1 downto 0) := (others => '0');

 	--Outputs
   signal so : std_logic;
   signal po : std_logic_vector(3 downto 0);

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 BEGIN 
	-- Instantiate the Unit Under Test (UUT)
   uut: usr PORT MAP (
          si => si,
          clk => clk,
          rst => rst,
          so => so,
          pi => pi,
          po => po,
          md => md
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
    rst<='1';	
      -- hold reset state for 100 ns.
      wait for 100 ns;	
  md<="00"; rst<='0'; si<='1'; wait for 100 ns;	
  md<="01"; si<='1'; wait for 100 ns;	
  -- wait for clk_period*10;	
  md<="10"; pi<="1001"; wait for 20 ns;	
  md<="11"; pi<="1111"; wait for 20 ns;	
  --wait for clk_period*10;
  -- hold reset state for 100 ns.
  wait for 100 ns;	
      wait for clk_period*10;
      -- insert stimulus here
      wait;
   end process;
END;
 

net clk loc=p183;
net rst loc=p102;
net si loc=p101;
net pi(0) loc=p87;
net pi(1) loc=p86;
net pi(2) loc=p85;
net pi(3) loc=p81;
net md(0) loc=p77;
net md(1) loc=p74;
net so loc=p167;
net po(0) loc=p168;
net po(1) loc=p171;
net po(2) loc=p172;
net po(3) loc=p175;










