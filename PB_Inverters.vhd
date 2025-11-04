library ieee;
use ieee.std_logic_1164.all;

--Lab partners: Maryam Hassan, Nitya Sharma--

entity PB_Inverters is

	port
	(
		pb_n :  IN std_logic_vector(3 downto 0); --These represent the pushbutton inputs, which are active-low
		pb : OUT std_logic_vector(3 downto 0) -- These represent the inverted inputs of the pushbutton, which are active-high
	);
end PB_Inverters; 

architecture gates of PB_Inverters is 

begin
pb <= not(pb_n); --A NOT gate to invert input

end gates; 
