# Dummy cocotb test module with a single test, the run command does nothing
add_custom_target(mod_single_build)

set(COCOTB_MODULE mod_single PARENT_SCOPE)
set(COCOTB_SIM_RUN_CMD ${CMAKE_COMMAND} -E true PARENT_SCOPE)
set(COCOTB_SIM_BUILD_DEP mod_single_build PARENT_SCOPE)
