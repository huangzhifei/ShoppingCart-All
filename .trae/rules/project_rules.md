# 项目规则：ShoppingCart-All

> 本文件由 Trae 项目规则自动加载，每轮对话生效。请优先遵守这里的约定；与全局规则冲突时以本文件为准。

## 1. 项目定位

跨端购物车示例项目。同一产品需求用不同技术栈分别实现，**各端代码按目录隔离，互不共享源码**。

```
ShoppingCart-All/
├── ShoppingCart-iOS/       # Swift + UIKit，纯代码 UI
├── ShoppingCart-Android/   # Kotlin，工程待创建
└── README.md               # 全局约定
```

## 2. 目录边界（硬性）

- 改动只落在任务所属端的目录内：iOS 任务只动 `ShoppingCart-iOS/`，Android 任务只动 `ShoppingCart-Android/`。
- 禁止跨端引用源码（不要从 iOS 目录 import Android 的文件，反之亦然）。
- 需要在多端复用的内容（接口协议、模型字段、文案、设计规范）写到根目录 `docs/`，不要复制代码。
- 新增端：建 `ShoppingCart-<Platform>/`，内含该端完整可构建工程 + 本端 `README.md`，并同步更新根 `README.md` 的状态表。

## 3. 各端技术栈与入口

### ShoppingCart-iOS
- 语言/Framework：Swift 5、UIKit；**纯代码 UI，禁止使用 Main.storyboard 作为启动入口**（`LaunchScreen.storyboard` 仅作启动图）
- 启动链路：`AppDelegate` → `UIApplicationSceneManifest` → `SceneDelegate` → `ViewController`
- Bundle ID：`com.hzf.ShoppingCart.iOS`；Deployment Target：iOS 27.2；设备：iPhone + iPad
- 工程文件是新版 JSON 格式（`ShoppingCart.xcodeproj/project.xcproj`），需要 Xcode 26+
- 构建：`xcodebuild -project ShoppingCart.xcodeproj -scheme ShoppingCart -destination 'generic/platform=iOS Simulator' build`

### ShoppingCart-Android
- 语言：Kotlin（工程尚未创建，创建后请更新本文件和该端 README）

## 4. 代码规范

- 语言：iOS 用 Swift（不用 ObjC 新增文件）；Android 用 Kotlin（不用 Java 新增文件）。
- 命名跨端对齐：业务概念统一用 `Cart` / `Product` / `Order` / `User`，各端不要各起一套。
- iOS 视图控制器职责：布局代码写在 `viewDidLoad` 之后的自定义方法里，`viewDidLoad` 只做初始化调用。
- 不要在没有需求的情况下引入新的第三方依赖；必须引入时先说明理由，并优先选官方支持 SPM 的库（iOS）。
- 单个文件超过约 500 行时应拆分，不要继续堆叠。

## 5. 禁止事项

- 不要提交：`xcuserdata/`、`.DS_Store`、`DerivedData/`、`build/`、`.env`、`local.properties`、`*.jks`、`*.keystore`（已在 `.gitignore` 覆盖）。
- 不要重命名或移动 `ShoppingCart.xcodeproj`、`app/` 等工程入口目录。
- 不要删除各端 `README.md`，它是该端唯一入口说明。
- 不要直接修改 `project.xcproj` 的 target / build settings，除非任务明确要求（改前先说明将改哪一项）。
- 不要为了「跑起来」而注释掉业务代码或删除依赖；遇到编译/运行问题先定位根因并说明。

## 6. 提交约定

- 一次提交只改一个端；commit message 前缀带端名：`iOS: ...`、`Android: ...`、`docs: ...`、`chore: ...`
- 提交前确认 `git status` 里没有构建产物和用户状态文件。

## 7. 协作与回复

- 回复语言：中文（代码注释也用中文，公开 API 可用英文）。
- 修改前先读对应端的 `README.md` 和相关源码，不要凭空假设目录结构。
- 新增或重构模块后，同步更新该端 `README.md` 中受影响的说明。
- 涉及跨端的行为差异（如返回键、导航方式），在回复中显式说明，不要默默只改一端。
