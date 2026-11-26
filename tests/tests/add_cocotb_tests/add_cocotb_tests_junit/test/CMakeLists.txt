cmake_minimum_required(VERSION 3.27)
project(add_cocotb_tests_junit NONE)

include("../../../../../SoCMakeConfig.cmake")

# enable_testing() has no effect when called inside add_cocotb_tests(), it must be called here
enable_testing()

add_ip(ip)

if(DEFINED JUNIT_FILE)
    add_cocotb_tests(ip ${PROJECT_SOURCE_DIR}/cocotb_tests JUNIT_FILE ${JUNIT_FILE})
else()
    add_cocotb_tests(ip ${PROJECT_SOURCE_DIR}/cocotb_tests)
endif()
