cmake_minimum_required(VERSION 3.6)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)

set(SHOGUN_ROOMS_SRC "${CMAKE_CURRENT_SOURCE_DIR}/../../../src")
set(SHOGUN_CORE "${SHOGUN_ROOMS_SRC}/src")

add_library(main SHARED
    ${SHOGUN_CORE}/ui/main.c
    ${SHOGUN_CORE}/ui/app.c
    ${SHOGUN_CORE}/ui/input.c
    ${SHOGUN_CORE}/ui/menu.c
    ${SHOGUN_CORE}/core/ai.c
    ${SHOGUN_CORE}/core/board.c
    ${SHOGUN_CORE}/core/config.c
    ${SHOGUN_CORE}/core/game.c
    ${SHOGUN_CORE}/core/rules.c
    ${SHOGUN_CORE}/render/art.c
    ${SHOGUN_CORE}/render/effects.c
    ${SHOGUN_CORE}/render/font.c
    ${SHOGUN_CORE}/render/glyph.c
    ${SHOGUN_CORE}/render/layout.c
    ${SHOGUN_CORE}/render/render.c
    ${SHOGUN_ROOMS_SRC}/protocol.c
    ${SHOGUN_ROOMS_SRC}/socket_util.c
    ${SHOGUN_ROOMS_SRC}/client.c
    ${SHOGUN_ROOMS_SRC}/server.c
)

target_include_directories(main PRIVATE
    "${SHOGUN_CORE}"
    "${SHOGUN_ROOMS_SRC}")
target_compile_options(main PRIVATE -O2 -Wall -Wextra)
target_link_libraries(main PRIVATE SDL2::SDL2 m log android)
