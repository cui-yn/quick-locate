# 「秒定 (QuickLocate)」项目上下文与 Flutter 学习交接文档

本文档用于在更换设备或开启新对话时，让 AI 瞬间恢复全部产品共识、设计稿链接、技术架构与当前学习进度。

## 1. 产品核心定位与设计共识

打造一款「极简 · 0 点击 · 打开/亮屏就能照着念清自己在哪」的 Android 位置名片 App，兼顾日常打车/找人与火灾、受伤等紧急救援定位，同时作为开发者系统学习 Flutter 的实战项目。

- **云端定稿设计稿（Figma，唯一设计源头）**：https://www.figma.com/design/s6DteitNLTikjfmLuaFzfq
- 以画布顶部的 **「V2 极简版」** 6 张画板为准（已砍掉初版多余卡片边框、冗余标签以及“举牌接驾灯”伪需求）：
  1. **01 极简日常 · 南方建筑模式**：纯白大留白，32pt 超大字主锚点（如 `万象城 1号门` / `星巴克门口`）+ 1 行左右参照物（`右手20米 7-11 · 正对面 中国银行`）+ 无边框极简小地图 + 底部仅留 `分享位置` 主胶囊与 `SOS` 圆钮。
  2. **02 极简日常 · 北方方位模式**：面向北方习惯，展示道路交叉口象限（如 `望京街 × 阜通东大街 / 东北角 · 北 35米`）+ 路侧与面朝方向 + 上北下南十字路口小地图。
  3. **03 极简救援 · 慌乱中一眼看清**：OLED 纯黑省电无框高对比，只留报警派单标准地址（区划+街道+路口）+ 单行 WGS-84 / GCJ-02 坐标胶囊 + `复制求救位置` / `SOS 强光屏` + `110 / 119 / 120` 一键拨号。
  4. **04 极简 SOS 强光屏**：仅紧急救援使用，全屏红黄强光频闪 + `SOS / 我在这里` + `关闭闪光屏`。
  5. **05 极简分享弹窗**：点击 `分享位置` 滑出底部半屏弹窗，提供 `发送导航链接`（口语 + 高德 URI 导航链接）、`分享位置图片`（`RepaintBoundary` 位置卡片图）和 `仅复制文字`，通过 `share_plus` 零门槛拉起微信 / QQ / 短信。
  6. **06 Android 桌面小组件**：4×2 主推横卡 + 2×2 浅色/深色迷你方卡，支持桌面点 `↻` 后台静默刷新最新 GPS（兼顾省电与实时性），并直达 `分享位置` / `SOS`。

## 2. 核心技术选型与算法

- **目标平台**：Android 模拟器 / 安卓真机为主（国内高德地图 Web 服务 API）。
- **核心算法（南北方双引擎口语生成器）**：
  - **南方模式**：利用高德逆地理编码周边显眼 POI 方位角 $\theta_{\text{poi}}$ 与手机磁力计航向角 $\theta_{\text{user}}$ 计算相对方向角 $\Delta\theta = (\theta_{\text{poi}} - \theta_{\text{user}} + 360^\circ) \bmod 360^\circ$，实时输出「正对面 / 右手边 / 左手边 / 背靠」，不提东南西北。
  - **北方模式**：利用高德 `roadinters` 道路交叉口数据 + 指南针方位，输出「某路与某街交叉口东北角 + 距离 + 面朝方向」。
- **推荐核心依赖（后续按关卡逐步引入）**：
  - `go_router`（声明式路由与 Deep Link，第 4 关引入，适配第 6 关桌面小组件直达页面）
  - `flutter_riverpod`（状态管理与依赖注入，第 5 关引入，优先手写 `Notifier` / `StreamProvider` / `AsyncNotifier`）
  - `geolocator`（原生 GPS 与精度半径）、`flutter_compass`（指南针朝向）、`dio`（高德 Web API）
  - `share_plus`（免微信企业认证的系统原生分享，支持微信/QQ/短信）
  - `home_widget`（Android 桌面小组件与静默刷新）
- **架构**：分层架构：`UI`（`ConsumerWidget` + `Riverpod`）→ `Domain`（UseCase & Model）→ `Data`（Repository & Service）。

## 3. Flutter 闯关式学习路线 & 当前进度

📍 **当前进度：已完成【第 2 关】**（右上角建筑/方位模式切换与底部 `分享位置` / `SOS` 操作栏已完成，下一步进入第 3 关小地图与朝向滑块。320 宽度下的 150% 大字体适配待后续统一处理。）

| 关卡 | 学习目标 | 掌握的核心 Flutter 技能 | 状态 |
| :--- | :--- | :--- | :--- |
| 第 1 关 | 创建工程，对照 Figma 01 页画出「极简日常」上半屏静态大字区 | `Scaffold`、`SafeArea`、`Column`/`Row`、`Padding`、`Container`/`BoxDecoration`、`TextStyle` | ✅ 已完成 |
| 第 2 关 | 实现右上角「建筑模式 ⇄ 方位模式」点击切换 & 底部 `分享位置` / `SOS` 栏 | `StatefulWidget`、`setState`、`Expanded`、按钮点击事件 | ✅ 已完成 |
| 第 3 关 | 绘制无边框极简小地图锚点 + 模拟朝向滑块（体验转身刷新左右建筑） | `Stack`/`Positioned`、`CustomPainter`、纯 Dart 相对方位角算法与单元测试 | 待开始 |
| 第 4 关 | 完成 03 紧急救援纯黑页、04 SOS 强光频闪页、05 底部极简分享弹窗 | `go_router` 声明式路由、`ThemeData` 主题、`showModalBottomSheet`、`AnimationController` | ⬜ 待解锁 |
| 第 5 关 | 接入真 GPS、手机罗盘、高德逆地理编码 API 与微信/QQ 系统分享 | Android 权限配置、异步 `Future`/`Stream`、`dio` 网络请求、`Riverpod` 状态管理与分层架构、`share_plus` | ⬜ 待解锁 |
| 第 6 关 | 开发 06 Android 桌面小组件（4×2 & 2×2）与桌面静默刷新 | `home_widget`、Flutter 与 Android 原生（Kotlin `AppWidgetProvider`）数据互通 | ⬜ 待解锁 |

## 4. 新设备快速继续指南

按[项目教练规则](.agents/rules/flutter_coach.md)继续学习。结合已有的 Android 经验，优先讲解适合当前业务的工程方案和选型取舍，再分步练习。保持设计质量，避免过度设计，由学习者亲手实现。

在另一台电脑拉取本仓库后，用 Antigravity 打开本项目目录，新开对话发一句即可无缝续接：

> 「请先阅读 PROJECT_CONTEXT.md 和 .agents/rules/flutter_coach.md，按照教练模式继续带我完成第 X 关。」
