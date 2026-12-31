# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appsensors_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appsensors_autogen.dir/ParseCache.txt"
  "appsensors_autogen"
  )
endif()
