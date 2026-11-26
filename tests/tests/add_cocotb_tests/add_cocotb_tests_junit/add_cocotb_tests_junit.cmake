# The check target of add_cocotb_tests() must write a JUnit report listing every test,
# including a test that fails before cocotb can write its own results file.

include("${CMAKE_CURRENT_LIST_DIR}/../../../../CMakeLists.txt")
set(THIS_DIR ${CMAKE_CURRENT_LIST_DIR})

# Configure the test project and build its check target (which fails because of mod_fail)
function(__build_check BUILD_DIR)
    # Start from a clean build directory, so that no report of a previous run is found
    file(REMOVE_RECURSE ${BUILD_DIR})
    execute_process(
        COMMAND
            ${CMAKE_COMMAND} -G ${CMAKE_GENERATOR} -S ${THIS_DIR}/test -B ${BUILD_DIR} ${ARGN}
        COMMAND_ERROR_IS_FATAL ANY
    )
    execute_process(
        COMMAND ${CMAKE_COMMAND} --build ${BUILD_DIR} --target check
        OUTPUT_QUIET
        ERROR_QUIET
    )
endfunction()

function(__assert_junit_report JUNIT_FILE)
    ct_assert_file_exists(${JUNIT_FILE})
    ct_assert_file_contains(${JUNIT_FILE} "name=\"mod_pass\"")
    ct_assert_file_contains(${JUNIT_FILE} "name=\"mod_fail\"")
    ct_assert_file_contains(${JUNIT_FILE} "failures=\"1\"")
endfunction()

set(TEST_NAME add_cocotb_tests_junit_default)
ct_add_test(NAME ${TEST_NAME})
function(${${TEST_NAME}})
    set(build_dir ${CMAKE_BINARY_DIR}/junit_default/build)
    __build_check(${build_dir})
    __assert_junit_report(${build_dir}/Testing/junit.xml)
endfunction()

set(TEST_NAME add_cocotb_tests_junit_file)
ct_add_test(NAME ${TEST_NAME})
function(${${TEST_NAME}})
    set(build_dir ${CMAKE_BINARY_DIR}/junit_file/build)
    # A relative path is relative to the binary directory of the add_cocotb_tests() call
    __build_check(${build_dir} -DJUNIT_FILE=reports/cocotb.xml)
    __assert_junit_report(${build_dir}/reports/cocotb.xml)
endfunction()
