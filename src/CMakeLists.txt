qt_add_library(sanar-style SHARED)
set_target_properties(sanar-style PROPERTIES VERSION ${PROJECT_VERSION} SOVERSION 0)

qt_add_qml_module(sanar-style
    URI Sanar.Style
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Sanar/Style
    QML_FILES
        qml/Icon.qml
        qml/IconButton.qml
    SOURCES
        Style.h
        Style.cpp
        ColorSet.h
        Palettes.h
        Palettes.cpp
        Theme.h
        Theme.cpp
        Icons.h
        Icons.cpp
        SeuratClient.h
        SeuratClient.cpp
)

qt_add_resources(sanar-style sanar_style_resources
    PREFIX /sanar/style
    BASE ${PROJECT_SOURCE_DIR}/resources
    FILES
        ${PROJECT_SOURCE_DIR}/resources/icons.txt
        ${PROJECT_SOURCE_DIR}/resources/fonts/RobotoFlex.ttf
        ${PROJECT_SOURCE_DIR}/resources/fonts/MaterialSymbolsRounded.ttf
        ${PROJECT_SOURCE_DIR}/resources/fonts/MaterialSymbolsRoundedFilled.ttf
        ${PROJECT_SOURCE_DIR}/resources/palettes/10-teal.json
        ${PROJECT_SOURCE_DIR}/resources/palettes/20-coral.json
        ${PROJECT_SOURCE_DIR}/resources/palettes/30-indigo.json
        ${PROJECT_SOURCE_DIR}/resources/palettes/40-green.json
)

target_include_directories(sanar-style PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/sanar-style>
)

target_link_libraries(sanar-style PUBLIC Qt6::Core Qt6::Gui Qt6::Quick Qt6::DBus)
