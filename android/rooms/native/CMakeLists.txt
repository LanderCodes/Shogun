cmake_minimum_required(VERSION 3.16)
project(shogun_rooms_native C)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)

find_package(SDL2 CONFIG QUIET)
if(SDL2_FOUND AND TARGET SDL2::SDL2)
    set(SHOGUN_SDL2 SDL2::SDL2)
else()
    find_package(PkgConfig REQUIRED)
    pkg_check_modules(SDL2 REQUIRED IMPORTED_TARGET sdl2)
    set(SHOGUN_SDL2 PkgConfig::SDL2)
endif()

set(SRC "${CMAKE_CURRENT_SOURCE_DIR}/../src")
set(CORE_SOURCES
    ${SRC}/src/core/ai.c
    ${SRC}/src/core/board.c
    ${SRC}/src/core/config.c
    ${SRC}/src/core/game.c
    ${SRC}/src/core/rules.c
)
set(RENDER_SOURCES
    ${SRC}/src/render/art.c
    ${SRC}/src/render/effects.c
    ${SRC}/src/render/font.c
    ${SRC}/src/render/glyph.c
    ${SRC}/src/render/layout.c
    ${SRC}/src/render/render.c
)
set(UI_SOURCES
    ${SRC}/src/ui/app.c
    ${SRC}/src/ui/input.c
    ${SRC}/src/ui/menu.c
)
set(NET_SOURCES
    ${SRC}/protocol.c
    ${SRC}/socket_util.c
    ${SRC}/client.c
)

function(setup_target target)
    target_include_directories(${target} PRIVATE "${SRC}/src" "${SRC}")
    target_compile_options(${target} PRIVATE -O2 -Wall -Wextra)
    if(UNIX AND NOT APPLE)
        target_link_libraries(${target} PRIVATE m)
    endif()
endfunction()

function(setup_test_target target)
    setup_target(${target})
    target_compile_options(${target} PRIVATE -UNDEBUG)
endfunction()

add_executable(shogun ${SRC}/src/ui/main.c ${CORE_SOURCES} ${RENDER_SOURCES}
    ${UI_SOURCES} ${NET_SOURCES} ${SRC}/server.c)
setup_target(shogun)
target_link_libraries(shogun PRIVATE ${SHOGUN_SDL2})

add_executable(shogun-server ${SRC}/server_main.c ${SRC}/server.c
    ${SRC}/protocol.c ${SRC}/socket_util.c)
setup_target(shogun-server)

add_executable(logic_test ${SRC}/tests/logic_test.c ${CORE_SOURCES}
    ${SRC}/src/render/glyph.c ${SRC}/src/render/layout.c ${SRC}/src/ui/menu.c)
setup_test_target(logic_test)

add_executable(smoke_test ${SRC}/tests/smoke_test.c ${CORE_SOURCES}
    ${RENDER_SOURCES} ${UI_SOURCES})
setup_test_target(smoke_test)
target_link_libraries(smoke_test PRIVATE ${SHOGUN_SDL2})

add_executable(online_test ${SRC}/tests/online_test.c ${CORE_SOURCES}
    ${SRC}/src/render/layout.c ${NET_SOURCES} ${SRC}/server.c)
setup_test_target(online_test)

enable_testing()
add_test(NAME logic COMMAND logic_test)
add_test(NAME smoke COMMAND smoke_test)
add_test(NAME online COMMAND online_test)
set_tests_properties(smoke PROPERTIES
    ENVIRONMENT "SDL_VIDEODRIVER=dummy;SDL_RENDER_DRIVER=software")
