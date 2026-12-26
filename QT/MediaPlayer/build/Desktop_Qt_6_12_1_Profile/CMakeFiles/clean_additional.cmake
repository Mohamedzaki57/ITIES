# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "RelWithDebInfo")
  file(REMOVE_RECURSE
  "CMakeFiles/appMediaPlayer_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appMediaPlayer_autogen.dir/ParseCache.txt"
  "appMediaPlayer_autogen"
  )
endif()
