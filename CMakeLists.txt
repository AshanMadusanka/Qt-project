cmake_minimum_required(VERSION 3.16)

project(QtEX1 VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appQtEX1
    main.cpp
)

qt_add_qml_module(appQtEX1
    URI QtEX1
    QML_FILES
        Main.qml
        QML_FILES ui/BottomBar/BottomBar.qml
        QML_FILES ui/RightSide/RightSide.qml
        QML_FILES ui/LeftSide/LeftSide.qml
        RESOURCES "ui/assets/Carmockup.png"
        RESOURCES ui/assets/car1.jpg
        RESOURCES ui/assets/car1.jpg
        RESOURCES ui/assets/car_50px.png
        SOURCES Controllers/system.h Controllers/system.cpp
        RESOURCES ui/assets/lock_480px.png ui/assets/padlock_480px.png
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appQtEX1 PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appQtEX1
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appQtEX1
    PRIVATE Qt6::Quick
)

install(TARGETS appQtEX1
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
