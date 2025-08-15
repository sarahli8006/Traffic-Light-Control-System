
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY LogicalStep_Lab4_top IS
   PORT
	(
    clkin_50	   				 : in	 std_logic;								-- The 50 MHz FPGA Clockinput
	 rst_n			 				 : in	 std_logic;	
	 --sm_clkenn, blink_sigg		 : out std_logic;																		-- The RESET input (ACTIVE LOW)
	 pb_n			    				 : in	 std_logic_vector(3 downto 0);	-- The push-button inputs (ACTIVE LOW)
 	 sw   		             	 : in  std_logic_vector(7 downto 0); 	-- The switch inputs
	 --segment_NS, segment_EW		 : out std_logic_vector(6 downto 0);
	 leds			                : out std_logic_vector(7 downto 0);	-- for displaying the the lab4 project details
	-------------------------------------------------------------
	-- you can add temporary output ports here if you need to debug your design 
	-- or to add internal signals for your simulations
	-------------------------------------------------------------
	
   seg7_data										 	: out std_logic_vector(6 downto 0); -- 7-bit outputs to a 7-segment
	seg7_char1  										: out	std_logic;							-- seg7 digi selectors
	seg7_char2  										: out	std_logic							-- seg7 digi selectors
	);
END LogicalStep_Lab4_top;

ARCHITECTURE SimpleCircuit OF LogicalStep_Lab4_top IS
   component segment7_mux port (
          clk        : in  std_logic := '0';
			 DIN2 		: in  std_logic_vector(6 downto 0);	--bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DIN1 		: in  std_logic_vector(6 downto 0); --bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DOUT			: out	std_logic_vector(6 downto 0);
			 DIG2			: out	std_logic;
			 DIG1			: out	std_logic
   );
   end component;

   component clock_generator port (
			sim_mode			: in  boolean;
			reset				: in  std_logic;
         clkin      		: in  std_logic;
			sm_clken			: out	std_logic;
			blink		  		: out std_logic
  );
   end component;

    component pb_filters port (
			clkin				: in  std_logic;
			rst_n				: in  std_logic;
			rst_n_filtered	: out std_logic;
			pb_n				: in  std_logic_vector (3 downto 0);
			pb_n_filtered	: out	std_logic_vector(3 downto 0)							 
  );
   end component;

	component pb_inverters port (
			rst_n				: in  std_logic;
			rst				: out	std_logic;							 
			pb_n_filtered	: in  std_logic_vector (3 downto 0);
			pb					: out	std_logic_vector(3 downto 0)							 
  );
   end component;
	
component synchronizer port(
		clk					: in std_logic;
		reset					: in std_logic;
		din					: in std_logic;
		dout					: out std_logic
  );
	end component; 
component holding_register port (
		clk					: in std_logic;
		reset					: in std_logic;
		register_clr		: in std_logic;
		din					: in std_logic;
		dout					: out std_logic
  );
  end component;
component StateMachine port (
		clk_input, clk_en, reset, HoldReg_EW, HoldReg_NS, blink_sig																																							: IN std_logic;
		NScross_display, red_output_NS, green_output_NS, amber_output_NS, EWcross_display, red_output_EW, green_output_EW, amber_output_EW, NS_reg_clear, EW_reg_clear		 		: OUT std_logic;
		State_Number																																																				: OUT std_logic_vector(3 downto 0)
  );
  end component;  
----------------------------------------------------------------------------------------------------
	CONSTANT	sim_mode																																		: boolean := FALSE;  -- set to FALSE for LogicalStep board downloads- set to TRUE for SIMULATIONS
	SIGNAL rst, rst_n_filtered, synch_rst																											: std_logic;
	SIGNAL sm_clken, blink_sig																															: std_logic; 
	SIGNAL pb_n_filtered, pb																															: std_logic_vector(3 downto 0);
	SIGNAL EW, NS																																			: std_logic;
	SIGNAL NS_segment, EW_segment                      																						: std_logic_vector(6 downto 0);
	SIGNAL red_NS, amber_NS, green_NS, red_EW, amber_EW, green_EW 																			: std_logic;
	SIGNAL HR_EW, HR_NS, EW_crossdisplay, NS_crossdisplay																						: std_logic;
	SIGNAL NS_register_clear, EW_register_clear																									: std_logic;
BEGIN
----------------------------------------------------------------------------------------------------
NS_segment <= amber_NS & "00" & green_NS & "00" & red_NS;
EW_segment <= amber_EW & "00" & green_EW & "00" & red_EW;
leds(3) <= HR_EW;
--leds(2) <= EW_crossdisplay;
leds(1) <= HR_NS; 
--leds(0) <= NS_crossdisplay;
--sm_clkenn <= sm_clken;
--blink_sigg <= blink_sig;
--segment_NS <= NS_segment;
--segment_EW <= EW_segment;
INST0: pb_filters		   port map (clkin_50, rst_n, rst_n_filtered, pb_n, pb_n_filtered);
INST1: pb_inverters		port map (rst_n_filtered, rst, pb_n_filtered, pb);
INST2: synchronizer     port map (clkin_50, synch_rst, pb(1), EW);	-- the synchronizer is also reset by synch_rst.
INST3: synchronizer     port map (clkin_50, synch_rst, pb(0), NS);	-- the synchronizer is also reset by synch_rst.
INST4: synchronizer     port map (clkin_50, '0', rst, synch_rst);	-- the synchronizer is also reset by synch_rst.
INST5: clock_generator 	port map (sim_mode, synch_rst, clkin_50, sm_clken, blink_sig);
INST6: holding_register port map (clkin_50, synch_rst, EW_register_clear, EW, HR_EW);
INST7: holding_register port map (clkin_50, synch_rst, NS_register_clear, NS, HR_NS);
INST8: StateMachine     port map (clkin_50, sm_clken, synch_rst, HR_EW, HR_NS, blink_sig, leds(0), red_NS, green_NS, amber_NS, leds(2), red_EW, green_EW, amber_EW, NS_register_clear, EW_register_clear, leds(7 downto 4));
INST9: segment7_mux		port map (clkin_50, NS_segment, EW_segment, seg7_data, seg7_char2, seg7_char1);


END SimpleCircuit;
