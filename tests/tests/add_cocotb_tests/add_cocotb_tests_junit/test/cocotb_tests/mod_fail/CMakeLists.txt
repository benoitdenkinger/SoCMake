# Dummy cocotb test module failing before cocotb starts (e.g. no simulator license), no results file is written
add_custom_target(mod_fail_build)

set(COCOTB_MODULE mod_fail PARENT_SCOPE)
set(COCOTB_SIM_RUN_CMD ${CMAKE_COMMAND} -E false PARENT_SCOPE)
set(COCOTB_SIM_BUILD_DEP mod_fail_build PARENT_SCOPE)
