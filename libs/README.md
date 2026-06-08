# libs 目录说明

## 📦 这个目录用于存放什么？

这个目录用于存放 **Create mod 的 JAR 文件**，用于编译时的依赖。

## 🔍 从哪里获取 Create JAR？

### Windows 用户

从你的游戏安装目录复制：

```
C:\Users\<用户名>\curseforge\minecraft\Instances\<整合包名>\mods\create-*.jar
```

例如：
- `create-1.20.1-0.5.1.f.jar`
- `create-mc1.20.1_v0.5.1f.jar`

### Mac 用户

如果你是从 Windows 传输到 Mac 开发，放置到：

```
/Users/xiaoniaojun/Develop/CreatePSIFix/libs/create-*.jar
```

## ⚙️ 配置 build.gradle

将 JAR 文件放到这个目录后，编辑项目根目录的 `build.gradle` 文件：

找到 dependencies 部分（约第 34 行）：

```groovy
dependencies {
    minecraft 'net.minecraftforge:forge:1.20.1-47.2.20'

    // 取消下面的注释，并修改为你的实际文件名
    implementation fg.deobf(files("libs/create-1.20.1-0.5.1.f.jar"))

    annotationProcessor 'org.spongepowered:mixin:0.8.5:processor'
}
```

## ⚠️ 注意事项

1. **文件名必须完全匹配**（包括大小写和版本号）
2. **只放一个 Create JAR 文件**（避免冲突）
3. **确保是 1.20.1 版本的 Create 0.5.1**

## ✅ 验证

放置文件后，目录结构应该是：

```
CreatePSIFix/
├── libs/
│   └── create-1.20.1-0.5.1.f.jar  ← 你的 Create JAR
├── src/
├── build.gradle
└── ...
```

## 🚫 为什么这个文件不在 Git 中？

Create mod 是第三方软件，受版权保护。我们不能将其包含在 Git 仓库中。你需要从你自己的游戏安装中获取。

---

**准备好后，运行 `quick-build.bat` (Windows) 或 `./quick-build.sh` (Mac/Linux) 来编译项目。**
