# Create PSI Fix - 移动式流体接口修复补丁

## 问题描述

在《黄铜协奏曲》等使用 Create 0.5.1 的整合包中，当列车到达站点时，静态结构的移动式流体接口可能无法正常伸出和传输流体。需要手动移动列车才能触发连接。

## 修复原理

本补丁使用 Mixin 技术修改 Create mod 的 `AbstractContraptionEntity.shouldActorTrigger` 方法，为移动式流体接口添加特殊处理：

- 当列车速度低于 0.1 时（接近停靠或已停靠），强制触发接口检测
- 即使 BlockPos 没有变化也能正常连接
- 不修改 Create mod 的任何文件，完全兼容整合包更新

## 编译步骤

### 前置要求

1. **JDK 17 或更高版本** - 你当前安装的 Java 25 已满足要求
2. **IntelliJ IDEA** - 你已经安装
3. **整合包中的 Create mod JAR 文件** - 需要从 Windows 机器复制

### 步骤 1: 获取 Create mod JAR

从你的 Windows 游戏目录复制 Create mod 文件到 Mac：

```bash
# Windows 路径（示例）：
# C:\Users\<用户名>\curseforge\minecraft\Instances\<整合包名>\mods\create-*.jar

# 复制到 Mac 后放到这里：
/Users/xiaoniaojun/Develop/CreatePSIFix/libs/
```

### 步骤 2: 修改 build.gradle

找到 `build.gradle` 中的这一行：

```groovy
// implementation fg.deobf("curse.maven:create-328085:4835191")
```

替换为：

```groovy
implementation fg.deobf(files("libs/create-<版本号>.jar"))
```

### 步骤 3: 在 IntelliJ IDEA 中打开项目

1. 打开 IntelliJ IDEA
2. File → Open → 选择 `/Users/xiaoniaojun/Develop/CreatePSIFix`
3. 等待 Gradle 同步完成（第一次会下载依赖，需要几分钟）

### 步骤 4: 编译

在 IntelliJ IDEA 的终端中运行：

```bash
./gradlew build
```

或者在命令行中：

```bash
cd /Users/xiaoniaojun/Develop/CreatePSIFix
./gradlew build
```

### 步骤 5: 获取编译后的文件

编译成功后，JAR 文件位于：

```
/Users/xiaoniaojun/Develop/CreatePSIFix/build/libs/createpsifix-1.0.0.jar
```

### 步骤 6: 安装到游戏

将 `createpsifix-1.0.0.jar` 复制到 Windows 游戏的 mods 文件夹：

```
C:\Users\<用户名>\curseforge\minecraft\Instances\<整合包名>\mods\
```

## 故障排除

### Gradle 下载失败

如果 Gradle Wrapper JAR 下载失败，手动下载：

```bash
cd /Users/xiaoniaojun/Develop/CreatePSIFix
curl -L https://services.gradle.org/distributions/gradle-8.1.1-bin.zip -o gradle.zip
unzip gradle.zip
```

### 找不到 Create mod 的类

确保已将整合包中的 Create JAR 文件放到 `libs/` 目录，并在 `build.gradle` 中正确引用。

### Java 版本问题

如果遇到 Java 版本问题，可以在 IDEA 中设置项目 SDK：
File → Project Structure → Project → SDK → 选择 JDK 17 或更高版本

### Mixin 未生效

检查游戏日志中是否有 "Create PSI Fix initialized" 消息。如果看到但修复无效，可能是整合包的 Create 版本差异较大。

## 技术细节

- **目标**: Create 0.5.1 for Minecraft 1.20.1 (Forge 47.2.20)
- **Mixin 目标**: `AbstractContraptionEntity.shouldActorTrigger`
- **修复逻辑**: 当检测到 `PortableStorageInterfaceMovement` 且 `CarriageContraption` 时，如果运动速度 < 0.1，强制返回 true

## 兼容性

- ✅ 与 Create 0.5.1 兼容
- ✅ 与《黄铜协奏曲》兼容
- ✅ 不修改任何原始文件，可安全卸载
- ⚠️ 需要测试与其他 Create addon 的兼容性

## 许可证

MIT License
