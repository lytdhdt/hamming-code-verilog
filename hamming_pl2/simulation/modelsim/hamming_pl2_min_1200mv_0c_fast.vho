-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.0.0 Build 156 04/24/2013 SJ Full Version"

-- DATE "11/02/2025 15:27:37"

-- 
-- Device: Altera EP4CE115F29C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hamming_top IS
    PORT (
	clk : IN std_logic;
	rst_n : IN std_logic;
	serial_data_in : IN std_logic;
	data_in_valid : IN std_logic;
	serial_data_out : OUT std_logic;
	data_out_valid : OUT std_logic;
	error_detected : OUT std_logic
	);
END hamming_top;

-- Design Ports Information
-- serial_data_out	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_out_valid	=>  Location: PIN_AA23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- error_detected	=>  Location: PIN_AE28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst_n	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in_valid	=>  Location: PIN_AD26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- serial_data_in	=>  Location: PIN_AC26,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF hamming_top IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst_n : std_logic;
SIGNAL ww_serial_data_in : std_logic;
SIGNAL ww_data_in_valid : std_logic;
SIGNAL ww_serial_data_out : std_logic;
SIGNAL ww_data_out_valid : std_logic;
SIGNAL ww_error_detected : std_logic;
SIGNAL \rst_n~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \decoder_inst|Selector0~0_combout\ : std_logic;
SIGNAL \encoder_inst|Selector3~0_combout\ : std_logic;
SIGNAL \encoder_inst|parity_bits~1_combout\ : std_logic;
SIGNAL \encoder_inst|hamming_code[1]~feeder_combout\ : std_logic;
SIGNAL \serial_data_out~output_o\ : std_logic;
SIGNAL \data_out_valid~output_o\ : std_logic;
SIGNAL \error_detected~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \data_in_valid~input_o\ : std_logic;
SIGNAL \encoder_inst|Selector2~0_combout\ : std_logic;
SIGNAL \encoder_inst|Selector3~1_combout\ : std_logic;
SIGNAL \rst_n~input_o\ : std_logic;
SIGNAL \rst_n~inputclkctrl_outclk\ : std_logic;
SIGNAL \encoder_inst|Add0~0_combout\ : std_logic;
SIGNAL \encoder_inst|Selector2~1_combout\ : std_logic;
SIGNAL \encoder_inst|Selector5~3_combout\ : std_logic;
SIGNAL \encoder_inst|state.IDLE~q\ : std_logic;
SIGNAL \encoder_inst|Selector4~2_combout\ : std_logic;
SIGNAL \encoder_inst|Selector5~0_combout\ : std_logic;
SIGNAL \encoder_inst|Selector5~1_combout\ : std_logic;
SIGNAL \encoder_inst|Selector8~0_combout\ : std_logic;
SIGNAL \encoder_inst|state.OUTPUT~q\ : std_logic;
SIGNAL \encoder_inst|Selector4~3_combout\ : std_logic;
SIGNAL \encoder_inst|Selector4~4_combout\ : std_logic;
SIGNAL \encoder_inst|Selector5~2_combout\ : std_logic;
SIGNAL \encoder_inst|Selector7~0_combout\ : std_logic;
SIGNAL \encoder_inst|state.CALCULATE~q\ : std_logic;
SIGNAL \encoder_inst|Selector6~0_combout\ : std_logic;
SIGNAL \encoder_inst|Selector6~1_combout\ : std_logic;
SIGNAL \encoder_inst|state.RECEIVE~q\ : std_logic;
SIGNAL \encoder_inst|Selector0~0_combout\ : std_logic;
SIGNAL \encoder_inst|Selector0~1_combout\ : std_logic;
SIGNAL \encoder_inst|code_valid~q\ : std_logic;
SIGNAL \decoder_inst|Selector4~1_combout\ : std_logic;
SIGNAL \decoder_inst|Selector4~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector4~2_combout\ : std_logic;
SIGNAL \decoder_inst|Add0~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector3~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector6~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector6~3_combout\ : std_logic;
SIGNAL \decoder_inst|Selector8~0_combout\ : std_logic;
SIGNAL \decoder_inst|state.CORRECT~q\ : std_logic;
SIGNAL \decoder_inst|Selector9~0_combout\ : std_logic;
SIGNAL \decoder_inst|state.OUTPUT~q\ : std_logic;
SIGNAL \decoder_inst|Selector5~2_combout\ : std_logic;
SIGNAL \decoder_inst|Selector5~3_combout\ : std_logic;
SIGNAL \decoder_inst|Selector6~2_combout\ : std_logic;
SIGNAL \decoder_inst|Selector6~4_combout\ : std_logic;
SIGNAL \decoder_inst|state.IDLE~q\ : std_logic;
SIGNAL \decoder_inst|Selector6~1_combout\ : std_logic;
SIGNAL \decoder_inst|Selector7~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector7~1_combout\ : std_logic;
SIGNAL \decoder_inst|state.RECEIVE~q\ : std_logic;
SIGNAL \serial_data_in~input_o\ : std_logic;
SIGNAL \encoder_inst|info_bits[0]~feeder_combout\ : std_logic;
SIGNAL \encoder_inst|info_bits[3]~0_combout\ : std_logic;
SIGNAL \encoder_inst|info_bits[1]~feeder_combout\ : std_logic;
SIGNAL \encoder_inst|info_bits[2]~feeder_combout\ : std_logic;
SIGNAL \encoder_inst|info_bits[3]~feeder_combout\ : std_logic;
SIGNAL \encoder_inst|parity_bits~0_combout\ : std_logic;
SIGNAL \encoder_inst|parity_bits~2_combout\ : std_logic;
SIGNAL \encoder_inst|Mux0~0_combout\ : std_logic;
SIGNAL \encoder_inst|Mux0~1_combout\ : std_logic;
SIGNAL \encoder_inst|hamming_code[3]~feeder_combout\ : std_logic;
SIGNAL \encoder_inst|Mux0~2_combout\ : std_logic;
SIGNAL \encoder_inst|Mux0~3_combout\ : std_logic;
SIGNAL \encoder_inst|Selector1~0_combout\ : std_logic;
SIGNAL \encoder_inst|Selector1~1_combout\ : std_logic;
SIGNAL \encoder_inst|code_out~q\ : std_logic;
SIGNAL \decoder_inst|received_code[0]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|received_code[6]~0_combout\ : std_logic;
SIGNAL \decoder_inst|received_code[1]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|received_code[2]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|received_code[3]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|received_code[4]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|received_code[5]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|syndrome~0_combout\ : std_logic;
SIGNAL \decoder_inst|syndrome~1_combout\ : std_logic;
SIGNAL \decoder_inst|temp_code~0_combout\ : std_logic;
SIGNAL \decoder_inst|corrected_data[1]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|temp_code~3_combout\ : std_logic;
SIGNAL \decoder_inst|temp_code~1_combout\ : std_logic;
SIGNAL \decoder_inst|corrected_data[2]~feeder_combout\ : std_logic;
SIGNAL \decoder_inst|temp_code~2_combout\ : std_logic;
SIGNAL \decoder_inst|Mux0~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector1~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector1~1_combout\ : std_logic;
SIGNAL \decoder_inst|Selector1~2_combout\ : std_logic;
SIGNAL \decoder_inst|data_out~q\ : std_logic;
SIGNAL \decoder_inst|Selector0~1_combout\ : std_logic;
SIGNAL \decoder_inst|data_valid~q\ : std_logic;
SIGNAL \decoder_inst|syndrome~2_combout\ : std_logic;
SIGNAL \decoder_inst|Selector2~0_combout\ : std_logic;
SIGNAL \decoder_inst|Selector2~1_combout\ : std_logic;
SIGNAL \decoder_inst|error_detected~q\ : std_logic;
SIGNAL \encoder_inst|parity_bits\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \encoder_inst|info_bits\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \encoder_inst|hamming_code\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \encoder_inst|bit_counter\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \decoder_inst|temp_code\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \decoder_inst|syndrome\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \decoder_inst|received_code\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \decoder_inst|corrected_data\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \decoder_inst|bit_counter\ : std_logic_vector(2 DOWNTO 0);

