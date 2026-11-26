# Dummy cocotb test module with 2 test cases, the run command does nothing
add_custom_target(mod_b_build)

set(COCOTB_MODULE mod_b PARENT_SCOPE)
set(COCOTB_SIM_RUN_CMD ${CMAKE_COMMAND} -E true PARENT_SCOPE)
set(COCOTB_SIM_BUILD_DEP mod_b_build PARENT_SCOPE)
set(COCOTB_TESTCASE 2 PARENT_SCOPE)
