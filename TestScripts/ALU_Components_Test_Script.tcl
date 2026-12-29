

echo "======================================"
echo "Running ALU Components Test Collection"
echo "======================================"

set project_dir [file normalize [file join [pwd] .. VHDLProjectFiles CPUProject]]
source [file join $project_dir TestScripts Run_Tests.tcl]

set tests {
   add_component_test
   and_component_test
   not_component_test
   or_component_test
   shl_component_test
   shr_component_test
   sub_component_test
   xor_component_test
}

run_tests $tests

echo "===================================="
echo "Finished"
echo "===================================="