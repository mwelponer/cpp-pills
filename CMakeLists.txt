cmake_minimum_required(VERSION 3.16)
project(cpp_pills VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Useful compiler warnings for learning C++
if(MSVC)
    add_compile_options(/W4)
else()
    add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(Threads REQUIRED)

# Every .cpp that sits directly in a topic folder is its own program.
# A .cpp nested one level deeper belongs to a multi-file pill and is
# registered explicitly below (those directories contain extra sources
# that must be linked into the same executable).
file(GLOB_RECURSE SINGLE_FILE_PILLS CONFIGURE_DEPENDS
    "${CMAKE_SOURCE_DIR}/pills/*.cpp")

foreach(src ${SINGLE_FILE_PILLS})
    file(RELATIVE_PATH rel_path "${CMAKE_SOURCE_DIR}/pills" "${src}")
    get_filename_component(dir_name "${rel_path}" DIRECTORY)
    get_filename_component(file_name "${rel_path}" NAME_WE)

    if(dir_name MATCHES "/")
        continue()
    endif()

    set(target_name "${dir_name}_${file_name}")
    add_executable(${target_name} "${src}")
endforeach()

# Multi-file pills. Headers live next to the sources, so the include
# path is the directory of the first source file.
function(add_multifile_pill target)
    add_executable(${target} ${ARGN})
    get_filename_component(src_dir "${ARGV1}" DIRECTORY)
    target_include_directories(${target} PRIVATE "${src_dir}")
endfunction()

add_multifile_pill(01_basics_headers
    pills/01_basics/headers/headers.cpp
    pills/01_basics/headers/log.cpp
)

add_multifile_pill(02_pointers_references
    pills/02_pointers/references/references.cpp
    pills/02_pointers/references/entity.cpp
)

add_multifile_pill(04_classes_classes
    pills/04_classes/classes/classes.cpp
    pills/04_classes/classes/Something.cpp
)

add_multifile_pill(05_language_static
    pills/05_language/static/main.cpp
    pills/05_language/static/static.cpp
)

if(TARGET 08_concurrency_threads)
    target_link_libraries(08_concurrency_threads PRIVATE Threads::Threads)
endif()
