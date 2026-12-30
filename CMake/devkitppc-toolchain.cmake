set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_VERSION 1)
set(CMAKE_SYSTEM_PROCESSOR powerpc-eabi)

file(TO_CMAKE_PATH "$ENV{DEVKITPRO}" DEVKITPRO)
file(TO_CMAKE_PATH "$ENV{DEVKITPPC}" DEVKITPPC)
if(NOT DEVKITPRO OR NOT DEVKITPPC)
  message(FATAL_ERROR "Please set DEVKITPRO and DEVKITPPC in the environment")
endif()

set(CMAKE_C_COMPILER "${DEVKITPPC}/bin/powerpc-eabi-gcc")
set(CMAKE_CXX_COMPILER "${DEVKITPPC}/bin/powerpc-eabi-g++")
set(CMAKE_AR "${DEVKITPPC}/bin/powerpc-eabi-gcc-ar")
set(CMAKE_RANLIB "${DEVKITPPC}/bin/powerpc-eabi-gcc-ranlib")
set(CMAKE_OBJCOPY "${DEVKITPPC}/bin/powerpc-eabi-objcopy")

set(_WII_MACHDEP "-DGEKKO -mrvl -mcpu=750 -meabi -mhard-float")
set(_WII_INCLUDE_FLAGS
  "-I${DEVKITPRO}/libogc/include -I${DEVKITPRO}/portlibs/wii/include -I${DEVKITPRO}/portlibs/ppc/include"
)
set(CMAKE_C_FLAGS_INIT "${_WII_MACHDEP} ${_WII_INCLUDE_FLAGS}")
set(CMAKE_CXX_FLAGS_INIT "${_WII_MACHDEP} ${_WII_INCLUDE_FLAGS}")
set(CMAKE_EXE_LINKER_FLAGS_INIT
  "-mrvl -mcpu=750 -meabi -mhard-float -L${DEVKITPRO}/libogc/lib/wii -L${DEVKITPRO}/portlibs/wii/lib -L${DEVKITPRO}/portlibs/ppc/lib"
)

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
set(CMAKE_FIND_ROOT_PATH
  "${DEVKITPPC}"
  "${DEVKITPRO}/libogc"
  "${DEVKITPRO}/portlibs/wii"
  "${DEVKITPRO}/portlibs/ppc"
)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
