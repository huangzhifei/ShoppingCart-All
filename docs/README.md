# docs —— 跨端共享约定

这里只放多端共用的**约定**，不放任何一端的源码。

## 放什么

- 接口协议：请求 / 响应字段、错误码
- 数据模型：`Cart` / `Product` / `Order` / `User` 的字段定义
- 文案与 UI 规范：多端要一致的名字、单位、展示规则

## 不放什么

- 任一端源码、工程文件、构建脚本 —— 归各自 `ShoppingCart-<Platform>/`
- 与具体端绑定的实现说明 —— 写该端自己的 `README.md`

## 目录规划

按需新增，新增后同步更新本文件：

| 文件 | 内容 |
|---|---|
| `firebase.md` | Firebase 项目标识、Firestore `Users` 模型、安全规则与配置文件约定 |
| `api.md` | 接口协议 |
| `models.md` | 数据模型字段 |
| `ui-guidelines.md` | UI 与文案规范 |

> 约定变更会影响所有端，改这里前先在根 `README.md` 留记录，并在各端 commit 里注明对应关系。
