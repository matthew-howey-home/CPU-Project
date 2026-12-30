echo "=================================="
echo "Running all test suites"
echo "=================================="

set project_dir [file normalize [file join [pwd] .. VHDLProjectFiles CPUProject]]

set scripts {
    Instruction_Decoder_Test_Script
    General_Utils_Test_Script
    ALU_Test_Script
    ALU_Components_Test_Script
    ALU_Utils_Test_Script
    Instruction_Test_Script
}

foreach script $scripts {
    echo "\n=================================="
    echo "Running $script"
    echo "=================================="

    if {[catch {source [file join $project_dir TestScripts $script.tcl]} error_message]} {
        echo "\nERROR: $script failed!"
        echo "Error message: $error_message"
        return -code error $error_message
    }

    echo "Finished $script"
}

echo "\n=================================="
echo "All test suites completed"
echo "=================================="