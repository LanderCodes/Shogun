cmake_minimum_required(VERSION 3.6)

project(shogun_rooms C)

set(SDL_SHARED ON CACHE BOOL "" FORCE)
set(SDL_STATIC OFF CACHE BOOL "" FORCE)
set(SDL_TEST OFF CACHE BOOL "" FORCE)
set(SDL2_DISABLE_INSTALL ON CACHE BOOL "" FORCE)

add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/../../../app/jni/SDL
                 ${CMAKE_CURRENT_BINARY_DIR}/SDL)
add_subdirectory(src)
