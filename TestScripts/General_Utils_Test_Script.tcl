echo "===================================="
echo "Running Generic Utils Test Collection"
echo "===================================="

vsim work.two_to_one_mux_test
run 40 ns
quit -sim

vsim work.two_to_one_byte_mux_test
run -all
quit -sim

vsim work.three_bit_decoder_test
run -all
quit -sim

echo "Finished!!!"
