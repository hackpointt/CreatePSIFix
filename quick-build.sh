#!/bin/bash

# Create PSI Fix - 快速构建脚本
# 使用方法：./quick-build.sh

set -e  # 遇到错误立即退出

echo "======================================"
echo "Create PSI Fix - 快速构建脚本"
echo "======================================"
echo ""

# 检查 libs 目录
echo "[1/5] 检查 Create mod JAR 文件..."
if [ ! -d "libs" ] || [ -z "$(ls -A libs/*.jar 2>/dev/null)" ]; then
    echo "❌ 错误：未找到 Create mod JAR 文件"
    echo ""
    echo "请按照以下步骤操作："
    echo "1. 从 Windows 游戏目录复制 Create mod JAR 文件"
    echo "   路径: C:\\Users\\<用户名>\\curseforge\\minecraft\\Instances\\<整合包>\\mods\\create-*.jar"
    echo "2. 放到本项目的 libs/ 目录"
    echo "3. 更新 build.gradle 中的依赖配置"
    echo ""
    exit 1
fi

CREATE_JAR=$(ls libs/*.jar | head -1)
echo "✅ 找到 Create JAR: $CREATE_JAR"
echo ""

# 检查 Java 版本
echo "[2/5] 检查 Java 版本..."
JAVA_VERSION=$(java -version 2>&1 | head -1 | cut -d'"' -f2 | cut -d'.' -f1)
echo "当前 Java 版本: $JAVA_VERSION"

if [ "$JAVA_VERSION" -lt 17 ]; then
    echo "❌ 错误：需要 Java 17 或更高版本"
    echo "请安装 JDK 17: brew install openjdk@17"
    exit 1
fi
echo "✅ Java 版本符合要求"
echo ""

# 清理旧的构建
echo "[3/5] 清理旧的构建文件..."
./gradlew clean
echo "✅ 清理完成"
echo ""

# 构建项目
echo "[4/5] 开始构建项目..."
./gradlew build --no-daemon
echo "✅ 构建完成"
echo ""

# 检查输出
echo "[5/5] 检查构建结果..."
if [ -f "build/libs/createpsifix-1.0.0.jar" ]; then
    echo "✅ 构建成功！"
    echo ""
    echo "======================================"
    echo "输出文件："
    echo "$(pwd)/build/libs/createpsifix-1.0.0.jar"
    echo ""
    echo "文件大小：$(du -h build/libs/createpsifix-1.0.0.jar | cut -f1)"
    echo "======================================"
    echo ""
    echo "下一步："
    echo "1. 将 createpsifix-1.0.0.jar 复制到 Windows 游戏的 mods 文件夹"
    echo "2. 启动游戏测试"
    echo "3. 查看游戏日志确认 mod 已加载"
    echo ""
else
    echo "❌ 构建失败，请查看上面的错误信息"
    exit 1
fi
