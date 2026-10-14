proc engine_load_stress {} {
    halt
    wait_halt 2000
    load_image C:/Users/jinch/OneDrive/Competition/FPGA/Engine/build/download/soc_game_stress/soc_game_stress.elf
    dump_image C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/section-0.bin 0x1000 100
    dump_image C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/section-1.bin 0x1064 22636
    dump_image C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/section-2.bin 0x68d0 1186
    echo STRESS_LOADED_AND_DUMPED_FOR_HOST_VERIFICATION
}