BEGIN

ww_clk <= clk;
ww_rst_n <= rst_n;
ww_serial_data_in <= serial_data_in;
ww_data_in_valid <= data_in_valid;
serial_data_out <= ww_serial_data_out;
data_out_valid <= ww_data_out_valid;
error_detected <= ww_error_detected;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\rst_n~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rst_n~input_o\);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

-- Location: LCCOMB_X107_Y10_N30
\decoder_inst|Selector0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector0~0_combout\ = (\decoder_inst|state.OUTPUT~q\ & (((\decoder_inst|bit_counter\(2)) # (!\decoder_inst|bit_counter\(0))) # (!\decoder_inst|bit_counter\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|bit_counter\(1),
	datab => \decoder_inst|bit_counter\(0),
	datac => \decoder_inst|bit_counter\(2),
	datad => \decoder_inst|state.OUTPUT~q\,
	combout => \decoder_inst|Selector0~0_combout\);

-- Location: LCCOMB_X110_Y10_N26
\encoder_inst|Selector3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector3~0_combout\ = (\encoder_inst|state.OUTPUT~q\) # ((\encoder_inst|state.RECEIVE~q\ & \data_in_valid~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \encoder_inst|state.RECEIVE~q\,
	datac => \data_in_valid~input_o\,
	datad => \encoder_inst|state.OUTPUT~q\,
	combout => \encoder_inst|Selector3~0_combout\);

-- Location: FF_X110_Y10_N13
\encoder_inst|hamming_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|hamming_code[1]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|hamming_code\(1));

-- Location: FF_X110_Y10_N5
\encoder_inst|hamming_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \encoder_inst|info_bits\(2),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|hamming_code\(5));

-- Location: FF_X111_Y10_N25
\encoder_inst|parity_bits[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|parity_bits~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|parity_bits\(1));

-- Location: LCCOMB_X111_Y10_N24
\encoder_inst|parity_bits~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|parity_bits~1_combout\ = \encoder_inst|info_bits\(3) $ (\encoder_inst|info_bits\(2) $ (\encoder_inst|info_bits\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|info_bits\(3),
	datac => \encoder_inst|info_bits\(2),
	datad => \encoder_inst|info_bits\(0),
	combout => \encoder_inst|parity_bits~1_combout\);

-- Location: LCCOMB_X110_Y10_N12
\encoder_inst|hamming_code[1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|hamming_code[1]~feeder_combout\ = \encoder_inst|parity_bits\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \encoder_inst|parity_bits\(1),
	combout => \encoder_inst|hamming_code[1]~feeder_combout\);

-- Location: IOOBUF_X115_Y9_N23
\serial_data_out~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decoder_inst|data_out~q\,
	devoe => ww_devoe,
	o => \serial_data_out~output_o\);

-- Location: IOOBUF_X115_Y10_N9
\data_out_valid~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decoder_inst|data_valid~q\,
	devoe => ww_devoe,
	o => \data_out_valid~output_o\);

-- Location: IOOBUF_X115_Y11_N2
\error_detected~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decoder_inst|error_detected~q\,
	devoe => ww_devoe,
	o => \error_detected~output_o\);

-- Location: IOIBUF_X0_Y36_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G2
\clk~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X115_Y10_N1
\data_in_valid~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in_valid,
	o => \data_in_valid~input_o\);

-- Location: LCCOMB_X110_Y10_N0
\encoder_inst|Selector2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector2~0_combout\ = (!\data_in_valid~input_o\ & \encoder_inst|state.RECEIVE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \data_in_valid~input_o\,
	datad => \encoder_inst|state.RECEIVE~q\,
	combout => \encoder_inst|Selector2~0_combout\);

-- Location: LCCOMB_X110_Y10_N24
\encoder_inst|Selector3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector3~1_combout\ = (\encoder_inst|bit_counter\(1) & ((\encoder_inst|Selector2~0_combout\) # ((\encoder_inst|Selector3~0_combout\ & !\encoder_inst|bit_counter\(0))))) # (!\encoder_inst|bit_counter\(1) & (\encoder_inst|Selector3~0_combout\ 
-- & (\encoder_inst|bit_counter\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|Selector3~0_combout\,
	datab => \encoder_inst|bit_counter\(0),
	datac => \encoder_inst|bit_counter\(1),
	datad => \encoder_inst|Selector2~0_combout\,
	combout => \encoder_inst|Selector3~1_combout\);

-- Location: IOIBUF_X0_Y36_N15
\rst_n~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst_n,
	o => \rst_n~input_o\);

-- Location: CLKCTRL_G4
\rst_n~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rst_n~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rst_n~inputclkctrl_outclk\);

-- Location: FF_X110_Y10_N25
\encoder_inst|bit_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector3~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|bit_counter\(1));

