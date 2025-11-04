--Lab partners: Maryam Hassan, Nitya Sharma--

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity LogicalStep_Lab2_top is port (
   clkin_50			: in	std_logic;
	pb_n				: in	std_logic_vector(3 downto 0);
 	sw   				: in  std_logic_vector(7 downto 0); -- The switch inputs
   leds				: out std_logic_vector(7 downto 0); -- for displaying the switch content
   seg7_data 		: out std_logic_vector(6 downto 0); -- 7-bit outputs to a 7-segment
	seg7_char1  	: out	std_logic;				    		-- seg7 digit1 selector
	seg7_char2  	: out	std_logic				    		-- seg7 digit2 selector

	
); 
end LogicalStep_Lab2_top;

architecture SimpleCircuit of LogicalStep_Lab2_top is
--
-- Components Used ---
------------------------------------------------------------------- 
  component SevenSegment port (
   hex   		:  in  std_logic_vector(3 downto 0);   -- The 4 bit data to be displayed
   sevenseg 	:  out std_logic_vector(6 downto 0)    -- 7-bit outputs to a 7-segment
   ); 
   end component;
	
	component segment7_mux port (
		clk		: in std_logic := '0';
		DIN2		: in std_logic_vector(6 downto 0);
		DIN1		: in std_logic_vector(6 downto 0);
		DOUT		: out std_logic_vector(6 downto 0);
		DIG2		: out std_logic;
		DIG1		: out std_logic
	
	);
	end component;
	
	component logic_processor port(
		logic_in0				: in std_logic_vector(3 downto 0);
		logic_in1 				: in std_logic_vector(3 downto 0);
		logic_select			: in std_logic_vector(1 downto 0);
		logic_out				: out std_logic_vector(3 downto 0)
	); 
	end component;
	
	component PB_Inverters port(
		pb_n				: in std_logic_vector(3 downto 0);
		pb 				: out std_logic_vector(3 downto 0)
	); 
	end component;
	
	component full_adder_4bit port(
		BUS0_b3				: in	std_logic;
		BUS1_b3				: in	std_logic;
		BUS0_b2   			: in  std_logic; -- The switch inputs
		BUS1_b2				: in std_logic; -- for displaying the switch content
		BUS0_b1 				: in std_logic; -- 7-bit outputs to a 7-segment
		BUS1_b1  			: in	std_logic;				    		-- seg7 digit1 selector
		BUS0_b0  			: in	std_logic;				    		-- seg7 digit2 selector
		BUS1_b0				: in	std_logic;				    		-- seg7 digit2 selector
		--SUM3 					: out std_logic_vector(3 downto 0); -- 7-bit outputs to a 7-segment
		--SUM2 					: out std_logic_vector(3 downto 0); -- 7-bit outputs to a 7-segment
		--SUM1 					: out std_logic_vector(3 downto 0); -- 7-bit outputs to a 7-segment
		--SUM0					: out std_logic_vector(3 downto 0); -- 7-bit outputs to a 7-segment
		CARRY_OUT3			: out std_logic;
		Carry_In          : in std_logic := '0';
		SUM					: out std_logic_vector (3 downto 0)

		
	
	);
	end component;
	
	
	component twomulti port(
	
		hex_num1_2				: in std_logic_vector(3 downto 0);
		hex_num0_2   			: in std_logic_vector(3 downto 0);
		selec 					: in std_logic;
		hex_out 				: out std_logic_vector (3 downto 0)
	
	);
	end component;
	
	
	
-- Create any signals, or temporary variables to be used
--
--  std_logic_vector is a signal which can be used for logic operations such as OR, AND, NOT, XOR
--
	signal seg7_A		: std_logic_vector(6 downto 0);
	signal seg7_B		: std_logic_vector(6 downto 0);
	
	signal hex_A		: std_logic_vector(3 downto 0);
	signal hex_B		: std_logic_vector(3 downto 0);
	
	signal pb 			: std_logic_vector(3 downto 0); 
	
	signal SUM			: std_logic_vector(3 downto 0);
	
	signal C				: std_logic_vector(3 downto 0);
	
	signal CARRY_OUT	: std_logic;
	
	signal select_2to1 : std_logic;
	
	signal operator1   : std_logic_vector(3 downto 0);
	
	signal operator2   : std_logic_vector(3 downto 0);
	
	signal hex_out : std_logic_vector(3 downto 0);

	
	
	
		
	
	
-- Here the circuit begins

begin

	hex_A <= sw(3 downto 0);
	hex_B <= sw(7 downto 4);
	--seg7_data <= seg7_A;
	
	C <= "000" & CARRY_OUT;
	
	
		INST1: SevenSegment port map(operator2, seg7_A);
		
		INST2: SevenSegment port map(operator1, seg7_B);
		
		INST3: segment7_mux port map(clkin_50, seg7_A, seg7_B, seg7_data,seg7_char2, seg7_char1);
		
		INST4: logic_processor port map(hex_B, hex_A, pb(1 downto 0), leds(3 downto 0)); --connections from logic precessor to pb inverters--
		
		INST5: PB_Inverters port map (pb_n, pb);
		
		INST6: full_adder_4bit port map (hex_A(3), hex_B(3), hex_A(2), hex_B(2), hex_A(1),  hex_B(1), hex_A(0), hex_B(0), CARRY_OUT, '0', SUM);
		
		INST7: twomulti port map (hex_B, C, pb_n(2), operator1); 
		
		INST8: twomulti port map (hex_A, SUM, pb_n(2), operator2);
		
 
end SimpleCircuit;

