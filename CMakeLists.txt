cmake_minimum_required(VERSION 3.16)

project(MyThings VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.9 COMPONENTS Quick QuickControls2 REQUIRED)

qt_policy(SET QTP0001 NEW)
qt_policy(SET QTP0004 NEW)

qt_add_executable(appMyThings
        main.cpp
)

qt_add_qml_module(appMyThings
        URI MyThings
        VERSION 1.0
        QML_FILES
            Main.qml
            components/Menu.qml
            components/MenuButton.qml
        RESOURCES
            assets/comic_bubble_24dp.svg
            assets/album_24dp.svg
)

set_target_properties(appMyThings PROPERTIES
        MACOSX_BUNDLE_GUI_IDENTIFIER my.example.com
        MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
        MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
        MACOSX_BUNDLE TRUE
        WIN32_EXECUTABLE TRUE
)

target_compile_definitions(appMyThings
        PRIVATE $<$<OR:$<CONFIG:Debug>,$<CONFIG:RelWithDebInfo>>:QT_QML_DEBUG>)
target_link_libraries(appMyThings
        PRIVATE Qt6::Quick Qt6::QuickControls2)