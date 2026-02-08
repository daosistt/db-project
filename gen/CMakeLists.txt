cmake_minimum_required(VERSION 3.10)

project(data_generation)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED True)

file(GLOB SOURCES "src/*.cpp")

add_executable(data_generation ${SOURCES})

target_include_directories(data_generation PRIVATE src)