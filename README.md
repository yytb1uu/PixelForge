# 像素工坊 PixelForge

## 一、项目介绍
「像素工坊」是一款基于 HarmonyOS（ArkTS / ArkUI，Stage 模型）的像素画创作与作品管理应用，属于课程主题二「可视化创意编辑与作品管理系统」方向。用户可以在 16×16 画布上选色绘制、擦除修改，为作品命名并保存；已保存的作品进入作品库，可随时打开继续编辑或删除。应用关闭重启后，作品列表与当前草稿通过 Preferences 本地持久化恢复。

## 二、功能说明
- **画布编辑**：16×16 像素网格，点击格子上色；支持画笔、橡皮两种工具。
- **调色板**：内置 10 种常用颜色，点击切换当前颜色。
- **作品命名**：为当前像素画填写名称，未命名时默认「未命名作品」。
- **作品保存**：新作品保存入库；编辑已有作品时覆盖更新并记录更新时间。
- **作品库**：以缩略图列表展示全部作品，可打开继续编辑、可删除。
- **草稿恢复**：退出编辑器时自动保存当前画布与名称，重新打开应用后恢复到上次编辑状态。
- **状态统计**：实时显示已填充格子数量。

## 三、目录与分层
```
entry/src/main/ets/
├── model/PixelModel.ets        # 数据接口、画布规格、调色板与工具方法
├── store/PreferenceStore.ets   # Preferences 本地持久化封装
├── components/
│   ├── PaletteBar.ets          # 调色板与画笔/橡皮组件
│   └── WorkThumb.ets           # 作品缩略卡片组件
├── pages/
│   ├── Index.ets               # 编辑器主页（画布、工具、保存/新建）
│   └── GalleryPage.ets         # 作品库页（打开/删除作品）
└── entryability/               # 应用入口 Ability
```
分层思路：model 只负责数据结构与纯逻辑；store 负责读写持久化；components 为可复用 UI；pages 负责页面状态与业务编排。

## 四、数据模型与持久化
- **PixelWork**：`{ id: string, name: string, cells: string[], updatedAt: string }`，`cells` 为长度 256 的字符串数组，空串表示未上色，非空为颜色值。
- **Draft**：`{ id: string, name: string, cells: string[] }`，保存当前未入库或正在编辑的草稿。
- **存储方式**：Preferences 键值存储，JSON 字符串序列化；键名 `pixel_works`（作品列表）、`pixel_draft`（草稿）。读取缺失或解析失败时回退到默认空画布，不影响界面渲染。

## 五、开发环境
- DevEco Studio 5.0.13.240
- HarmonyOS SDK 5.0.5(17)，API 17
- ArkTS / ArkUI，Stage 模型

## 六、运行方式
1. 用 DevEco Studio 打开本目录 `D:\PixelForge`，等待 Sync 完成。
2. 打开 `entry/src/main/ets/pages/Index.ets`，在右侧预览器查看编辑器界面；或连接真机/模拟器运行。
3. 在画布点击格子上色，选择颜色与工具，填写名称后保存；进入「作品库」查看、打开或删除作品。

## 七、个人信息
- 姓名：叶扬天
- 学号：20240313146
- 班级：24 物联 1
- 专业：物联网工程（华为班）
- 学院：信息工程学院
- 指导教师：王旗
- 完成形式：独立完成
