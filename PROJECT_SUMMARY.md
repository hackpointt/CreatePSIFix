# Create PSI Fix - 项目总结

## ✅ 已完成的工作

### 1. 项目结构
```
CreatePSIFix/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── createpsifix/
│       │           ├── CreatePSIFix.java          # 主 Mod 类
│       │           └── mixin/
│       │               └── AbstractContraptionEntityMixin.java  # 核心修复代码
│       └── resources/
│           ├── META-INF/
│           │   └── mods.toml                      # Mod 元数据
│           └── createpsifix.mixins.json           # Mixin 配置
├── gradle/
│   └── wrapper/
│       └── gradle-wrapper.properties              # Gradle Wrapper 配置
├── build.gradle                                   # 构建配置
├── settings.gradle                                # Gradle 设置
├── gradle.properties                              # Gradle 属性
├── gradlew                                        # Unix 构建脚本
├── quick-build.sh                                 # 快速构建脚本
├── README.md                                      # 使用说明
├── SETUP.md                                       # 详细配置指南
└── .gitignore                                     # Git 忽略文件
```

### 2. 核心功能

**Mixin 注入点**: `AbstractContraptionEntity.shouldActorTrigger`

**修复逻辑**:
```java
// 当检测到以下条件时强制触发接口检测：
1. Actor 是 PortableStorageInterfaceMovement
2. Contraption 是 CarriageContraption（列车）
3. 运动速度 < 0.1（低速或停止）

→ 强制返回 true，触发 visitNewPosition
→ 静态接口能够正常检测和连接
```

### 3. 技术栈

- **Minecraft**: 1.20.1
- **Forge**: 47.2.20
- **Java**: 17+
- **Gradle**: 8.1.1
- **Mixin**: 0.8.5

## ⚠️ 待完成的步骤

### 必须完成（才能编译）

1. **从 Windows 获取 Create JAR**
   - 路径: `C:\Users\<用户名>\curseforge\minecraft\Instances\<整合包名>\mods\create-*.jar`
   - 复制到: `/Users/xiaoniaojun/Develop/CreatePSIFix/libs/`

2. **更新 build.gradle 依赖**
   - 打开 `build.gradle`
   - 找到第 34 行左右的注释行
   - 取消注释并修改为实际的 JAR 文件名：
   ```groovy
   implementation fg.deobf(files("libs/create-<实际版本>.jar"))
   ```

3. **首次构建（下载依赖）**
   ```bash
   cd /Users/xiaoniaojun/Develop/CreatePSIFix
   ./gradlew build
   ```
   - 首次运行会下载 Gradle 和所有依赖（约 5-10 分钟）
   - 需要稳定的网络连接

### 可选（推荐）

1. **在 IntelliJ IDEA 中打开项目**
   - 更好的代码提示和调试
   - 可视化的 Gradle 面板
   - 方便修改和测试

2. **安装 JDK 17**（如果编译时遇到 Java 版本问题）
   ```bash
   brew install openjdk@17
   ```

## 🚀 快速开始

### 方案 A: 命令行编译（最快）

```bash
# 1. 放置 Create JAR 到 libs/
cp /path/to/create-xxx.jar /Users/xiaoniaojun/Develop/CreatePSIFix/libs/

# 2. 编辑 build.gradle，更新依赖路径

# 3. 运行快速构建脚本
cd /Users/xiaoniaojun/Develop/CreatePSIFix
./quick-build.sh
```

### 方案 B: 使用 IntelliJ IDEA（推荐）

```bash
# 1. 放置 Create JAR
# 2. 在 IDEA 中打开项目
# 3. 等待 Gradle 同步
# 4. 右键 build.gradle → Run 'build'
```

## 📋 编译后的检查清单

编译成功后，验证以下内容：

- [ ] 生成了 `build/libs/createpsifix-1.0.0.jar`
- [ ] JAR 文件大小合理（约 10-50 KB）
- [ ] 解压检查包含 `createpsifix.mixins.json`
- [ ] 解压检查包含 `META-INF/mods.toml`
- [ ] 解压检查包含 Mixin 类文件

**验证命令**:
```bash
jar tf build/libs/createpsifix-1.0.0.jar | grep -E "(mixin|META-INF)"
```

## 🎮 游戏中测试

### 安装

1. 将 `createpsifix-1.0.0.jar` 复制到 Windows 游戏的 mods 文件夹
2. 启动游戏

### 验证加载

查看游戏日志（`logs/latest.log`）中是否有：
```
[CreatePSIFix] Create PSI Fix initialized - Fixing portable storage interface train detection
```

### 测试场景

1. **基础测试**: 创建一个带移动式流体接口的列车和静态站点
2. **停靠测试**: 让列车自动驶向站点并完全停止
3. **观察**: 静态接口是否正确伸出并开始传输流体
4. **多层测试**: 测试你的 3 层流体储罐设置

### 预期结果

- ✅ 列车到站后静态接口自动伸出
- ✅ 流体传输正常开始
- ✅ 不需要手动移动列车

## 🐛 故障排除

### 编译失败

**错误**: `Could not find create classes`
- **原因**: Create JAR 未正确配置
- **解决**: 检查 `libs/` 目录和 `build.gradle` 配置

**错误**: `Unsupported class file major version`
- **原因**: Java 版本不匹配
- **解决**: 安装 JDK 17

### Mod 未加载

**症状**: 日志中没有 "CreatePSIFix" 消息
- **检查**: JAR 文件是否在 mods 文件夹
- **检查**: Forge 版本是否匹配（需要 47.x）
- **检查**: 是否与其他 Mixin mod 冲突

### 修复无效

**症状**: Mod 加载了但问题依然存在
- **可能原因**: 整合包的 Create 版本差异过大
- **调整**: 修改 `AbstractContraptionEntityMixin.java` 中的速度阈值
- **日志**: 添加调试日志查看实际运动速度

## 📝 进一步定制

如果需要调整修复行为，编辑 `AbstractContraptionEntityMixin.java`:

```java
// 调整速度阈值（当前是 0.1）
if (motionLength < 0.1) {  // ← 修改这个值
    cir.setReturnValue(true);
}

// 添加日志以调试
CreatePSIFix.LOGGER.info("PSI check: speed={}, triggered={}", 
    motionLength, motionLength < 0.1);
```

## 🔗 相关文档

- **问题分析报告**: `/Users/xiaoniaojun/Develop/Create/移动式流体接口问题分析.md`
- **详细配置指南**: `SETUP.md`
- **使用说明**: `README.md`
- **Create 源码**: `/Users/xiaoniaojun/Develop/Create/`

## 💡 工作原理简述

1. **问题**: 列车精确停靠时，`shouldActorTrigger` 返回 false
2. **结果**: `visitNewPosition` 未被调用，接口未检测
3. **修复**: Mixin 拦截 `shouldActorTrigger` 的返回值
4. **特殊处理**: 对于 PSI + 列车 + 低速，强制返回 true
5. **效果**: 即使列车停止也能正确触发接口检测

## 📊 性能影响

- **运行时开销**: 几乎为零（单个条件检查）
- **只在必要时触发**: 仅影响低速或停止的列车
- **不影响其他功能**: 其他 Actor 行为不变

## 🎉 完成状态

**当前进度**: 95% 完成

**剩余工作**:
- [ ] 获取 Create JAR 文件
- [ ] 首次编译
- [ ] 游戏中测试

**预计时间**: 10-30 分钟（取决于网络速度和文件传输）

---

**祝编译顺利！如有问题，请查看 SETUP.md 获取详细故障排除指南。**
