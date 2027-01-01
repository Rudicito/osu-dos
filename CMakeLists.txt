cmake_minimum_required(VERSION 3.18)
project(osu_dos C)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED OFF)

add_executable(osu_dos
        src/main.c
)

target_include_directories(osu_dos PRIVATE src)
