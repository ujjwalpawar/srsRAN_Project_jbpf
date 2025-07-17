# Install script for directory: /users/FrossRun/srsRAN_Project_jbpf/external/jbpf/3p/ubpf/vm

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/usr/local")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/usr/bin/objdump")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/FrossRun/srsRAN_Project_jbpf/build/ubpf/src/ubpf-build/vm/compat/cmake_install.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/users/FrossRun/srsRAN_Project_jbpf/out/lib/libubpf.a")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/users/FrossRun/srsRAN_Project_jbpf/out/lib" TYPE STATIC_LIBRARY FILES "/users/FrossRun/srsRAN_Project_jbpf/build/ubpf/src/ubpf-build/lib/libubpf.a")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/users/FrossRun/srsRAN_Project_jbpf/out/inc/ubpf.h;/users/FrossRun/srsRAN_Project_jbpf/out/inc/ubpf_config.h")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/users/FrossRun/srsRAN_Project_jbpf/out/inc" TYPE FILE FILES
    "/users/FrossRun/srsRAN_Project_jbpf/external/jbpf/3p/ubpf/vm/inc/ubpf.h"
    "/users/FrossRun/srsRAN_Project_jbpf/build/ubpf/src/ubpf-build/vm/ubpf_config.h"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  if(EXISTS "$ENV{DESTDIR}/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig.cmake")
    file(DIFFERENT EXPORT_FILE_CHANGED FILES
         "$ENV{DESTDIR}/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig.cmake"
         "/users/FrossRun/srsRAN_Project_jbpf/build/ubpf/src/ubpf-build/vm/CMakeFiles/Export/_users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig.cmake")
    if(EXPORT_FILE_CHANGED)
      file(GLOB OLD_CONFIG_FILES "$ENV{DESTDIR}/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig-*.cmake")
      if(OLD_CONFIG_FILES)
        message(STATUS "Old export file \"$ENV{DESTDIR}/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig.cmake\" will be replaced.  Removing files [${OLD_CONFIG_FILES}].")
        file(REMOVE ${OLD_CONFIG_FILES})
      endif()
    endif()
  endif()
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig.cmake")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf" TYPE FILE FILES "/users/FrossRun/srsRAN_Project_jbpf/build/ubpf/src/ubpf-build/vm/CMakeFiles/Export/_users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig.cmake")
  if("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^()$")
    list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
     "/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig-noconfig.cmake")
    if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
      message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
    endif()
    if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
      message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
    endif()
    file(INSTALL DESTINATION "/users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf" TYPE FILE FILES "/users/FrossRun/srsRAN_Project_jbpf/build/ubpf/src/ubpf-build/vm/CMakeFiles/Export/_users/FrossRun/srsRAN_Project_jbpf/out/lib/cmake/ubpf/ubpfConfig-noconfig.cmake")
  endif()
endif()

