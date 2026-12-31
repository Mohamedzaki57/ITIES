cmake_minimum_required(VERSION 3.16)

project(
  SmartHome
  VERSION 0.1
  LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
  add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appSmartHome main.cpp)

set_source_files_properties(GLB.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

set_target_properties(appSmartHome PROPERTIES AUTORCC ON)

target_sources(appSmartHome PRIVATE)

file(
  GLOB_RECURSE ICON_FILE
  RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
  icons/*.svg)
file(
  GLOB_RECURSE IMAGE_FILE
  RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
  images/*)

set_source_files_properties(Globals.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(
  appSmartHome
  URI
  SmartHome
  QML_FILES
  Main.qml
  LeftBar.qml
  SmartMain.qml
  TopBar.qml
  BottomBar.qml
  CenRec.qml
  Globals.qml
  Pages/Roomspage.qml
  RESOURCES
  ${ICON_FILE}
  ${IMAGE_FILE})

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1. If
# you are developing for iOS or macOS you should consider setting an explicit,
# fixed bundle identifier manually though.
set_target_properties(
  appSmartHome
  PROPERTIES # MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appSmartHome
             MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
             MACOSX_BUNDLE_SHORT_VERSION_STRING
             ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
             MACOSX_BUNDLE TRUE
             WIN32_EXECUTABLE TRUE)

target_link_libraries(appSmartHome PRIVATE Qt6::Quick)

install(
  TARGETS appSmartHome
  BUNDLE DESTINATION .
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
