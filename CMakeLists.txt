# 1. 指定 CMake 最低版本（VS2022 建议 3.15+，兼容即可）
cmake_minimum_required(VERSION 3.15)

# 2. 项目名称（自定义，比如 SFML_CMake_Demo）
project(SoulKnight)

# 3. 设置 C++ 标准（SFML 建议 C++17，兼容 C++11/14 也可）
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON) # 强制使用指定的 C++ 标准

# 4. 定位 SFML 库（关键步骤）
# 4.1 告诉 CMake SFML 的头文件目录
include_directories(${PROJECT_SOURCE_DIR}/3rdparty/SFML/include)
# 4.2 告诉 CMake SFML 的库文件目录（区分 Debug/Release，适配 Windows）
link_directories(${PROJECT_SOURCE_DIR}/3rdparty/SFML/lib)

# 5. 添加可执行文件（把 src 下的 main.cpp 编译成可执行文件）
# 格式：add_executable(可执行文件名称 源代码路径)
add_executable(${PROJECT_NAME} ${PROJECT_SOURCE_DIR}/src/main.cpp)

# 6. 链接 SFML 库（关键：区分 Debug/Release 版本，避免链接错误）
# Windows 下 SFML 的 Debug 库带 -d 后缀，Release 不带
if (CMAKE_BUILD_TYPE STREQUAL "Debug")
    # Debug 模式链接带 -d 的库
    target_link_libraries(${PROJECT_NAME} 
        sfml-graphics-d.lib
        sfml-window-d.lib
        sfml-system-d.lib
    )
else()
    # Release 模式链接不带后缀的库
    target_link_libraries(${PROJECT_NAME} 
        sfml-graphics.lib
        sfml-window.lib
        sfml-system.lib
    )
endif()

# 7. 自动复制 SFML 的 DLL 到可执行文件目录（Windows 必备！）
# 作用：运行程序时不用手动复制 DLL，CMake 编译后自动拷贝
if (WIN32)
    # 定义 SFML 的 bin 目录路径
    set(SFML_BIN_DIR ${PROJECT_SOURCE_DIR}/3rdparty/SFML/bin)
    
    # Debug 模式拷贝带 -d 的 DLL
    add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
        "${SFML_BIN_DIR}/sfml-graphics-d-3.dll"
        "${SFML_BIN_DIR}/sfml-window-d-3.dll"
        "${SFML_BIN_DIR}/sfml-system-d-3.dll"
        $<TARGET_FILE_DIR:${PROJECT_NAME}> # 可执行文件输出目录
    )
    
    # Release 模式拷贝不带后缀的 DLL（可选，如需编译 Release 则保留）
    add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
        "${SFML_BIN_DIR}/sfml-graphics-3.dll"
        "${SFML_BIN_DIR}/sfml-window-3.dll"
        "${SFML_BIN_DIR}/sfml-system-3.dll"
        $<TARGET_FILE_DIR:${PROJECT_NAME}>
        # 只在 Release 模式执行该命令
        $<$<CONFIG:Release>:>
    )
endif()