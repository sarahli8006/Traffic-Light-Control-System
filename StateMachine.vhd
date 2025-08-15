LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

Entity StateMachine IS Port
(
 clk_input, clk_en, reset, HoldReg_EW, HoldReg_NS, blink_sig																			                                      										: IN std_logic;
 NScross_display, red_output_NS, green_output_NS, amber_output_NS, EWcross_display, red_output_EW, green_output_EW, amber_output_EW, NS_reg_clear, EW_reg_clear					: OUT std_logic;
 State_Number																																																						: OUT std_logic_vector(3 downto 0)
 );
END ENTITY;


Architecture SM of StateMachine is
 
TYPE STATE_NAMES IS (S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, S13, S14, S15);   -- list all the STATE_NAMES values

SIGNAL current_state, next_state	:  STATE_NAMES;     	-- signals of type STATE_NAMES

 
BEGIN

Register_Section: PROCESS (clk_input)  -- this process updates with a clock
BEGIN
	IF(rising_edge(clk_input)) THEN
		IF (reset = '1') THEN
			current_state <= S0;
		ELSIF ((reset = '0') AND (clk_en = '1')) THEN
			current_state <= next_state;
		END IF;
	END IF;
END PROCESS;	

Transition_Section: PROCESS (current_state, HoldReg_EW, HoldReg_NS) 
BEGIN
	CASE current_state IS
		WHEN S0 =>
			IF((HoldReg_EW AND NOT(HoldReg_NS)) = '1') THEN
				next_state <= S6;
			ELSE
			next_state <= S1;
		END IF;
		
		WHEN S1 =>
			IF((HoldReg_EW AND NOT(HoldReg_NS)) = '1') THEN
				next_state <= S6;
			ELSE
			next_state <= S2;
		END IF;
		
		WHEN S2 =>
			next_state <= S3;
		WHEN S3 =>
			next_state <= S4;
		WHEN S4 =>
			next_state <= S5;
		WHEN S5 =>
			next_state <= S6;
		WHEN S6 =>
			next_state <= S7;
		WHEN S7 =>
			next_state <= S8;
		WHEN S8 =>
			IF((HoldReg_NS AND NOT(HoldReg_EW)) = '1') THEN
				next_state <= S14;
			ELSE
				next_state <= S9;
		END IF;
		WHEN S9 =>
			IF((HoldReg_NS AND NOT(HoldReg_EW)) = '1') THEN
				next_state <= S14;	
			ELSE
			next_state <= S10;
		END IF;
		WHEN S10 =>
			next_state <= S11;
		WHEN S11 =>
			next_state <= S12;
		WHEN S12 =>
			next_state <= S13;
		WHEN S13 =>
			next_state <= S14;
		WHEN S14 =>
			next_state <= S15;
		WHEN S15 =>
			next_state <= S0;
		WHEN OTHERS =>
			next_state <= S0;
	END CASE;
END PROCESS;

Decoder_Section: PROCESS (current_state) 

BEGIN
     CASE current_state IS
			WHEN S0 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= blink_sig;
				amber_output_NS <= '0';
				red_output_NS   <= '0';
				NScross_display <= '0';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0000";
			
			WHEN S1 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= blink_sig;
				amber_output_NS <= '0';
				red_output_NS   <= '0';
				NScross_display <= '0';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0001";
				
			WHEN S2 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '1';
				amber_output_NS <= '0';
				red_output_NS   <= '0';
				NScross_display <= '1';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0010";
				
		
			WHEN S3 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '1';
				amber_output_NS <= '0';
				red_output_NS   <= '0';
				NScross_display <= '1';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0011";
				
			WHEN S4 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '1';
				amber_output_NS <= '0';
				red_output_NS   <= '0';
				NScross_display <= '1';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0100";
			
			WHEN S5 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '1';
				amber_output_NS <= '0';
				red_output_NS   <= '0';
				NScross_display <= '1';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0101"; 
				
			WHEN S6 =>
				NS_reg_clear <= '1';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '1';
				red_output_NS   <= '0';
				NScross_display <= '0';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0110";
				
			WHEN S7 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '1';
				red_output_NS   <= '0';
				NScross_display <= '0';
				green_output_EW <= '0';
				amber_output_EW <= '0';
				red_output_EW   <= '1';
				EWcross_display <= '0';
				State_Number <= "0111";
			
			WHEN S8 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= blink_sig;
				amber_output_EW <= '0';
				red_output_EW   <= '0';
				EWcross_display <= '0';
				State_Number <= "1000";
				
			WHEN S9 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= blink_sig;
				amber_output_EW <= '0';
				red_output_EW   <= '0';
				EWcross_display <= '0';
				State_Number <= "1001";
			
			WHEN S10 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= '1';
				amber_output_EW <= '0';
				red_output_EW   <= '0';
				EWcross_display <= '1';
				State_Number <= "1010";
				
			WHEN S11 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= '1';
				amber_output_EW <= '0';
				red_output_EW   <= '0';
				EWcross_display <= '1';
				State_Number <= "1011";
				
			WHEN S12 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= '1';
				amber_output_EW <= '0';
				red_output_EW   <= '0';
				EWcross_display <= '1';
				State_Number <= "1100";
				
			WHEN S13 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= '1';
				amber_output_EW <= '0';
				red_output_EW   <= '0';
				EWcross_display <= '1';
				State_Number <= "1101";
				
			WHEN S14 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '1';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= '0';
				amber_output_EW <= '1';
				red_output_EW   <= '0';
				EWcross_display <= '0';
				State_Number <= "1110";
			
			WHEN S15 =>
				NS_reg_clear <= '0';
				EW_reg_clear <= '0';
				green_output_NS <= '0';
				amber_output_NS <= '0';
				red_output_NS   <= '1';
				NScross_display <= '0';
				green_output_EW <= '0';
				amber_output_EW <= '1';
				red_output_EW   <= '0';
				EWcross_display <= '0';
				State_Number <= "1111";
			
	  END CASE;
 END PROCESS;
 
 END ARCHITECTURE SM;
