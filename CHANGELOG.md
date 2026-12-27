# 更新记录

## v1.28.1.2 — 2026-12-27

按 BananaOS 国区维护者对独立备选条目的建议，与官方原版彻底分开入口命名：

- 一级菜单脚本由 `eReaderDS.sh` 改为 **`eReaderDS-ZH.sh`**；应用目录改为 **`eReaderDS-ZH/`**；Ports/ROCKNIX 菜单图标改为 **`eReaderDS-ZH.png` / `eReaderDS-ZH-image.png`**。对应 `menu.entry`、`menu.launch`、`menu.media`、`package.check`／`executable` 全部同步，避免与官方条目互相覆盖。
- 启动器内部应用、图标和更新路径同步为 `-ZH`；用户书籍、阅读进度与设置目录仍为原来的 `roms/ebook`、`.ereaderds`，不迁移、不清空。
- 真实桌面渲染复核后，补译空书库说明整句及“获取书籍”按钮上的“选择”键名提示。
- 上游贡献优先：可选简体中文与字体回退已提交 [casualducko/eReaderDS PR #3](https://github.com/casualducko/eReaderDS/pull/3)，保留官方签名更新；本独立版只作为暂缓合并期间的备选。官方签名自更新在本衍生目录仍停用，避免英文包覆盖中文界面。

## v1.28.1.1 — 2026-12-26

首个公开中文衍生版，基于 [eReaderDS v1.28.1](https://github.com/casualducko/eReaderDS/releases/tag/v1.28.1)。

- 简体中文界面：799 条精确词条、25 条动态句型、专用按键提示词表。
- 为界面与书库标题附同字号 Noto Sans CJK SC 回退，保留原 Gentium 拉丁字形与用户阅读字体。
- 补全按键旁动作说明、`‹ 书名 ›` 排序、`在读 · 已读 xx%` / `已读完 ✓` 与设置分组小标题。
- 停用会覆盖汉化的上游应用内自更新；改由 BananaOS 商店的衍生版 Release 更新，并在“检查更新”中说明。
- 保留原作者 MIT 许可、全部第三方声明，并补充 Noto 字体 OFL 许可与衍生版说明。
