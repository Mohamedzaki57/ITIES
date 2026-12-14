# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appSmartHome_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appSmartHome_autogen.dir/ParseCache.txt"
  "appSmartHome_autogen"
  )
endif()
