vlib work
vlog mem_tb.v -l vk.log
vsim top +Name=wr +Srt_addr=3 +No.of_loc=5
do wave1.do
run -all
