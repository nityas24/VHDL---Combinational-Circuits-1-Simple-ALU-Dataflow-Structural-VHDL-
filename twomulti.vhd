library ieee;
use ieee.std_logic_1164.all;

--Lab partners: Maryam Hassan, Nitya Sharma--


entity twomulti is

port (

	hex_num1_2 : in std_logic_vector (3 downto 0);
	hex_num0_2 : in std_logic_vector (3 downto 0);
	selec : in std_logic;
	hex_out : out std_logic_vector(3 downto 0)

);

end twomulti;

	
architecture mux2 of twomulti is
	
begin
	
	
	with selec select
	
	hex_out <= hex_num0_2 when '0',
				  hex_num1_2 when '1';
				  

end mux2;

