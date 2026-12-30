# ShoppingCart-All

一个跨端购物车示例项目：同一份产品需求，用不同技术栈分别实现，**各端代码按目录隔离**，互不交叉引用。

## 目录结构

```
ShoppingCart-All/
├── ShoppingCart-iOS/        # iOS 端：Swift + UIKit
│   ├── ShoppingCart.xcodeproj
│   ├── ShoppingCart/        # 源码（AppMain / BizModule / Components / Tools ...）
│   └── README.md            # 本端说明（入口、构建方式、Firebase 接入）
├── ShoppingCart-Android/    # Android 端：Kotlin（工程待创建）
│   └── README.md
├── docs/                    # 跨端共享约定（不含任何一端源码）
│   ├── README.md            # docs 的收录范围
│   └── firebase.md          # Firebase 共用约定
├── .gitignore               # 覆盖 iOS + Android 两端的忽略规则
└── README.md                # 本文件：全局约定
```

**新增一个端**（如鸿蒙、Flutter、Web）时：新建 `ShoppingCart-<Platform>/` 目录，把该端完整可构建的工程放进去，并补一份本端 README。不要在端与端之间共享源码。

## 各端现状

| 端 | 技术栈 | 状态 |
|---|---|---|
| [ShoppingCart-iOS](ShoppingCart-iOS/README.md) | Swift 5 / UIKit，纯代码 UI（无 Main.storyboard） | 可编译运行 |
| [ShoppingCart-Android](ShoppingCart-Android/README.md) | Kotlin | 仅占位，工程待创建 |

## 快速开始

### iOS

```bash
open ShoppingCart-iOS/ShoppingCart.xcodeproj

# 命令行构建（模拟器）
cd ShoppingCart-iOS
xcodebuild -project ShoppingCart.xcodeproj -scheme ShoppingCart \
  -destination 'generic/platform=iOS Simulator' build
```

- Bundle ID：`com.hzf.ShoppingCart.iOS`
- Deployment Target：iOS 27.2，iPhone + iPad
- 启动链路：`AppDelegate` → `UIApplicationSceneManifest` → `SceneDelegate` → `ViewController`
- 工程文件是新版 JSON 格式（`project.xcproj`），需要 Xcode 26+ 打开

### Android

工程尚未创建，详见 [ShoppingCart-Android/README.md](ShoppingCart-Android/README.md)。

## Firebase（跨端共用）

两端共用同一个 Firebase 项目（项目 ID `com-hzf-shoppingcart`），已启用 Email/Password 登录、Cloud Firestore（用户数据存 `Users/{uid}`）与 Firebase Analytics。

- 项目标识、`Users` 字段与空值语义、安全规则建议、配置文件放置方式：见 [docs/firebase.md](docs/firebase.md)。
- 配置文件（`GoogleService-Info.plist` / `google-services.json`）按端放在各自工程目录，**内容不要抄进文档或提交说明**。
- 各端接入步骤写在该端 README（如 [ShoppingCart-iOS](ShoppingCart-iOS/README.md)），本文不展开。

## 组织约定

1. **按端隔离**：一端的全部代码、资源、工程配置都放在自己的 `ShoppingCart-<Platform>/` 里，跨端不共享源码。
2. **各端 README 是自己那端的唯一入口**：写明技术栈、目录含义、构建/运行命令、已知限制。AI 或新人只看这个目录时，应能独立跑起来。
3. **跨端共享的是「约定」而不是「代码」**：接口协议、模型字段、文案、设计规范如果多端都要用，统一放到顶层 `docs/`（接口文档、数据模型、UI 规范；已收录 [firebase.md](docs/firebase.md)），各端按文档各自实现。
4. **命名一致**：各端的业务模块划分、页面名、模型名尽量对齐（如 `Cart` / `Product` / `Order`），降低跨端阅读成本。
5. **提交粒度**：一次提交尽量只动一个端，commit message 前缀带上端名，例如 `iOS: 购物车列表页`、`Android: 接入商品接口`。

## 忽略规则

`.gitignore` 已覆盖：Xcode 用户状态（`xcuserdata/`）、构建产物（`DerivedData/`、`build/`）、Gradle 缓存与产物（`.gradle/`、`*.apk`、`*.aab`）、IDE 配置（`.idea/`、`out/`）以及本地敏感配置（`.env`、`local.properties`、`keystore.properties`、`*.jks`）。

注意：`Package.resolved` 属于要提交的内容，不要加进忽略列表；各端的工程文件（`.xcodeproj`、`build.gradle`）同样必须入库。
