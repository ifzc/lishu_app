# 礼数 · 人情账本

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

用 Flutter 探索一笔礼金的两种查看方式。按「往来人」查看与同一个人的收送记录，按「事件」查看一次婚礼、满月宴等场合的礼金往来。

> **当前为界面原型。** 列表和详情使用示例数据。「记一笔」中的保存按钮目前只返回上一页，联系人和事由选择尚未接通。请用虚构数据体验，不要把这里作为真实礼金记录的唯一副本。

## 体验路径

| 页面 | 可以尝试的操作 | 对应代码 |
| --- | --- | --- |
| 首页 | 查看人情汇总、提醒和最近记录 | [home](./lib/features/home) |
| 往来人 | 从联系人列表进入个人详情 | [contacts](./lib/features/contacts) |
| 事件 | 查看不同场合的礼金明细 | [events](./lib/features/events) |
| 记一笔 | 切换「收到」和「送出」，填写金额、日期和备注 | [add_record_screen.dart](./lib/features/record/add_record_screen.dart) |
| 我的 | 浏览个人页的设置入口 | [profile](./lib/features/profile) |

## 本地预览

安装 Flutter SDK，使用自带 Dart 3.8 或更新的 3.x 版本以满足当前[锁文件](./pubspec.lock)。在仓库根目录检查开发环境和可用设备。

```sh
flutter doctor
flutter pub get
flutter devices
```

若设备列表包含 Chrome，可直接预览 Web 版。

```sh
flutter run -d chrome
```

也可以把 `chrome` 换成 `flutter devices` 列出的目标设备 ID。应用从 [main.dart](./lib/main.dart) 进入 `ProviderScope`，再由 [GoRouter](./lib/app/routes.dart) 打开 `/home`。

## 数据与开发进度

[GiftRecord](./lib/models/record.dart) 用整数分记录金额。比如送出 200 元对应 `amountCents = 20000` 和 `RecordType.given`。每笔记录关联一个联系人，可以再关联一个事件。

[DatabaseService](./lib/services/database_service.dart) 目前使用内存列表，进程结束后不会保留数据。页面示例数据与该服务还没有完整接通。

欢迎从表单保存、记录回显或持久化入手。提交时请说明新增记录在首页、联系人详情和事件详情中的预期变化，并用虚构的姓名和金额做演示。[现有组件测试](./test/widget_test.dart) 仍是 Flutter 计数器模板，引用的 `MyApp` 与项目入口 `LishuApp` 不匹配，尚不能验证这些业务流程。

## 开源协议

本项目代码采用 [MIT 许可证](./LICENSE)。
