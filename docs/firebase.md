# Firebase 跨端约定

两端共用同一个 Firebase 项目，iOS 端已接入，Android 端待接入。本文件只写**两端共用的约定**，不放任何一端的配置内容。

## 1. 项目标识

| 项 | 值 | 说明 |
|---|---|---|
| Firebase 项目 ID | `com-hzf-shoppingcart` | 取自 `ShoppingCart-iOS/ShoppingCart/GoogleService-Info.plist` 的 `PROJECT_ID` |
| 项目显示名 | 配置文件中没有此项，需到控制台确认，不要臆造 | plist 不含项目名 |
| 其余标识 | Sender ID、Storage Bucket、App ID、API Key 等一律以各端配置文件为准 | 不抄进任何文档 |

## 2. 各端应用标识

| 端 | 应用标识 | 状态 |
|---|---|---|
| iOS | Bundle ID `com.hzf.ShoppingCart.iOS` | 已在项目中注册 |
| Android | applicationId **TODO**（工程创建后确定，并在 Firebase 控制台登记后再回填此表） | 未注册 |

- 两端必须落在**同一个 Firebase 项目**下，否则 `Users` 数据不互通。
- Android 的 applicationId 一旦登记就不要随意改；改了需要在控制台重新添加应用。

## 3. 已启用能力

| 能力 | 用途 |
|---|---|
| Email/Password 登录 | 邮箱 + 密码注册 / 登录（未接第三方登录） |
| Cloud Firestore | 用户资料、购物车、收藏、浏览记录 |
| Firebase Analytics | 事件采集（iOS 在 `AppDelegate` 中显式开启采集） |

## 4. Firestore 数据模型

集合 `Users`，文档 ID 就是 Auth 的 `uid`，即 `Users/{uid}`。集合名大小写固定为 `Users`，两端不要各写一套。

字段以 iOS 端 `UserModel`（`ShoppingCart-iOS/ShoppingCart/BizModule/Register/Model/UserModel.swift`）为准：

| 字段 | 类型 | 可空 | 含义 / 空值语义 |
|---|---|---|---|
| `id` | String | 是 | 冗余存一份 uid，正常等于文档 ID |
| `username` | String | 是 | 昵称，与 Auth `displayName` 保持同步 |
| `email` | String | 是 | 注册时的邮箱 |
| `addressList` | Map&lt;String, String&gt; | 是 | 收货地址，key 由各端约定，value 为地址字符串 |
| `cart` | Map&lt;String, Int&gt; | 是 | 购物车：商品 ID → 数量 |
| `favList` | Map&lt;String, Bool&gt; | 是 | 收藏：商品 ID → `true` |
| `recentlyList` | Map&lt;String, Bool&gt; | 是 | 浏览记录，结构同 `favList` |

约定：

- `UserModel` 所有字段都是可选（`Optional`），注册时 `id` / `username` / `email` 有值，四个字典写成**空字典** `{}`。
- 商品 ID 作为 Map 的 key，值只用 `Int`（`cart`）或 `Bool`（其余三个），不要混入对象或数组。

### 写入语义

- iOS 当前写法：`Firestore.Encoder().encode(UserModel)` 得到字典，再 `COLLECTION_USERS.document(uid).setData(userData)`。
- **`setData` 不带 `merge` 时是整份覆盖**：文档里不在本次字典中的字段会被删除，不是「只更新传入字段」。所以更新购物车要么带上完整模型整份写回，要么显式 `setData(data, merge: true)` / `updateData`；只传 `cart` 一个字段就 `setData`，会把 `username`、`addressList` 等一起清掉。
- **字段缺失与空字典的区别**：`Optional` 为 `nil` 时编码器不输出该 key，快照里看到的是「字段不存在」；写 `[:]` 得到的是「字段存在且为空 Map」。业务读取时两者都按「没有数据」处理，但控制台与增量同步里能看出区别：`{}` 表示已知为空，缺失表示从没写过或已被整份覆盖删除。新增字段时不要依赖「缺失」表达业务状态。
- 两端编辑同一用户文档时以整份模型为单位写回，避免互相覆盖掉对方的字段。

## 5. 安全规则建议

以下只是**建议规则**，当前尚未在项目里部署，发布前请先在控制台验证：

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // 用户只能读写自己的文档
    match /Users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
    // 其余路径默认拒绝
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

发布方式（二选一）：

| 方式 | 做法 |
|---|---|
| 控制台 | Firebase 控制台 → Firestore Database → Rules，粘贴后 Publish |
| CLI | 仓库根目录补 `firebase.json`（`{"firestore": {"rules": "firestore.rules"}}`）和 `firestore.rules`，然后 `firebase deploy --only firestore:rules` |

> 目前仓库里还没有 `firebase.json` / `firestore.rules`，走 CLI 前需要先补这两个文件。

## 6. 配置文件获取与放置

| 端 | 文件 | 放置位置 | 状态 |
|---|---|---|---|
| iOS | `GoogleService-Info.plist` | `ShoppingCart-iOS/ShoppingCart/` | 已放置 |
| Android | `google-services.json` | 待定（工程创建后一般放 `app/`） | TODO |

- 获取方式：Firebase 控制台 → 项目设置 → 你的应用 → 下载配置文件；iOS 选 Bundle ID `com.hzf.ShoppingCart.iOS` 对应的应用，Android 待应用登记后下载。
- 放置后**不要改文件名、不要改位置**：iOS SDK 启动时按默认文件名从 Bundle 读取，改名就得手动指定 `FirebaseOptions`。
- 这些文件含 API Key、App ID 等凭据，**不要把内容抄进文档、Issue、提交说明或聊天记录**；本文件也只写到「路径 + 获取方式」为止。
- Android 侧接入时需同时应用 Google Services 插件（`com.google.gms.google-services`），并保证 `applicationId` 与控制台登记的包名一致。
