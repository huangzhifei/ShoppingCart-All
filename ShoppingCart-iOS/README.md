# ShoppingCart-iOS

购物车项目的 iOS 端，Swift + UIKit，纯代码布局（无 Main.storyboard）。

## 目录

```
ShoppingCart-iOS/
├── ShoppingCart.xcodeproj/   # 新版 JSON 工程格式（project.xcproj），需 Xcode 26+
└── ShoppingCart/
    ├── AppDelegate.swift      # 应用入口，配置 Scene
    ├── SceneDelegate.swift    # 创建 Window、设置根控制器（当前套 UINavigationController）
    ├── ViewController.swift   # 首页
    ├── Info.plist             # 含 UIApplicationSceneManifest
    ├── Base.lproj/LaunchScreen.storyboard
    └── Assets.xcassets/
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
| Bundle ID | `com.hzf.ShoppingCart` |
| Deployment Target | iOS 27.2 |
| 设备 | iPhone + iPad |
| 启动方式 | 代码启动：AppDelegate → SceneDelegate → ViewController |

## 注意

- 根控制器由 `SceneDelegate` 手动创建，`viewDidLoad` 里的外观设置会被 `SceneDelegate` 中设置 `rootVC.view` 的代码覆盖，改之前先确认没有重复设置。
- 若要改回 storyboard 启动，需要同时恢复 `Main.storyboard`、Info.plist 的 `UISceneStoryboardFile`，并删除 SceneDelegate 中手动建 window 的逻辑。
