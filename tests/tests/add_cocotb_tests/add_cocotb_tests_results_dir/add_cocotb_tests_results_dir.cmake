# Each test registered by add_cocotb_tests() must write its cocotb results file
# in the binary directory of its own test subdirectory, this directory must exist,
# and the test must run in it.

include("${CMAKE_CURRENT_LIST_DIR}/../../../../CMakeLists.txt")
set(THIS_DIR ${CMAKE_CURRENT_LIST_DIR})

# Get the COCOTB_RESULTS_FILE value from the ENVIRONMENT property of a test
function(__get_cocotb_results_file OUTVAR TEST_NAME)
    get_test_property(${TEST_NAME} ENVIRONMENT env)
    list(FILTER env INCLUDE REGEX "^COCOTB_RESULTS_FILE=")
    list(TRANSFORM env REPLACE "^COCOTB_RESULTS_FILE=" "")
    set(${OUTVAR} ${env} PARENT_SCOPE)
endfunction()

set(TEST_NAME add_cocotb_tests_results_dir)
ct_add_test(NAME ${TEST_NAME})
function(${${TEST_NAME}})
    add_ip(ip)
    add_cocotb_tests(ip ${THIS_DIR}/cocotb_tests)

    set(bin_dir ${CMAKE_CURRENT_BINARY_DIR})

    # Several test cases: one directory per module and per test case
    foreach(module mod_a mod_b)
        foreach(test_num 001 002)
            __get_cocotb_results_file(results_file ${module}_test_${test_num})
            ct_assert_equal(results_file "${bin_dir}/${module}_test/test_${test_num}/results.xml")

            cmake_path(GET results_file PARENT_PATH results_dir)
            if(IS_DIRECTORY ${results_dir})
                set(results_dir_exists TRUE)
            else()
                set(results_dir_exists FALSE)
            endif()
            ct_assert_true(results_dir_exists)

            get_test_property(${module}_test_${test_num} WORKING_DIRECTORY working_dir)
            ct_assert_equal(working_dir "${results_dir}")
        endforeach()
    endforeach()

    # Single test: results file in the module directory
    __get_cocotb_results_file(results_file mod_single)
    ct_assert_equal(results_file "${bin_dir}/mod_single_test/results.xml")
    get_test_property(mod_single WORKING_DIRECTORY working_dir)
    ct_assert_equal(working_dir "${bin_dir}/mod_single_test")
endfunction()
