
library ieee;
use ieee.std_logic_1164.all;

--Lab partners: Maryam Hassan, Nitya Sharma--

entity two_to_one_multiplexer is
	
	port (
		hex_num1_2				: in std_logic_vector(3 downto 0);
		hex_num0_2   			: in std_logic_vector(3 downto 0);
		selec 					: in std_logic;
		hex_out 				: out std_logic_vector (3 downto 0)
	
	);
	
	end two_to_one_multiplexer;
	

architecture twoTOone of two_to_one_multiplexer IS

	begin
	
		with selec select
	
		hex_out <= hex_num0_2 when '0',
					  hex_num1_2 when '1';
		
					  

	end twoTOone;
			