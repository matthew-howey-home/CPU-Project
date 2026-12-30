echo "================================="
echo "Running Instruction Decoder Test"
echo "================================="

set project_dir [file normalize [file join [pwd] .. VHDLProjectFiles CPUProject]]
source [file join $project_dir TestScripts Run_Tests.tcl]

set tests {
   instruction_decoder_test
}

run_tests $tests

echo "===================================="
echo "Finished"
echo "===================================="