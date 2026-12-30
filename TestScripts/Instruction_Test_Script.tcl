echo "===================================="
echo "Running Instructions Test Collection"
echo "===================================="

set project_dir [file normalize [file join [pwd] .. VHDLProjectFiles CPUProject]]
source [file join $project_dir TestScripts Run_Tests.tcl]

set tests {
   cpu_test_lda_imm
   cpu_test_ldx_imm
   cpu_test_ldy_imm
   cpu_test_lda_abs
   cpu_test_ldx_abs
   cpu_test_ldy_abs
   cpu_test_sta_abs
   cpu_test_stx_abs
   cpu_test_sty_abs
   cpu_test_add_imm
   cpu_test_and_imm
   cpu_test_not_imm
   cpu_test_sub_imm   
   cpu_test_and_abs   
   cpu_test_jmp_abs   
}

run_tests $tests

echo "===================================="
echo "Finished"
echo "===================================="