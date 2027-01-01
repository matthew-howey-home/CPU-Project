
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_textio.all;
use std.textio.all;

entity SUB_Component_Test is
end entity SUB_Component_Test;

-- NOTE: carry in / out means the inverse of borrow in / borrow out
architecture Behavioral of SUB_Component_Test is
    -- Component declaration for the SUB_Component module
    component SUB_Component
        port (
            input_1	: in  std_logic_vector(7 downto 0);
            input_2	: in  std_logic_vector(7 downto 0);
	    carry_in	: in std_logic; -- inverse of borrow in

            output	: out std_logic_vector(7 downto 0);  -- Output
    	    carry_out	: out std_logic  -- inverse of borrow out
        );
    end component SUB_Component;

    -- Signal declarations
    signal input_1_test		: std_logic_vector(7 downto 0);
    signal input_2_test		: std_logic_vector(7 downto 0);
    signal output_test		: std_logic_vector(7 downto 0);
    signal carry_in_test	: std_logic; -- inverse of borrow in
    signal carry_out_test	: std_logic; -- inverse of borrow out

begin
    -- Instantiate the SUB_Component module
    UUT: SUB_Component
        port map (
            input_1	=> input_1_test,
            input_2	=> input_2_test,
	    carry_in	=> carry_in_test, -- inverse of borrow in
            output	=> output_test,
            carry_out	=> carry_out_test -- inverse of borrow out
        );

    -- Stimulus process to apply test vectors
    stimulus_proc: process

    begin
	report "Running Tests for SUB Component";

        -- Test case 1
        input_1_test	<= "11111111";
        input_2_test	<= "11111111";
	carry_in_test	<= '1'; -- no borrow in
        wait for 10 ns;

	report "Running Test case 1";
	assert output_test = "00000000"		report "Test 1: output_test should equal 00000000" severity error;
	assert carry_out_test = '1'		report "Test 1: carry_out_test should equal 1" severity error; -- no borrow out

	-- Test case 2
        input_1_test	<= "11111111";
        input_2_test	<= "00000000";
	carry_in_test	<= '0'; -- borrow in
        wait for 10 ns;

	report "Running Test case 2";
	assert output_test = "11111110"		report "Test 2: output_test should equal 11111110" severity error;
	assert carry_out_test = '1'		report "Test 2: carry_out_test should equal 1" severity error; -- no borrow out

	-- Test case 3
        input_1_test	<= "00000000";
        input_2_test	<= "00000001";
	carry_in_test	<= '1'; -- no borrow in
        wait for 10 ns;

	report "Running Test case 3";
	assert output_test = "11111111"		report "Test 3: output_test should equal 11111111" severity error;
	assert carry_out_test = '0'		report "Test 3: borrow_out_test should equal 1" severity error; -- borrow out

	-- Test case 4
        input_1_test	<= "01110001";
        input_2_test	<= "01011000";
	carry_in_test	<= '0'; -- borrow in
        wait for 10 ns;

	report "Running Test case 4";
	assert output_test = "00011000"		report "Test 4: output_test should equal 00011000" severity error;
	assert carry_out_test = '1'		report "Test 4: carry_out_test should equal 1" severity error; -- no borrow out

	-- Test case 5
        input_1_test	<= "00001100";
        input_2_test	<= "11001001";
	carry_in_test	<= '1'; -- no borrow in
        wait for 10 ns;

	report "Running Test case 5";
	assert output_test = "01000011"		report "Test 5: output_test should equal 01000011" severity error;
	assert carry_out_test = '0'		report "Test 5: carry_out_test should equal 0" severity error; -- borrow out

        -- End the simulation
        wait;
    end process stimulus_proc;

end architecture Behavioral;
