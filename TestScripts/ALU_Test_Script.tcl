echo "===================================="
echo "Running ALU Utils Test Collection"
echo "===================================="

set project_dir [file normalize [file join [pwd] .. VHDLProjectFiles CPUProject]]
source [file join $project_dir TestScripts Run_Tests.tcl]

set tests {
   alu_test
   alu_interface_test
}

run_tests $tests

echo "===================================="
echo "Finished"
echo "===================================="