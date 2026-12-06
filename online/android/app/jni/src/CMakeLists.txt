cmake_minimum_required(VERSION 3.6)

project(shogun C)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)

set(SHOGUN_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../../..")
set(SHOGUN_SRC "${SHOGUN_DIR}/src")

add_library(main SHARED
    ${SHOGUN_SRC}/ui/main.c
    ${SHOGUN_SRC}/ui/app.c
    ${SHOGUN_SRC}/ui/input.c
    ${SHOGUN_SRC}/ui/menu.c
    ${SHOGUN_SRC}/core/ai.c
    ${SHOGUN_SRC}/core/board.c
    ${SHOGUN_SRC}/core/config.c
    ${SHOGUN_SRC}/core/game.c
    ${SHOGUN_SRC}/core/rules.c
    ${SHOGUN_SRC}/render/art.c
    ${SHOGUN_SRC}/render/effects.c
    ${SHOGUN_SRC}/render/font.c
    ${SHOGUN_SRC}/render/glyph.c
    ${SHOGUN_SRC}/render/layout.c
    ${SHOGUN_SRC}/render/render.c
    ${SHOGUN_DIR}/protocol.c
    ${SHOGUN_DIR}/socket_util.c
    ${SHOGUN_DIR}/client.c
)

target_include_directories(main PRIVATE "${SHOGUN_SRC}" "${SHOGUN_DIR}")
target_compile_options(main PRIVATE -O2 -Wall -Wextra)
target_link_libraries(main PRIVATE SDL2::SDL2 m log android)
