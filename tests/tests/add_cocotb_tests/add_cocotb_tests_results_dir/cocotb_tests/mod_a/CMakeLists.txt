# Dummy cocotb test module with 2 test cases, the run command does nothing
add_custom_target(mod_a_build)

set(COCOTB_MODULE mod_a PARENT_SCOPE)
set(COCOTB_SIM_RUN_CMD ${CMAKE_COMMAND} -E true PARENT_SCOPE)
set(COCOTB_SIM_BUILD_DEP mod_a_build PARENT_SCOPE)
set(COCOTB_TESTCASE 2 PARENT_SCOPE)
