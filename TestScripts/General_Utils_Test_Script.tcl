echo "===================================="
echo "Running Generic Utils Test Collection"
echo "===================================="

set project_dir [file normalize [file join [pwd] .. VHDLProjectFiles CPUProject]]
source [file join $project_dir TestScripts Run_Tests.tcl]

set tests {
    eight_bit_tristate_buffer_test
    four_to_one_bit_mux_test
    four_to_one_byte_mux_test
    is_register_zero_test
    one_bit_tristate_buffer_test
    one_to_two_byte_demux_test  
    three_bit_decoder_test
    two_to_one_byte_mux_test
    two_to_one_mux_test
}

run_tests $tests

echo "===================================="
echo "Finished"
echo "===================================="
