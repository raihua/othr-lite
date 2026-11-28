cmake_minimum_required(VERSION 3.16)
project(othr CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(WARNINGS -Wall -Wextra -Wpedantic -Werror)

# Library
add_library(othr src/othr.cpp)
target_include_directories(othr PUBLIC include)
target_compile_options(othr PRIVATE ${WARNINGS})

# CLI app
add_executable(othr_cli apps/othr_cli.cpp)
target_link_libraries(othr_cli PRIVATE othr)
target_compile_options(othr_cli PRIVATE ${WARNINGS})

# Tests
enable_testing()
add_executable(othr_tests tests/test_othr.cpp)
target_link_libraries(othr_tests PRIVATE othr)
target_compile_options(othr_tests PRIVATE ${WARNINGS})
add_test(NAME othr_tests COMMAND othr_tests)