# Create PSI Fix - 开发环境配置指南

## 当前状态

✅ 项目结构已创建
✅ Gradle 配置已完成
✅ Mixin 代码已编写
⚠️ 需要从整合包获取 Create mod JAR

## 下一步操作

### 1. 从 Windows 获取 Create mod 文件

你需要从你的 Windows 游戏机器上获取整合包使用的 Create mod JAR 文件。

**Windows 路径示例**：
```
C:\Users\<你的用户名>\curseforge\minecraft\Instances\<整合包名称>\mods\
```

找到类似这样的文件：
- `create-1.20.1-0.5.1.f.jar`
- `create-mc1.20.1_v0.5.1f.jar`

**传输方式**：
1. 通过网络共享
2. 使用 U 盘
3. 通过云存储（OneDrive/Google Drive/iCloud）
4. 使用文件传输工具（如 SCP）

**Mac 目标位置**：
```
/Users/xiaoniaojun/Develop/CreatePSIFix/libs/create-<版本>.jar
```

### 2. 创建 libs 目录

```bash
mkdir -p /Users/xiaoniaojun/Develop/CreatePSIFix/libs
```

### 3. 更新 build.gradle 依赖

将 Create JAR 文件复制到 `libs/` 后，编辑 `build.gradle` 的 dependencies 部分：

**找到这一行**：
```groovy
// implementation fg.deobf("curse.maven:create-328085:4835191") // Create 0.5.1f for 1.20.1
```

**替换为**（使用实际的文件名）：
```groovy
implementation fg.deobf(files("libs/create-1.20.1-0.5.1.f.jar"))
```

### 4. 在 IntelliJ IDEA 中打开项目

1. 启动 IntelliJ IDEA
2. 选择 **File → Open**
3. 导航到 `/Users/xiaoniaojun/Develop/CreatePSIFix`
4. 点击 **Open**
5. 等待 Gradle 同步（可能需要 5-10 分钟）

**首次同步会下载**：
- Gradle 8.1.1
- Minecraft Forge 47.2.20
- Minecraft 1.20.1 相关库
- Mixin 库

### 5. 编译项目

**在 IDEA 终端中运行**：
```bash
./gradlew build
```

**或者使用 IDEA 的 Gradle 面板**：
1. 右侧打开 Gradle 面板
2. 展开 createpsifix → Tasks → build
3. 双击 `build`

### 6. 测试编译结果

编译成功后，检查输出：
```bash
ls -lh build/libs/
```

你应该看到：
- `createpsifix-1.0.0.jar` （最终的 mod 文件）

## 可能的问题和解决方案

### 问题 1: Gradle Wrapper JAR 缺失

如果看到 "gradle-wrapper.jar not found" 错误：

```bash
cd /Users/xiaoniaojun/Develop/CreatePSIFix
curl -L https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar \
  -o gradle/wrapper/gradle-wrapper.jar
```

### 问题 2: Java 版本不匹配

你当前有 Java 25，但 Minecraft 1.20.1 需要 Java 17。可能需要安装 JDK 17：

```bash
# 使用 Homebrew 安装 Java 17
brew install openjdk@17

# 或者下载 Temurin JDK 17
# https://adoptium.net/temurin/releases/?version=17
```

然后在 IDEA 中设置：
- File → Project Structure → Project → SDK → 选择 JDK 17

### 问题 3: 找不到 Create 的类

错误示例：
```
cannot find symbol: class AbstractContraptionEntity
```

**解决方法**：
1. 确认 Create JAR 已放入 `libs/` 目录
2. 确认 `build.gradle` 中的依赖路径正确
3. 在 IDEA 中刷新 Gradle：右键项目 → Gradle → Reload Gradle Project

### 问题 4: Mixin 配置错误

如果编译时提示 Mixin 相关错误，检查：
1. `createpsifix.mixins.json` 文件是否在 `src/main/resources/` 下
2. Mixin 类的 `@Mixin` 注解中 `remap = false` 是否设置
3. 方法签名是否与目标方法匹配

## 验证编译结果

编译成功后，可以检查 JAR 文件内容：

```bash
cd /Users/xiaoniaojun/Develop/CreatePSIFix/build/libs
jar tf createpsifix-1.0.0.jar | grep -E "(mixin|META-INF)"
```

应该看到：
- `META-INF/mods.toml`
- `createpsifix.mixins.json`
- `com/createpsifix/mixin/AbstractContraptionEntityMixin.class`

## 部署到游戏

将编译好的 `createpsifix-1.0.0.jar` 复制到 Windows 机器的 mods 目录：

```
C:\Users\<用户名>\curseforge\minecraft\Instances\<整合包名>\mods\createpsifix-1.0.0.jar
```

启动游戏，查看日志中是否有：
```
[CreatePSIFix] Create PSI Fix initialized - Fixing portable storage interface train detection
```

## 开发者注意事项

如果需要修改代码：

1. **修改 Mixin 逻辑**：编辑 `AbstractContraptionEntityMixin.java`
2. **调整触发条件**：修改 `motionLength < 0.1` 这个阈值
3. **添加日志**：在 Mixin 中使用 `CreatePSIFix.LOGGER.info(...)`
4. **重新编译**：`./gradlew build`

## 性能考虑

当前修复方案的性能影响：
- ✅ 只在低速时触发额外检测
- ✅ 不影响高速运行的列车
- ✅ 单次注入，运行时开销极小

## 联系和反馈

如果遇到问题或需要调整，请参考：
- 原始问题分析：`/Users/xiaoniaojun/Develop/Create/移动式流体接口问题分析.md`
- Create 源码：当前目录的 Create 分支
