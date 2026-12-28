echo "===================================="
echo "Running Generic Utils Test Collection"
echo "===================================="

set tests {
    two_to_one_mux_test
    two_to_one_byte_mux_test
    three_bit_decoder_test
}

set broken 0

foreach test $tests {
    puts "Running: $test"

    vsim work.$test

    # Set this AFTER vsim
    set BreakOnAssertion 2

    # Stop the test collection if an assertion breaks
    onbreak {
        set broken 1
        resume
    }
    run -all
    quit -sim

    if {$broken} {
        puts "TEST FAILED: $test"
        break
    }
}

if {!$broken} {
    puts "ALL TESTS PASSED"
}

echo "===================================="
echo "Finished"
echo "===================================="
