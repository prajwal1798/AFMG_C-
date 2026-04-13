cmake_minimum_required(VERSION 3.20)

project(adv_front_mesh LANGUAGES CXX)

#======================
# global settings
#======================

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

#======================
# warnings
#======================

if(MSVC)
    add_compile_options(/W4)
else()
    add_compile_options(-Wall -Wextra -Wpedantic)
endif()

#======================
# io + builders library
#======================

add_library(afmg_io
    src/io/mesh1/Mesh1Reader.cpp
    src/io/mesh1/Mesh1Writer.cpp
    src/io/mesh11/Mesh11Reader.cpp
    src/io/mesh11/Mesh11Writer.cpp
    src/io/output/BcoWriter.cpp
    src/io/output/BoundaryCodeMapper.cpp
    src/io/output/PltWriter.cpp
    src/io/output/VtuWriter.cpp
    src/builders/mesh1/CylinderMesh1Builder.cpp
    src/builders/mesh11/CylinderWakeMesh11Builder.cpp
)

target_include_directories(afmg_io
    PUBLIC
        ${PROJECT_SOURCE_DIR}/include
)

#======================
# app/core library
#======================

add_library(afmg_app
    src/app/AfmgRunner.cpp
    src/core/AfmgCoreMesher.cpp
)

target_include_directories(afmg_app
    PUBLIC
        ${PROJECT_SOURCE_DIR}/include
)

target_link_libraries(afmg_app
    PUBLIC
        afmg_io
)

#======================
# example executables
#======================

add_executable(WriteCylinderInputs
    src/app/examples/WriteCylinderInputs.cpp
)
target_link_libraries(WriteCylinderInputs PRIVATE afmg_io)

add_executable(ReadAndRewriteMeshInputs
    src/app/examples/ReadAndRewriteMeshInputs.cpp
)
target_link_libraries(ReadAndRewriteMeshInputs PRIVATE afmg_io)

add_executable(WriteExampleBco
    src/app/examples/WriteExampleBco.cpp
)
target_link_libraries(WriteExampleBco PRIVATE afmg_io)

add_executable(WriteExampleBcoFromMapper
    src/app/examples/WriteExampleBcoFromMapper.cpp
)
target_link_libraries(WriteExampleBcoFromMapper PRIVATE afmg_io)

add_executable(WriteExamplePlt
    src/app/examples/WriteExamplePlt.cpp
)
target_link_libraries(WriteExamplePlt PRIVATE afmg_io)

add_executable(WriteExampleVtu
    src/app/examples/WriteExampleVtu.cpp
)
target_link_libraries(WriteExampleVtu PRIVATE afmg_io)

add_executable(WriteMesh11AsVtu
    src/app/examples/WriteMesh11AsVtu.cpp
)
target_link_libraries(WriteMesh11AsVtu PRIVATE afmg_io)

add_executable(RunAfmgCylinder
    src/app/examples/RunAfmgCylinder.cpp
)
target_link_libraries(RunAfmgCylinder PRIVATE afmg_app)

#======================
# output directories
#======================

set_target_properties(
    afmg_io
    afmg_app
    WriteCylinderInputs
    ReadAndRewriteMeshInputs
    WriteExampleBco
    WriteExampleBcoFromMapper
    WriteExamplePlt
    WriteExampleVtu
    WriteMesh11AsVtu
    RunAfmgCylinder
    PROPERTIES
    ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/lib
    LIBRARY_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/lib
    RUNTIME_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/bin
)

#======================
# install
#======================

install(TARGETS
    afmg_io
    afmg_app
    WriteCylinderInputs
    ReadAndRewriteMeshInputs
    WriteExampleBco
    WriteExampleBcoFromMapper
    WriteExamplePlt
    WriteExampleVtu
    WriteMesh11AsVtu
    RunAfmgCylinder
    RUNTIME DESTINATION bin
    LIBRARY DESTINATION lib
    ARCHIVE DESTINATION lib
)

install(DIRECTORY include/ DESTINATION include)