-- Location: LCCOMB_X110_Y10_N4
\encoder_inst|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Add0~0_combout\ = \encoder_inst|bit_counter\(2) $ (((\encoder_inst|bit_counter\(1) & \encoder_inst|bit_counter\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|bit_counter\(2),
	datab => \encoder_inst|bit_counter\(1),
	datad => \encoder_inst|bit_counter\(0),
	combout => \encoder_inst|Add0~0_combout\);

-- Location: LCCOMB_X110_Y10_N22
\encoder_inst|Selector2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector2~1_combout\ = (\encoder_inst|Selector3~0_combout\ & ((\encoder_inst|Add0~0_combout\) # ((\encoder_inst|bit_counter\(2) & \encoder_inst|Selector2~0_combout\)))) # (!\encoder_inst|Selector3~0_combout\ & 
-- (((\encoder_inst|bit_counter\(2) & \encoder_inst|Selector2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|Selector3~0_combout\,
	datab => \encoder_inst|Add0~0_combout\,
	datac => \encoder_inst|bit_counter\(2),
	datad => \encoder_inst|Selector2~0_combout\,
	combout => \encoder_inst|Selector2~1_combout\);

-- Location: FF_X110_Y10_N23
\encoder_inst|bit_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector2~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|bit_counter\(2));

-- Location: LCCOMB_X111_Y10_N12
\encoder_inst|Selector5~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector5~3_combout\ = (!\encoder_inst|Selector5~2_combout\ & ((\data_in_valid~input_o\) # (\encoder_inst|state.IDLE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \data_in_valid~input_o\,
	datac => \encoder_inst|state.IDLE~q\,
	datad => \encoder_inst|Selector5~2_combout\,
	combout => \encoder_inst|Selector5~3_combout\);

-- Location: FF_X111_Y10_N13
\encoder_inst|state.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector5~3_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|state.IDLE~q\);

-- Location: LCCOMB_X111_Y10_N26
\encoder_inst|Selector4~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector4~2_combout\ = (\data_in_valid~input_o\ & !\encoder_inst|state.IDLE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \data_in_valid~input_o\,
	datad => \encoder_inst|state.IDLE~q\,
	combout => \encoder_inst|Selector4~2_combout\);

-- Location: LCCOMB_X111_Y10_N18
\encoder_inst|Selector5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector5~0_combout\ = (\encoder_inst|state.RECEIVE~q\ & (\data_in_valid~input_o\ & (\encoder_inst|bit_counter\(1) & \encoder_inst|bit_counter\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|state.RECEIVE~q\,
	datab => \data_in_valid~input_o\,
	datac => \encoder_inst|bit_counter\(1),
	datad => \encoder_inst|bit_counter\(0),
	combout => \encoder_inst|Selector5~0_combout\);

-- Location: LCCOMB_X111_Y10_N28
\encoder_inst|Selector5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector5~1_combout\ = (!\encoder_inst|state.CALCULATE~q\ & (!\encoder_inst|Selector4~2_combout\ & ((\encoder_inst|bit_counter\(2)) # (!\encoder_inst|Selector5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|state.CALCULATE~q\,
	datab => \encoder_inst|bit_counter\(2),
	datac => \encoder_inst|Selector4~2_combout\,
	datad => \encoder_inst|Selector5~0_combout\,
	combout => \encoder_inst|Selector5~1_combout\);

-- Location: LCCOMB_X111_Y10_N16
\encoder_inst|Selector8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector8~0_combout\ = (!\encoder_inst|Selector5~2_combout\ & ((\encoder_inst|Selector5~1_combout\ & ((\encoder_inst|state.OUTPUT~q\))) # (!\encoder_inst|Selector5~1_combout\ & (\encoder_inst|state.CALCULATE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|state.CALCULATE~q\,
	datab => \encoder_inst|Selector5~2_combout\,
	datac => \encoder_inst|state.OUTPUT~q\,
	datad => \encoder_inst|Selector5~1_combout\,
	combout => \encoder_inst|Selector8~0_combout\);

-- Location: FF_X111_Y10_N17
\encoder_inst|state.OUTPUT\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector8~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|state.OUTPUT~q\);

-- Location: LCCOMB_X110_Y10_N30
\encoder_inst|Selector4~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector4~3_combout\ = (\encoder_inst|bit_counter\(0) & (\encoder_inst|state.RECEIVE~q\ & (!\data_in_valid~input_o\))) # (!\encoder_inst|bit_counter\(0) & ((\encoder_inst|state.OUTPUT~q\) # ((\encoder_inst|state.RECEIVE~q\ & 
-- \data_in_valid~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110101001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|bit_counter\(0),
	datab => \encoder_inst|state.RECEIVE~q\,
	datac => \data_in_valid~input_o\,
	datad => \encoder_inst|state.OUTPUT~q\,
	combout => \encoder_inst|Selector4~3_combout\);

-- Location: LCCOMB_X110_Y10_N20
\encoder_inst|Selector4~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector4~4_combout\ = (\encoder_inst|Selector4~3_combout\) # ((\data_in_valid~input_o\ & !\encoder_inst|state.IDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \data_in_valid~input_o\,
	datac => \encoder_inst|Selector4~3_combout\,
	datad => \encoder_inst|state.IDLE~q\,
	combout => \encoder_inst|Selector4~4_combout\);

-- Location: FF_X110_Y10_N21
\encoder_inst|bit_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector4~4_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|bit_counter\(0));

-- Location: LCCOMB_X111_Y10_N14
\encoder_inst|Selector5~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector5~2_combout\ = (\encoder_inst|state.OUTPUT~q\ & (!\encoder_inst|bit_counter\(0) & (\encoder_inst|bit_counter\(1) & \encoder_inst|bit_counter\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|state.OUTPUT~q\,
	datab => \encoder_inst|bit_counter\(0),
	datac => \encoder_inst|bit_counter\(1),
	datad => \encoder_inst|bit_counter\(2),
	combout => \encoder_inst|Selector5~2_combout\);

-- Location: LCCOMB_X111_Y10_N8
\encoder_inst|Selector7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector7~0_combout\ = (\encoder_inst|Selector5~0_combout\ & (!\encoder_inst|bit_counter\(2) & (!\encoder_inst|Selector5~2_combout\ & !\encoder_inst|Selector5~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|Selector5~0_combout\,
	datab => \encoder_inst|bit_counter\(2),
	datac => \encoder_inst|Selector5~2_combout\,
	datad => \encoder_inst|Selector5~1_combout\,
	combout => \encoder_inst|Selector7~0_combout\);

-- Location: FF_X111_Y10_N9
\encoder_inst|state.CALCULATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector7~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|state.CALCULATE~q\);

-- Location: LCCOMB_X111_Y10_N20
\encoder_inst|Selector6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector6~0_combout\ = (!\encoder_inst|state.CALCULATE~q\ & ((\encoder_inst|bit_counter\(2)) # (!\encoder_inst|Selector5~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \encoder_inst|bit_counter\(2),
	datac => \encoder_inst|state.CALCULATE~q\,
	datad => \encoder_inst|Selector5~0_combout\,
	combout => \encoder_inst|Selector6~0_combout\);

-- Location: LCCOMB_X111_Y10_N22
\encoder_inst|Selector6~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector6~1_combout\ = (!\encoder_inst|Selector5~2_combout\ & (\encoder_inst|Selector6~0_combout\ & ((\encoder_inst|Selector4~2_combout\) # (\encoder_inst|state.RECEIVE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|Selector4~2_combout\,
	datab => \encoder_inst|Selector5~2_combout\,
	datac => \encoder_inst|state.RECEIVE~q\,
	datad => \encoder_inst|Selector6~0_combout\,
	combout => \encoder_inst|Selector6~1_combout\);

-- Location: FF_X111_Y10_N23
\encoder_inst|state.RECEIVE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector6~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|state.RECEIVE~q\);

-- Location: LCCOMB_X110_Y10_N18
\encoder_inst|Selector0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector0~0_combout\ = (\encoder_inst|state.OUTPUT~q\ & (((\encoder_inst|bit_counter\(0)) # (!\encoder_inst|bit_counter\(1))) # (!\encoder_inst|bit_counter\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|bit_counter\(2),
	datab => \encoder_inst|bit_counter\(0),
	datac => \encoder_inst|bit_counter\(1),
	datad => \encoder_inst|state.OUTPUT~q\,
	combout => \encoder_inst|Selector0~0_combout\);

-- Location: LCCOMB_X108_Y10_N28
\encoder_inst|Selector0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector0~1_combout\ = (\encoder_inst|Selector0~0_combout\) # ((\encoder_inst|code_valid~q\ & ((\encoder_inst|state.CALCULATE~q\) # (\encoder_inst|state.RECEIVE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|state.CALCULATE~q\,
	datab => \encoder_inst|state.RECEIVE~q\,
	datac => \encoder_inst|code_valid~q\,
	datad => \encoder_inst|Selector0~0_combout\,
	combout => \encoder_inst|Selector0~1_combout\);

-- Location: FF_X108_Y10_N29
\encoder_inst|code_valid\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector0~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|code_valid~q\);

-- Location: LCCOMB_X108_Y10_N22
\decoder_inst|Selector4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector4~1_combout\ = (\decoder_inst|state.RECEIVE~q\ & !\encoder_inst|code_valid~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \decoder_inst|state.RECEIVE~q\,
	datad => \encoder_inst|code_valid~q\,
	combout => \decoder_inst|Selector4~1_combout\);

-- Location: LCCOMB_X108_Y10_N8
\decoder_inst|Selector4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector4~0_combout\ = (\decoder_inst|state.OUTPUT~q\) # ((\decoder_inst|state.RECEIVE~q\ & \encoder_inst|code_valid~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.RECEIVE~q\,
	datab => \encoder_inst|code_valid~q\,
	datad => \decoder_inst|state.OUTPUT~q\,
	combout => \decoder_inst|Selector4~0_combout\);

-- Location: LCCOMB_X107_Y10_N10
\decoder_inst|Selector4~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector4~2_combout\ = (\decoder_inst|bit_counter\(1) & ((\decoder_inst|Selector4~1_combout\) # ((!\decoder_inst|bit_counter\(0) & \decoder_inst|Selector4~0_combout\)))) # (!\decoder_inst|bit_counter\(1) & (\decoder_inst|bit_counter\(0) & 
-- (\decoder_inst|Selector4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|bit_counter\(0),
	datab => \decoder_inst|Selector4~0_combout\,
	datac => \decoder_inst|bit_counter\(1),
	datad => \decoder_inst|Selector4~1_combout\,
	combout => \decoder_inst|Selector4~2_combout\);

-- Location: FF_X107_Y10_N11
\decoder_inst|bit_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector4~2_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|bit_counter\(1));

-- Location: LCCOMB_X108_Y10_N10
\decoder_inst|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Add0~0_combout\ = \decoder_inst|bit_counter\(2) $ (((\decoder_inst|bit_counter\(0) & \decoder_inst|bit_counter\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \decoder_inst|bit_counter\(0),
	datac => \decoder_inst|bit_counter\(2),
	datad => \decoder_inst|bit_counter\(1),
	combout => \decoder_inst|Add0~0_combout\);

-- Location: LCCOMB_X108_Y10_N30
\decoder_inst|Selector3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector3~0_combout\ = (\decoder_inst|Selector4~0_combout\ & ((\decoder_inst|Add0~0_combout\) # ((\decoder_inst|Selector4~1_combout\ & \decoder_inst|bit_counter\(2))))) # (!\decoder_inst|Selector4~0_combout\ & 
-- (\decoder_inst|Selector4~1_combout\ & (\decoder_inst|bit_counter\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|Selector4~0_combout\,
	datab => \decoder_inst|Selector4~1_combout\,
	datac => \decoder_inst|bit_counter\(2),
	datad => \decoder_inst|Add0~0_combout\,
	combout => \decoder_inst|Selector3~0_combout\);

-- Location: FF_X108_Y10_N31
\decoder_inst|bit_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector3~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|bit_counter\(2));

-- Location: LCCOMB_X108_Y10_N2
\decoder_inst|Selector6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector6~0_combout\ = (\decoder_inst|state.RECEIVE~q\ & (\encoder_inst|code_valid~q\ & (\decoder_inst|bit_counter\(2) & \decoder_inst|bit_counter\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.RECEIVE~q\,
	datab => \encoder_inst|code_valid~q\,
	datac => \decoder_inst|bit_counter\(2),
	datad => \decoder_inst|bit_counter\(1),
	combout => \decoder_inst|Selector6~0_combout\);

-- Location: LCCOMB_X108_Y10_N24
\decoder_inst|Selector6~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector6~3_combout\ = (!\decoder_inst|state.CORRECT~q\ & (!\decoder_inst|Selector6~1_combout\ & ((\decoder_inst|bit_counter\(0)) # (!\decoder_inst|Selector6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.CORRECT~q\,
	datab => \decoder_inst|bit_counter\(0),
	datac => \decoder_inst|Selector6~1_combout\,
	datad => \decoder_inst|Selector6~0_combout\,
	combout => \decoder_inst|Selector6~3_combout\);

-- Location: LCCOMB_X108_Y10_N16
\decoder_inst|Selector8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector8~0_combout\ = (!\decoder_inst|Selector6~2_combout\ & (\decoder_inst|Selector6~0_combout\ & (!\decoder_inst|bit_counter\(0) & !\decoder_inst|Selector6~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|Selector6~2_combout\,
	datab => \decoder_inst|Selector6~0_combout\,
	datac => \decoder_inst|bit_counter\(0),
	datad => \decoder_inst|Selector6~3_combout\,
	combout => \decoder_inst|Selector8~0_combout\);

-- Location: FF_X108_Y10_N17
\decoder_inst|state.CORRECT\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector8~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|state.CORRECT~q\);

-- Location: LCCOMB_X108_Y10_N20
\decoder_inst|Selector9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector9~0_combout\ = (!\decoder_inst|Selector6~2_combout\ & ((\decoder_inst|Selector6~3_combout\ & ((\decoder_inst|state.OUTPUT~q\))) # (!\decoder_inst|Selector6~3_combout\ & (\decoder_inst|state.CORRECT~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|Selector6~2_combout\,
	datab => \decoder_inst|state.CORRECT~q\,
	datac => \decoder_inst|state.OUTPUT~q\,
	datad => \decoder_inst|Selector6~3_combout\,
	combout => \decoder_inst|Selector9~0_combout\);

-- Location: FF_X108_Y10_N21
\decoder_inst|state.OUTPUT\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector9~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|state.OUTPUT~q\);

-- Location: LCCOMB_X107_Y10_N12
\decoder_inst|Selector5~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector5~2_combout\ = (\decoder_inst|bit_counter\(0) & (\decoder_inst|state.RECEIVE~q\ & ((!\encoder_inst|code_valid~q\)))) # (!\decoder_inst|bit_counter\(0) & ((\decoder_inst|state.OUTPUT~q\) # ((\decoder_inst|state.RECEIVE~q\ & 
-- \encoder_inst|code_valid~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|bit_counter\(0),
	datab => \decoder_inst|state.RECEIVE~q\,
	datac => \decoder_inst|state.OUTPUT~q\,
	datad => \encoder_inst|code_valid~q\,
	combout => \decoder_inst|Selector5~2_combout\);

-- Location: LCCOMB_X107_Y10_N6
\decoder_inst|Selector5~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector5~3_combout\ = (\decoder_inst|Selector5~2_combout\) # ((\encoder_inst|code_valid~q\ & !\decoder_inst|state.IDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \encoder_inst|code_valid~q\,
	datac => \decoder_inst|state.IDLE~q\,
	datad => \decoder_inst|Selector5~2_combout\,
	combout => \decoder_inst|Selector5~3_combout\);

-- Location: FF_X107_Y10_N7
\decoder_inst|bit_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector5~3_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|bit_counter\(0));

-- Location: LCCOMB_X108_Y10_N6
\decoder_inst|Selector6~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector6~2_combout\ = (\decoder_inst|state.OUTPUT~q\ & (\decoder_inst|bit_counter\(0) & (!\decoder_inst|bit_counter\(2) & \decoder_inst|bit_counter\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.OUTPUT~q\,
	datab => \decoder_inst|bit_counter\(0),
	datac => \decoder_inst|bit_counter\(2),
	datad => \decoder_inst|bit_counter\(1),
	combout => \decoder_inst|Selector6~2_combout\);

-- Location: LCCOMB_X108_Y10_N14
\decoder_inst|Selector6~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector6~4_combout\ = (!\decoder_inst|Selector6~2_combout\ & ((\encoder_inst|code_valid~q\) # (\decoder_inst|state.IDLE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \encoder_inst|code_valid~q\,
	datac => \decoder_inst|state.IDLE~q\,
	datad => \decoder_inst|Selector6~2_combout\,
	combout => \decoder_inst|Selector6~4_combout\);

-- Location: FF_X108_Y10_N15
\decoder_inst|state.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector6~4_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|state.IDLE~q\);

-- Location: LCCOMB_X108_Y10_N4
\decoder_inst|Selector6~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector6~1_combout\ = (!\decoder_inst|state.IDLE~q\ & \encoder_inst|code_valid~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \decoder_inst|state.IDLE~q\,
	datad => \encoder_inst|code_valid~q\,
	combout => \decoder_inst|Selector6~1_combout\);

-- Location: LCCOMB_X108_Y10_N12
\decoder_inst|Selector7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector7~0_combout\ = (!\decoder_inst|state.CORRECT~q\ & ((\decoder_inst|bit_counter\(0)) # (!\decoder_inst|Selector6~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.CORRECT~q\,
	datac => \decoder_inst|bit_counter\(0),
	datad => \decoder_inst|Selector6~0_combout\,
	combout => \decoder_inst|Selector7~0_combout\);

-- Location: LCCOMB_X108_Y10_N26
\decoder_inst|Selector7~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector7~1_combout\ = (!\decoder_inst|Selector6~2_combout\ & (\decoder_inst|Selector7~0_combout\ & ((\decoder_inst|Selector6~1_combout\) # (\decoder_inst|state.RECEIVE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|Selector6~2_combout\,
	datab => \decoder_inst|Selector6~1_combout\,
	datac => \decoder_inst|state.RECEIVE~q\,
	datad => \decoder_inst|Selector7~0_combout\,
	combout => \decoder_inst|Selector7~1_combout\);

-- Location: FF_X108_Y10_N27
\decoder_inst|state.RECEIVE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector7~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|state.RECEIVE~q\);

-- Location: IOIBUF_X115_Y11_N8
\serial_data_in~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_serial_data_in,
	o => \serial_data_in~input_o\);

-- Location: LCCOMB_X112_Y10_N2
\encoder_inst|info_bits[0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|info_bits[0]~feeder_combout\ = \serial_data_in~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \serial_data_in~input_o\,
	combout => \encoder_inst|info_bits[0]~feeder_combout\);

-- Location: LCCOMB_X112_Y10_N0
\encoder_inst|info_bits[3]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|info_bits[3]~0_combout\ = (\data_in_valid~input_o\ & (!\encoder_inst|state.OUTPUT~q\ & !\encoder_inst|state.CALCULATE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \data_in_valid~input_o\,
	datac => \encoder_inst|state.OUTPUT~q\,
	datad => \encoder_inst|state.CALCULATE~q\,
	combout => \encoder_inst|info_bits[3]~0_combout\);

-- Location: FF_X112_Y10_N3
\encoder_inst|info_bits[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|info_bits[0]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|info_bits[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|info_bits\(0));

-- Location: LCCOMB_X112_Y10_N24
\encoder_inst|info_bits[1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|info_bits[1]~feeder_combout\ = \encoder_inst|info_bits\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \encoder_inst|info_bits\(0),
	combout => \encoder_inst|info_bits[1]~feeder_combout\);

-- Location: FF_X112_Y10_N25
\encoder_inst|info_bits[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|info_bits[1]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|info_bits[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|info_bits\(1));

-- Location: LCCOMB_X112_Y10_N26
\encoder_inst|info_bits[2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|info_bits[2]~feeder_combout\ = \encoder_inst|info_bits\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \encoder_inst|info_bits\(1),
	combout => \encoder_inst|info_bits[2]~feeder_combout\);

-- Location: FF_X112_Y10_N27
\encoder_inst|info_bits[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|info_bits[2]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|info_bits[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|info_bits\(2));

-- Location: LCCOMB_X112_Y10_N12
\encoder_inst|info_bits[3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|info_bits[3]~feeder_combout\ = \encoder_inst|info_bits\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \encoder_inst|info_bits\(2),
	combout => \encoder_inst|info_bits[3]~feeder_combout\);

-- Location: FF_X112_Y10_N13
\encoder_inst|info_bits[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|info_bits[3]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|info_bits[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|info_bits\(3));

-- Location: LCCOMB_X111_Y10_N30
\encoder_inst|parity_bits~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|parity_bits~0_combout\ = \encoder_inst|info_bits\(1) $ (\encoder_inst|info_bits\(3) $ (\encoder_inst|info_bits\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \encoder_inst|info_bits\(1),
	datac => \encoder_inst|info_bits\(3),
	datad => \encoder_inst|info_bits\(0),
	combout => \encoder_inst|parity_bits~0_combout\);

-- Location: FF_X111_Y10_N31
\encoder_inst|parity_bits[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|parity_bits~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|parity_bits\(0));

-- Location: FF_X110_Y10_N15
\encoder_inst|hamming_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \encoder_inst|parity_bits\(0),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|hamming_code\(0));

-- Location: LCCOMB_X111_Y10_N10
\encoder_inst|parity_bits~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|parity_bits~2_combout\ = \encoder_inst|info_bits\(3) $ (\encoder_inst|info_bits\(2) $ (\encoder_inst|info_bits\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|info_bits\(3),
	datac => \encoder_inst|info_bits\(2),
	datad => \encoder_inst|info_bits\(1),
	combout => \encoder_inst|parity_bits~2_combout\);

-- Location: FF_X111_Y10_N11
\encoder_inst|parity_bits[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|parity_bits~2_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|parity_bits\(2));

-- Location: FF_X110_Y10_N11
\encoder_inst|hamming_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \encoder_inst|parity_bits\(2),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|hamming_code\(2));

-- Location: LCCOMB_X110_Y10_N10
\encoder_inst|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Mux0~0_combout\ = (\encoder_inst|bit_counter\(1) & (((\encoder_inst|bit_counter\(0))))) # (!\encoder_inst|bit_counter\(1) & ((\encoder_inst|bit_counter\(0) & (\encoder_inst|hamming_code\(1))) # (!\encoder_inst|bit_counter\(0) & 
-- ((\encoder_inst|hamming_code\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|hamming_code\(1),
	datab => \encoder_inst|bit_counter\(1),
	datac => \encoder_inst|hamming_code\(2),
	datad => \encoder_inst|bit_counter\(0),
	combout => \encoder_inst|Mux0~0_combout\);

-- Location: LCCOMB_X110_Y10_N14
\encoder_inst|Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Mux0~1_combout\ = (\encoder_inst|bit_counter\(1) & ((\encoder_inst|Mux0~0_combout\ & (\encoder_inst|code_out~q\)) # (!\encoder_inst|Mux0~0_combout\ & ((\encoder_inst|hamming_code\(0)))))) # (!\encoder_inst|bit_counter\(1) & 
-- (((\encoder_inst|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|code_out~q\,
	datab => \encoder_inst|bit_counter\(1),
	datac => \encoder_inst|hamming_code\(0),
	datad => \encoder_inst|Mux0~0_combout\,
	combout => \encoder_inst|Mux0~1_combout\);

-- Location: LCCOMB_X110_Y10_N16
\encoder_inst|hamming_code[3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|hamming_code[3]~feeder_combout\ = \encoder_inst|info_bits\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \encoder_inst|info_bits\(0),
	combout => \encoder_inst|hamming_code[3]~feeder_combout\);

-- Location: FF_X110_Y10_N17
\encoder_inst|hamming_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|hamming_code[3]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|hamming_code\(3));

-- Location: FF_X110_Y10_N29
\encoder_inst|hamming_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \encoder_inst|info_bits\(1),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|hamming_code\(4));

-- Location: FF_X110_Y10_N3
\encoder_inst|hamming_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \encoder_inst|info_bits\(3),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \encoder_inst|state.CALCULATE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|hamming_code\(6));

-- Location: LCCOMB_X110_Y10_N2
\encoder_inst|Mux0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Mux0~2_combout\ = (\encoder_inst|bit_counter\(1) & (((\encoder_inst|bit_counter\(0))))) # (!\encoder_inst|bit_counter\(1) & ((\encoder_inst|bit_counter\(0) & (\encoder_inst|hamming_code\(5))) # (!\encoder_inst|bit_counter\(0) & 
-- ((\encoder_inst|hamming_code\(6))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|hamming_code\(5),
	datab => \encoder_inst|bit_counter\(1),
	datac => \encoder_inst|hamming_code\(6),
	datad => \encoder_inst|bit_counter\(0),
	combout => \encoder_inst|Mux0~2_combout\);

-- Location: LCCOMB_X110_Y10_N28
\encoder_inst|Mux0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Mux0~3_combout\ = (\encoder_inst|bit_counter\(1) & ((\encoder_inst|Mux0~2_combout\ & (\encoder_inst|hamming_code\(3))) # (!\encoder_inst|Mux0~2_combout\ & ((\encoder_inst|hamming_code\(4)))))) # (!\encoder_inst|bit_counter\(1) & 
-- (((\encoder_inst|Mux0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|bit_counter\(1),
	datab => \encoder_inst|hamming_code\(3),
	datac => \encoder_inst|hamming_code\(4),
	datad => \encoder_inst|Mux0~2_combout\,
	combout => \encoder_inst|Mux0~3_combout\);

-- Location: LCCOMB_X110_Y10_N6
\encoder_inst|Selector1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector1~0_combout\ = (\encoder_inst|state.OUTPUT~q\ & ((\encoder_inst|bit_counter\(2) & (\encoder_inst|Mux0~1_combout\)) # (!\encoder_inst|bit_counter\(2) & ((\encoder_inst|Mux0~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|bit_counter\(2),
	datab => \encoder_inst|state.OUTPUT~q\,
	datac => \encoder_inst|Mux0~1_combout\,
	datad => \encoder_inst|Mux0~3_combout\,
	combout => \encoder_inst|Selector1~0_combout\);

-- Location: LCCOMB_X110_Y10_N8
\encoder_inst|Selector1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \encoder_inst|Selector1~1_combout\ = (\encoder_inst|Selector1~0_combout\) # ((\encoder_inst|code_out~q\ & ((\encoder_inst|state.CALCULATE~q\) # (\encoder_inst|state.RECEIVE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \encoder_inst|state.CALCULATE~q\,
	datab => \encoder_inst|state.RECEIVE~q\,
	datac => \encoder_inst|code_out~q\,
	datad => \encoder_inst|Selector1~0_combout\,
	combout => \encoder_inst|Selector1~1_combout\);

-- Location: FF_X110_Y10_N9
\encoder_inst|code_out\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \encoder_inst|Selector1~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \encoder_inst|code_out~q\);

-- Location: LCCOMB_X109_Y10_N24
\decoder_inst|received_code[0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|received_code[0]~feeder_combout\ = \encoder_inst|code_out~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \encoder_inst|code_out~q\,
	combout => \decoder_inst|received_code[0]~feeder_combout\);

-- Location: LCCOMB_X109_Y10_N8
\decoder_inst|received_code[6]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|received_code[6]~0_combout\ = (!\decoder_inst|state.CORRECT~q\ & (!\decoder_inst|state.OUTPUT~q\ & \encoder_inst|code_valid~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.CORRECT~q\,
	datab => \decoder_inst|state.OUTPUT~q\,
	datad => \encoder_inst|code_valid~q\,
	combout => \decoder_inst|received_code[6]~0_combout\);

-- Location: FF_X109_Y10_N25
\decoder_inst|received_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|received_code[0]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|received_code[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|received_code\(0));

-- Location: LCCOMB_X109_Y10_N2
\decoder_inst|received_code[1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|received_code[1]~feeder_combout\ = \decoder_inst|received_code\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \decoder_inst|received_code\(0),
	combout => \decoder_inst|received_code[1]~feeder_combout\);

-- Location: FF_X109_Y10_N3
\decoder_inst|received_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|received_code[1]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|received_code[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|received_code\(1));

-- Location: LCCOMB_X109_Y10_N14
\decoder_inst|received_code[2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|received_code[2]~feeder_combout\ = \decoder_inst|received_code\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \decoder_inst|received_code\(1),
	combout => \decoder_inst|received_code[2]~feeder_combout\);

-- Location: FF_X109_Y10_N15
\decoder_inst|received_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|received_code[2]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|received_code[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|received_code\(2));

-- Location: LCCOMB_X109_Y10_N4
\decoder_inst|received_code[3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|received_code[3]~feeder_combout\ = \decoder_inst|received_code\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \decoder_inst|received_code\(2),
	combout => \decoder_inst|received_code[3]~feeder_combout\);

-- Location: FF_X109_Y10_N5
\decoder_inst|received_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|received_code[3]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|received_code[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|received_code\(3));

-- Location: LCCOMB_X109_Y10_N28
\decoder_inst|received_code[4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|received_code[4]~feeder_combout\ = \decoder_inst|received_code\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \decoder_inst|received_code\(3),
	combout => \decoder_inst|received_code[4]~feeder_combout\);

-- Location: FF_X109_Y10_N29
\decoder_inst|received_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|received_code[4]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|received_code[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|received_code\(4));

-- Location: LCCOMB_X109_Y10_N26
\decoder_inst|received_code[5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|received_code[5]~feeder_combout\ = \decoder_inst|received_code\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \decoder_inst|received_code\(4),
	combout => \decoder_inst|received_code[5]~feeder_combout\);

-- Location: FF_X109_Y10_N27
\decoder_inst|received_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|received_code[5]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|received_code[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|received_code\(5));

-- Location: FF_X109_Y10_N9
\decoder_inst|received_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \decoder_inst|received_code\(5),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \decoder_inst|received_code[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|received_code\(6));

-- Location: LCCOMB_X109_Y10_N20
\decoder_inst|syndrome~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|syndrome~0_combout\ = \decoder_inst|received_code\(4) $ (\decoder_inst|received_code\(2) $ (\decoder_inst|received_code\(5) $ (\decoder_inst|received_code\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|received_code\(4),
	datab => \decoder_inst|received_code\(2),
	datac => \decoder_inst|received_code\(5),
	datad => \decoder_inst|received_code\(6),
	combout => \decoder_inst|syndrome~0_combout\);

-- Location: FF_X109_Y10_N21
\decoder_inst|syndrome[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|syndrome~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|syndrome\(2));

-- Location: LCCOMB_X109_Y10_N10
\decoder_inst|syndrome~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|syndrome~1_combout\ = \decoder_inst|received_code\(1) $ (\decoder_inst|received_code\(3) $ (\decoder_inst|received_code\(5) $ (\decoder_inst|received_code\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|received_code\(1),
	datab => \decoder_inst|received_code\(3),
	datac => \decoder_inst|received_code\(5),
	datad => \decoder_inst|received_code\(6),
	combout => \decoder_inst|syndrome~1_combout\);

-- Location: FF_X109_Y10_N11
\decoder_inst|syndrome[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|syndrome~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|syndrome\(1));

-- Location: LCCOMB_X109_Y10_N18
\decoder_inst|temp_code~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|temp_code~0_combout\ = \decoder_inst|received_code\(4) $ (((\decoder_inst|syndrome\(0) & (\decoder_inst|syndrome\(2) & !\decoder_inst|syndrome\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|syndrome\(0),
	datab => \decoder_inst|syndrome\(2),
	datac => \decoder_inst|syndrome\(1),
	datad => \decoder_inst|received_code\(4),
	combout => \decoder_inst|temp_code~0_combout\);

-- Location: FF_X109_Y10_N19
\decoder_inst|temp_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|temp_code~0_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|temp_code\(4));

-- Location: LCCOMB_X107_Y10_N16
\decoder_inst|corrected_data[1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|corrected_data[1]~feeder_combout\ = \decoder_inst|temp_code\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \decoder_inst|temp_code\(4),
	combout => \decoder_inst|corrected_data[1]~feeder_combout\);

-- Location: FF_X107_Y10_N17
\decoder_inst|corrected_data[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|corrected_data[1]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|corrected_data\(1));

-- Location: LCCOMB_X109_Y10_N22
\decoder_inst|temp_code~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|temp_code~3_combout\ = \decoder_inst|received_code\(3) $ (((\decoder_inst|syndrome\(0) & (!\decoder_inst|syndrome\(2) & \decoder_inst|syndrome\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|syndrome\(0),
	datab => \decoder_inst|syndrome\(2),
	datac => \decoder_inst|received_code\(3),
	datad => \decoder_inst|syndrome\(1),
	combout => \decoder_inst|temp_code~3_combout\);

-- Location: FF_X109_Y10_N23
\decoder_inst|temp_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|temp_code~3_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|temp_code\(3));

-- Location: FF_X107_Y10_N3
\decoder_inst|corrected_data[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \decoder_inst|temp_code\(3),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|corrected_data\(0));

-- Location: LCCOMB_X109_Y10_N30
\decoder_inst|temp_code~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|temp_code~1_combout\ = \decoder_inst|received_code\(5) $ (((!\decoder_inst|syndrome\(0) & (\decoder_inst|syndrome\(2) & \decoder_inst|syndrome\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|syndrome\(0),
	datab => \decoder_inst|syndrome\(2),
	datac => \decoder_inst|received_code\(5),
	datad => \decoder_inst|syndrome\(1),
	combout => \decoder_inst|temp_code~1_combout\);

-- Location: FF_X108_Y10_N9
\decoder_inst|temp_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \decoder_inst|temp_code~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|temp_code\(5));

-- Location: LCCOMB_X107_Y10_N28
\decoder_inst|corrected_data[2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|corrected_data[2]~feeder_combout\ = \decoder_inst|temp_code\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \decoder_inst|temp_code\(5),
	combout => \decoder_inst|corrected_data[2]~feeder_combout\);

-- Location: FF_X107_Y10_N29
\decoder_inst|corrected_data[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|corrected_data[2]~feeder_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|corrected_data\(2));

-- Location: LCCOMB_X109_Y10_N0
\decoder_inst|temp_code~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|temp_code~2_combout\ = \decoder_inst|received_code\(6) $ (((\decoder_inst|syndrome\(0) & (\decoder_inst|syndrome\(2) & \decoder_inst|syndrome\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|syndrome\(0),
	datab => \decoder_inst|syndrome\(2),
	datac => \decoder_inst|syndrome\(1),
	datad => \decoder_inst|received_code\(6),
	combout => \decoder_inst|temp_code~2_combout\);

-- Location: FF_X109_Y10_N1
\decoder_inst|temp_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|temp_code~2_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|temp_code\(6));

-- Location: FF_X107_Y10_N1
\decoder_inst|corrected_data[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \decoder_inst|temp_code\(6),
	clrn => \rst_n~inputclkctrl_outclk\,
	sload => VCC,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|corrected_data\(3));

-- Location: LCCOMB_X107_Y10_N0
\decoder_inst|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Mux0~0_combout\ = (\decoder_inst|bit_counter\(1) & (((\decoder_inst|bit_counter\(0))))) # (!\decoder_inst|bit_counter\(1) & ((\decoder_inst|bit_counter\(0) & (\decoder_inst|corrected_data\(2))) # (!\decoder_inst|bit_counter\(0) & 
-- ((\decoder_inst|corrected_data\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|bit_counter\(1),
	datab => \decoder_inst|corrected_data\(2),
	datac => \decoder_inst|corrected_data\(3),
	datad => \decoder_inst|bit_counter\(0),
	combout => \decoder_inst|Mux0~0_combout\);

-- Location: LCCOMB_X107_Y10_N2
\decoder_inst|Selector1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector1~0_combout\ = (\decoder_inst|bit_counter\(1) & ((\decoder_inst|Mux0~0_combout\ & ((\decoder_inst|corrected_data\(0)))) # (!\decoder_inst|Mux0~0_combout\ & (\decoder_inst|corrected_data\(1))))) # (!\decoder_inst|bit_counter\(1) & 
-- (((\decoder_inst|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|bit_counter\(1),
	datab => \decoder_inst|corrected_data\(1),
	datac => \decoder_inst|corrected_data\(0),
	datad => \decoder_inst|Mux0~0_combout\,
	combout => \decoder_inst|Selector1~0_combout\);

-- Location: LCCOMB_X107_Y10_N24
\decoder_inst|Selector1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector1~1_combout\ = (\decoder_inst|state.OUTPUT~q\ & ((\decoder_inst|bit_counter\(2) & (\decoder_inst|data_out~q\)) # (!\decoder_inst|bit_counter\(2) & ((\decoder_inst|Selector1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|bit_counter\(2),
	datab => \decoder_inst|data_out~q\,
	datac => \decoder_inst|state.OUTPUT~q\,
	datad => \decoder_inst|Selector1~0_combout\,
	combout => \decoder_inst|Selector1~1_combout\);

-- Location: LCCOMB_X107_Y10_N20
\decoder_inst|Selector1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector1~2_combout\ = (\decoder_inst|Selector1~1_combout\) # ((\decoder_inst|data_out~q\ & ((\decoder_inst|state.CORRECT~q\) # (\decoder_inst|state.RECEIVE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.CORRECT~q\,
	datab => \decoder_inst|state.RECEIVE~q\,
	datac => \decoder_inst|data_out~q\,
	datad => \decoder_inst|Selector1~1_combout\,
	combout => \decoder_inst|Selector1~2_combout\);

-- Location: FF_X107_Y10_N21
\decoder_inst|data_out\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector1~2_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|data_out~q\);

-- Location: LCCOMB_X107_Y10_N22
\decoder_inst|Selector0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector0~1_combout\ = (\decoder_inst|Selector0~0_combout\) # ((\decoder_inst|data_valid~q\ & ((\decoder_inst|state.CORRECT~q\) # (\decoder_inst|state.RECEIVE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|Selector0~0_combout\,
	datab => \decoder_inst|state.CORRECT~q\,
	datac => \decoder_inst|data_valid~q\,
	datad => \decoder_inst|state.RECEIVE~q\,
	combout => \decoder_inst|Selector0~1_combout\);

-- Location: FF_X107_Y10_N23
\decoder_inst|data_valid\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector0~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|data_valid~q\);

-- Location: LCCOMB_X109_Y10_N12
\decoder_inst|syndrome~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|syndrome~2_combout\ = \decoder_inst|received_code\(0) $ (\decoder_inst|received_code\(3) $ (\decoder_inst|received_code\(4) $ (\decoder_inst|received_code\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|received_code\(0),
	datab => \decoder_inst|received_code\(3),
	datac => \decoder_inst|received_code\(4),
	datad => \decoder_inst|received_code\(6),
	combout => \decoder_inst|syndrome~2_combout\);

-- Location: FF_X109_Y10_N13
\decoder_inst|syndrome[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|syndrome~2_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	ena => \decoder_inst|state.CORRECT~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|syndrome\(0));

-- Location: LCCOMB_X108_Y10_N18
\decoder_inst|Selector2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector2~0_combout\ = (\decoder_inst|state.CORRECT~q\ & ((\decoder_inst|syndrome\(1)) # ((\decoder_inst|syndrome\(0)) # (\decoder_inst|syndrome\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.CORRECT~q\,
	datab => \decoder_inst|syndrome\(1),
	datac => \decoder_inst|syndrome\(0),
	datad => \decoder_inst|syndrome\(2),
	combout => \decoder_inst|Selector2~0_combout\);

-- Location: LCCOMB_X108_Y10_N0
\decoder_inst|Selector2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \decoder_inst|Selector2~1_combout\ = (\decoder_inst|Selector2~0_combout\) # ((\decoder_inst|error_detected~q\ & ((\decoder_inst|state.RECEIVE~q\) # (\decoder_inst|state.OUTPUT~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decoder_inst|state.RECEIVE~q\,
	datab => \decoder_inst|state.OUTPUT~q\,
	datac => \decoder_inst|error_detected~q\,
	datad => \decoder_inst|Selector2~0_combout\,
	combout => \decoder_inst|Selector2~1_combout\);

-- Location: FF_X108_Y10_N1
\decoder_inst|error_detected\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \decoder_inst|Selector2~1_combout\,
	clrn => \rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \decoder_inst|error_detected~q\);

ww_serial_data_out <= \serial_data_out~output_o\;

ww_data_out_valid <= \data_out_valid~output_o\;

ww_error_detected <= \error_detected~output_o\;
END structure;


