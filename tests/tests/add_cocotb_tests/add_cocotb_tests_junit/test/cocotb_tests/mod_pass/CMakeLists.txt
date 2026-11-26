# Dummy cocotb test module printing the cocotb summary of a passing test
add_custom_target(mod_pass_build)

set(COCOTB_MODULE mod_pass PARENT_SCOPE)
set(COCOTB_SIM_RUN_CMD ${CMAKE_COMMAND} -E echo " TESTS=1 PASS=1 FAIL=0 SKIP=0" PARENT_SCOPE)
set(COCOTB_SIM_BUILD_DEP mod_pass_build PARENT_SCOPE)
