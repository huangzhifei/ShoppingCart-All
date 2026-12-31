# ShoppingCart-iOS

购物车项目的 iOS 端，Swift + UIKit，纯代码布局（无 Main.storyboard）。

## 目录

```
ShoppingCart-iOS/
├── ShoppingCart.xcodeproj/     # 新版 JSON 工程格式（project.xcproj），需 Xcode 26+
├── README.md                   # 本文件：本端唯一入口说明
└── ShoppingCart/
    ├── AppMain/                # AppDelegate（Firebase 初始化）、SceneDelegate（建 Window、设根控制器）
    ├── BizModule/              # 业务模块：OnBoarding、Register（按 View / ViewModel / Service 分层）
    ├── Components/             # 通用 UI 组件：Button / CollectionView / ImageView / Label / PageControl
    ├── Resources/              # Assets.xcassets、字体、LaunchScreen.storyboard
    ├── Tools/                  # COLLECTION_USERS（Firestore 集合）、AuthErrorMapper、Extension
    ├── Network/                # 网络层
    ├── ViewController.swift    # 首页
    ├── Info.plist              # 含 UIApplicationSceneManifest
    └── GoogleService-Info.plist # Firebase 配置（内容不入文档，见「Firebase 接入」）
```

## 构建与运行

```bash
open ShoppingCart.xcodeproj

# 或命令行
xcodebuild -project ShoppingCart.xcodeproj -scheme ShoppingCart \
  -destination 'generic/platform=iOS Simulator' build
```

## 配置

| 项 | 值 |
|---|---|
| Bundle ID | `com.hzf.ShoppingCart.iOS` |
| Deployment Target | iOS 27.2 |
| 设备 | iPhone + iPad |
| 启动方式 | 代码启动：AppDelegate → SceneDelegate → ViewController |

## Firebase 接入

本端已接入 Firebase，重建工程或换机器时按下面四步核对；跨端共用的项目标识、`Users` 字段定义与安全规则见 [docs/firebase.md](../docs/firebase.md)。

| 步骤 | 做法 |
|---|---|
| 1. SPM 依赖 | Xcode → Package Dependencies 添加 `https://github.com/firebase/firebase-ios-sdk.git`（当前锁定 `up-to-next-major 13.3.0`） |
| 2. 选产品 | Target → General → Frameworks, Libraries, and Embedded Content 勾选 `FirebaseAuth`、`FirebaseFirestore`、`FirebaseStorage`、`FirebaseAnalytics`（静态产品，`FirebaseCore` / `FirebaseAnalyticsCore` 随依赖自动带入，不需要 Embed & Sign） |
| 3. 放配置 | 控制台下载 `GoogleService-Info.plist`，放进 `ShoppingCart-iOS/ShoppingCart/`，**文件名和位置不要改**，并确保 target membership 勾选 `ShoppingCart`（随 Bundle 打包） |
| 4. 初始化 | `AppMain/AppDelegate.swift` 的 `didFinishLaunchingWithOptions` 中先 `FirebaseApp.configure()`，再 `Analytics.setAnalyticsCollectionEnabled(true)` |

- `FirebaseApp.configure()` 必须在 `SceneDelegate` 使用 Auth / Firestore 之前执行，否则会拿到未配置实例。
- plist 的 `IS_ANALYTICS_ENABLED` 是历史字段，新版 SDK 不再读取，Analytics 开关以代码里的 `setAnalyticsCollectionEnabled` 为准。
- 不要在代码里硬编码 API Key、项目 ID 等，统一由 plist 提供；配置文件内容也不要抄进文档或提交说明。
- Firestore 集合入口在 `Tools/COLLECTION_USERS.swift`（集合 `Users`，文档 ID 为 Auth uid）。

## 登录/注册错误提示

Firebase Auth 的错误码统一由 `Tools/AuthErrorMapper.swift` 翻译成中文：

- `AuthErrorMapper.userFacingError(from:)` 返回面向用户的错误，已覆盖 `emailAlreadyInUse`、`weakPassword`、`wrongPassword`、`userNotFound`、`invalidEmail`、`networkError`、`tooManyRequests`、`userDisabled`、`operationNotAllowed`；
- 未覆盖的错误码、非 Auth 错误（如 Firestore）原样返回，`error.localizedDescription` 仍是原文，不会被吞掉；
- 已知错误码返回 `AuthLocalizedError`，`errorDescription` 为「中文提示（Firebase 原文）」，原始错误保留在 `underlying` 中。

## Register 模块分层

- `View/`：只做布局和展示，表单校验结论由 `RegisterFormValidating` 返回后落到对应控件（红框 / 协议勾选框高亮 / `passwordShortError()`），默认使用零依赖的 `RegisterFormValidator`，不持有 ViewModel；
- `ViewModel/`：`UserViewModel` 只负责注册、登录流程编排，不再直接引用 Firebase；表单规则放在同目录的 `RegisterFormValidator`（`RegisterFormInput` → `RegisterFormValidationError`，无 Firebase/UIKit 依赖）；
- `Service/`：`AuthService`（默认实现 `FirebaseAuthService`）与 `UserRepository`（默认实现 `FirestoreUserRepository`），是本模块唯一直接接触 FirebaseAuth / Firestore 的地方。

## 注意

- 根控制器由 `SceneDelegate` 手动创建，`viewDidLoad` 里的外观设置会被 `SceneDelegate` 中设置 `rootVC.view` 的代码覆盖，改之前先确认没有重复设置。
- 若要改回 storyboard 启动，需要同时恢复 `Main.storyboard`、Info.plist 的 `UISceneStoryboardFile`，并删除 SceneDelegate 中手动建 window 的逻辑。
