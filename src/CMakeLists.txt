qt_add_library(sanar-style SHARED)
set_target_properties(sanar-style PROPERTIES VERSION ${PROJECT_VERSION} SOVERSION 0)

set_source_files_properties(qml/Tokens.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)
set_source_files_properties(qml/Type.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(sanar-style
    URI Sanar.Style
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Sanar/Style
    QML_FILES
        qml/Type.qml
        qml/Icon.qml
        qml/DropdownButton.qml
        qml/Pressable.qml
        qml/IconButton.qml
        qml/PillButton.qml
        qml/Slider.qml
        qml/StateLayer.qml
        qml/Tokens.qml
        qml/Button.qml
        qml/ConnectedButtonGroup.qml
        qml/GroupedList.qml
        qml/GroupedListRow.qml
        qml/CompactNavigationBar.qml
        qml/FabMenu.qml
        qml/WavyProgress.qml
        qml/LargeTopAppBar.qml
        qml/Avatar.qml
        qml/WindowControls.qml
        qml/EmptyState.qml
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

set(SANAR_STYLE_QMLDIR ${CMAKE_INSTALL_LIBDIR}/qt6/qml CACHE STRING "QML import directory, relative to the install prefix")
set(module_dir ${SANAR_STYLE_QMLDIR}/Sanar/Style)
file(RELATIVE_PATH libdir_from_module "${CMAKE_INSTALL_PREFIX}/${module_dir}" "${CMAKE_INSTALL_FULL_LIBDIR}")
set_target_properties(sanar-styleplugin PROPERTIES INSTALL_RPATH "$ORIGIN/${libdir_from_module}")

install(TARGETS sanar-style EXPORT SanarStyleTargets
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/sanar-style)
install(TARGETS sanar-styleplugin LIBRARY DESTINATION ${module_dir})
install(FILES
    ${CMAKE_BINARY_DIR}/qml/Sanar/Style/qmldir
    ${CMAKE_BINARY_DIR}/qml/Sanar/Style/sanar-style.qmltypes
    DESTINATION ${module_dir})
install(FILES
    Style.h
    ColorSet.h
    Palettes.h
    Theme.h
    Icons.h
    SeuratClient.h
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/sanar-style)

include(CMakePackageConfigHelpers)
set(cmake_dir ${CMAKE_INSTALL_LIBDIR}/cmake/SanarStyle)
configure_package_config_file(${PROJECT_SOURCE_DIR}/cmake/SanarStyleConfig.cmake.in
    ${PROJECT_BINARY_DIR}/SanarStyleConfig.cmake
    INSTALL_DESTINATION ${cmake_dir})
write_basic_package_version_file(${PROJECT_BINARY_DIR}/SanarStyleConfigVersion.cmake
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY SameMajorVersion)
install(EXPORT SanarStyleTargets NAMESPACE SanarStyle:: FILE SanarStyleTargets.cmake
    DESTINATION ${cmake_dir})
install(FILES
    ${PROJECT_BINARY_DIR}/SanarStyleConfig.cmake
    ${PROJECT_BINARY_DIR}/SanarStyleConfigVersion.cmake
    DESTINATION ${cmake_dir})
