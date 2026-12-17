LIBRARY ieee; library IEEE;
use IEEE.STD_LOGIC_1164.ALL;		
use IEEE.STD_LOGIC_unsigned.ALL;
use IEEE.STD_LOGIC_arith.ALL;
entity bitalu is
    Port ( a : in  STD_LOGIC_VECTOR (3 downto 0);
           b : in  STD_LOGIC_VECTOR (3 downto 0);
           sel : in  STD_LOGIC_VECTOR (2 downto 0);
           y : out  STD_LOGIC_VECTOR (3 downto 0));
end bitalu;
architecture bitalu_arch of bitalu is
begin
process(a,b,sel)
begin
case sel is
when "000"=> y<=a+b;
when "001"=> y<=a-b;
when "010"=> y<=a and b;
when "011"=> y<=a or b;
when "100"=> y<=a   nand b;
when "101"=> y<=a nor b;
when "110"=> y<=a xor b;
when "111"=> y<=a;
when others=> null;
end case;
end process;
end bitalu_arch;

 






USE ieee.std_logic_1164.ALL; 
ENTITY dddd IS
END dddd; 
ARCHITECTURE behavior OF dddd IS  
    COMPONENT bitalu
    PORT(
         a : IN  std_logic_vector(3 downto 0);
         b : IN  std_logic_vector(3 downto 0);
         sel : IN  std_logic_vector(2 downto 0);
         y : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT; 
   --Inputs
   signal a : std_logic_vector(3 downto 0) := (others => '0');
   signal b : std_logic_vector(3 downto 0) := (others => '0');
   signal sel : std_logic_vector(2 downto 0) := (others => '0');
 	--Outputs
   signal y : std_logic_vector(3 downto 0);

BEGIN
 	-- Instantiate the Unit Under Test (UUT)
   uut: bitalu PORT MAP (
          a => a,
          b => b,
          sel => sel,
          y => y
        );
   -- Clock process definitions
--   <clock>_process :process
--   begin
--		<clock> <= '0';
--		wait for <clock>_period/2;
--		<clock> <= '1';
--		wait for <clock>_period/2;
--   end process;
   -- Stimulus process
   stim_proc: process
   begin		
	a<="1001";
	b<="0101";
	sel<="000";	
      -- hold reset state for 100 ns.
      wait for 100 ns;					
		a<="1001";
	b<="0101";
	sel<="001";	
      -- hold reset state for 100 ns.
      wait for 100 ns;
a<="1001";
	b<="0101";
	sel<="010";	
      -- hold reset state for 100 ns.
      wait for 100 ns;
		a<="1001";
	b<="0101";
	sel<="011";	
      -- hold reset state for 100 ns.
      wait for 100 ns;
		a<="1001";
	b<="0101";
	sel<="100";	
      -- hold reset state for 100 ns.
      wait for 100 ns;
		a<="1001";
	b<="0101";
	sel<="101";	
      -- hold reset state for 100 ns.
      wait for 100 ns;
      a<="1001";
	b<="0101";
	sel<="110";	
      -- hold reset state for 100 ns.
      wait for 100 ns;
	a<="1001";
	b<="0101";
	sel<="111";	
      -- hold reset state for 100 ns.
      wait for 100 ns;
    --  wait for <clock>_period*10;
      -- insert stimulus here 
      wait;
   end process;
END;

 

net a(0) loc=p101;
net a(1) loc=p100;
net a(2) loc=p97;
net a(3) loc=p96;
net b(0) loc=p87;
net b(1) loc=p86;
net b(2) loc=p85;
net b(3) loc=p81;
net sel(0) loc=p78;
net sel(1) loc=p77;
net sel(2) loc=p74;
net y(0) loc=p168;
net y(1) loc=p171;
net y(2) loc=p172;
net y(3) loc=p175;
