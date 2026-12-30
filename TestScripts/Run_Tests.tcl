
proc run_tests {tests} {
    set ::broken 0

    foreach test $tests {
        puts "Running: $test"

        vsim work.$test

        # Must be set after vsim
        set BreakOnAssertion 2

        onbreak {
            set ::broken 1
            resume
        }

        run -all
        quit -sim

        if {$::broken} {
            error "TEST FAILED: $test"
            break
        }
    }

    if {!$::broken} {
        puts "ALL TESTS PASSED"
    }
}

