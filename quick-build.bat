@echo off
REM Create PSI Fix - Windows 快速构建脚本
REM 使用方法：双击运行或在命令提示符中执行 quick-build.bat

echo ======================================
echo Create PSI Fix - 快速构建脚本
echo ======================================
echo.

REM 检查 libs 目录
echo [1/5] 检查 Create mod JAR 文件...
if not exist "libs" mkdir libs
dir /b libs\*.jar >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到 Create mod JAR 文件
    echo.
    echo 请按照以下步骤操作：
    echo 1. 找到游戏的 mods 文件夹
    echo    路径: C:\Users\你的用户名\curseforge\minecraft\Instances\整合包名\mods\
    echo 2. 复制 create-*.jar 文件到本项目的 libs\ 目录
    echo 3. 编辑 build.gradle 文件，取消注释并更新依赖路径
    echo 4. 重新运行此脚本
    echo.
    pause
    exit /b 1
)

for %%f in (libs\*.jar) do set CREATE_JAR=%%f
echo [成功] 找到 Create JAR: %CREATE_JAR%
echo.

REM 检查 Java 版本
echo [2/5] 检查 Java 版本...
java -version 2>&1 | findstr "version" >nul
if errorlevel 1 (
    echo [错误] 未找到 Java
    echo 请安装 JDK 17 或更高版本
    echo 下载地址: https://adoptium.net/temurin/releases/?version=17
    pause
    exit /b 1
)
java -version
echo.

REM 清理旧的构建
echo [3/5] 清理旧的构建文件...
call gradlew.bat clean
if errorlevel 1 (
    echo [错误] 清理失败
    pause
    exit /b 1
)
echo [成功] 清理完成
echo.

REM 构建项目
echo [4/5] 开始构建项目（首次运行会下载依赖，需要几分钟）...
call gradlew.bat build --no-daemon
if errorlevel 1 (
    echo [错误] 构建失败，请查看上面的错误信息
    pause
    exit /b 1
)
echo [成功] 构建完成
echo.

REM 检查输出
echo [5/5] 检查构建结果...
if exist "build\libs\createpsifix-1.0.0.jar" (
    echo [成功] 构建成功！
    echo.
    echo ======================================
    echo 输出文件：
    echo %cd%\build\libs\createpsifix-1.0.0.jar
    echo.
    for %%A in (build\libs\createpsifix-1.0.0.jar) do echo 文件大小：%%~zA 字节
    echo ======================================
    echo.
    echo 下一步：
    echo 1. 将 createpsifix-1.0.0.jar 复制到游戏的 mods 文件夹
    echo 2. 启动游戏测试
    echo 3. 查看游戏日志确认 mod 已加载
    echo.
) else (
    echo [错误] 构建失败，未找到输出文件
    pause
    exit /b 1
)

pause
