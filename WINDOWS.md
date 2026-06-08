# Create PSI Fix - Windows 编译指南

## 🎯 快速开始（5 分钟完成）

### 前置要求

1. ✅ Git（已通过 `gh` 克隆）
2. ⚠️ JDK 17 或更高版本（需要检查）
3. ✅ 整合包安装（你已经在玩游戏）

### 第一步：克隆项目

在命令提示符或 PowerShell 中运行：

```bash
cd C:\Users\你的用户名\Documents
git clone https://github.com/hackpointt/CreatePSIFix.git
cd CreatePSIFix
```

或直接下载 ZIP：
- 访问 https://github.com/hackpointt/CreatePSIFix
- 点击 "Code" → "Download ZIP"
- 解压到任意位置

### 第二步：检查 Java 版本

打开命令提示符，输入：

```bash
java -version
```

**需要看到**: `version "17"` 或更高（如 `version "21"`）

**如果版本太低或未安装**：
1. 下载 JDK 17: https://adoptium.net/temurin/releases/?version=17
2. 选择 Windows x64 的 `.msi` 安装包
3. 安装后重启命令提示符

### 第三步：复制 Create mod JAR

**找到游戏的 mods 文件夹**：

```
C:\Users\你的用户名\curseforge\minecraft\Instances\整合包名称\mods\
```

例如：
```
C:\Users\张三\curseforge\minecraft\Instances\brass-concerto-1.20.1\mods\
```

**找到 Create JAR 文件**，类似这些名字：
- `create-1.20.1-0.5.1.f.jar`
- `create-mc1.20.1_v0.5.1f.jar`

**复制到项目的 libs 文件夹**：

```
CreatePSIFix\libs\create-1.20.1-0.5.1.f.jar
```

### 第四步：更新配置文件

1. 用记事本打开 `build.gradle`
2. 找到第 34 行左右（在 dependencies 部分）：

```groovy
// implementation fg.deobf("curse.maven:create-328085:4835191") // Create 0.5.1f for 1.20.1
```

3. 在下面添加一行（使用你实际的文件名）：

```groovy
implementation fg.deobf(files("libs/create-1.20.1-0.5.1.f.jar"))
```

保存文件。

### 第五步：编译！

**方式 A - 双击运行**（推荐）：

直接双击 `quick-build.bat`

**方式 B - 命令行**：

```bash
cd CreatePSIFix
quick-build.bat
```

**首次编译会**：
- 下载 Gradle（约 100 MB）
- 下载 Minecraft 和 Forge 依赖（约 200 MB）
- 编译项目

**预计时间**: 5-15 分钟（取决于网络速度）

### 第六步：安装到游戏

编译成功后，你会看到：

```
输出文件：
C:\...\CreatePSIFix\build\libs\createpsifix-1.0.0.jar
```

**复制这个文件**到游戏的 mods 文件夹：

```
C:\Users\你的用户名\curseforge\minecraft\Instances\整合包名称\mods\createpsifix-1.0.0.jar
```

### 第七步：测试

1. 启动游戏
2. 查看日志文件：`logs\latest.log`
3. 搜索 "CreatePSIFix"，应该能看到：
   ```
   [CreatePSIFix] Create PSI Fix initialized - Fixing portable storage interface train detection
   ```
4. 进入游戏测试你的 3 层流体储罐列车站

## 🔧 故障排除

### 问题 1: "java 不是内部或外部命令"

**原因**: Java 未安装或未添加到 PATH

**解决**:
1. 下载安装 JDK 17: https://adoptium.net/temurin/releases/?version=17
2. 安装时确保勾选 "Add to PATH"
3. 重启命令提示符

### 问题 2: "找不到 create 的类"

**原因**: Create JAR 未正确配置

**解决**:
1. 确认 `libs\` 文件夹中有 Create JAR
2. 确认 `build.gradle` 中的路径正确
3. 确保文件名完全匹配（包括大小写）

### 问题 3: 编译卡住或超时

**原因**: 网络连接问题

**解决**:
1. 检查网络连接
2. 如果使用 VPN，尝试关闭
3. 重新运行 `quick-build.bat`

### 问题 4: Gradle 版本错误

**解决**:
```bash
gradlew.bat wrapper --gradle-version=8.1.1
```

### 问题 5: 内存不足

**解决**: 编辑 `gradle.properties`，增加内存：

```properties
org.gradle.jvmargs=-Xmx4G
```

## 📂 项目结构

```
CreatePSIFix/
├── src/                          # 源代码
│   └── main/
│       ├── java/                 # Java 代码
│       │   └── com/createpsifix/
│       │       ├── CreatePSIFix.java              # 主类
│       │       └── mixin/
│       │           └── AbstractContraptionEntityMixin.java  # 核心修复
│       └── resources/            # 资源文件
│           ├── META-INF/
│           │   └── mods.toml     # Mod 信息
│           └── createpsifix.mixins.json  # Mixin 配置
├── libs/                         # 放置 Create JAR 的地方
├── build.gradle                  # 构建配置
├── quick-build.bat               # Windows 快速构建脚本
├── gradlew.bat                   # Gradle 启动脚本
└── README.md                     # 文档
```

## 🎮 测试清单

编译并安装后，测试以下场景：

- [ ] Mod 加载成功（日志中有 CreatePSIFix 消息）
- [ ] 列车到站自动连接流体接口
- [ ] 3 层流体储罐全部正常工作
- [ ] 不需要手动移动列车
- [ ] 流体正常传输（甲烷、汽油、柴油）

## 🌐 网络资源

- **GitHub 仓库**: https://github.com/hackpointt/CreatePSIFix
- **Create Wiki**: https://github.com/Creators-of-Create/Create/wiki
- **问题报告**: https://github.com/hackpointt/CreatePSIFix/issues

## 💡 进阶：修改行为

如果需要调整修复的触发条件，编辑：

`src/main/java/com/createpsifix/mixin/AbstractContraptionEntityMixin.java`

找到第 48 行：

```java
if (motionLength < 0.1) {  // ← 调整这个阈值
```

可以改为：
- `0.05` - 更严格（只在几乎静止时触发）
- `0.2` - 更宽松（低速时也触发）

修改后重新运行 `quick-build.bat`。

## 📞 需要帮助？

如果遇到问题：

1. 查看 `SETUP.md` 获取详细配置指南
2. 查看 `PROJECT_SUMMARY.md` 了解项目详情
3. 在 GitHub 上提交 Issue: https://github.com/hackpointt/CreatePSIFix/issues

---

**祝你游戏愉快！🚂💧**
