echo "===================================="
echo "Running Generic Utils Test Collection"
echo "===================================="

set project_dir [file normalize [file join [pwd] .. VHDLProjectFiles CPUProject]]
source [file join $project_dir TestScripts Run_Tests.tcl]

set tests {
    two_to_one_mux_test
    two_to_one_byte_mux_test
    three_bit_decoder_test
}

run_tests $tests

echo "===================================="
echo "Finished"
echo "===================================="
