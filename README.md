# eReaderDS 中文版（BananaOS / RG DS Plus）

> **非官方社区衍生版**。原作者：[casualducko](https://github.com/casualducko/eReaderDS)。本仓库为简体中文界面、中文字体回退提供的可安装备选版本，基于上游 **v1.28.1**，当前衍生修订号 **1.28.1.2**。原项目及其贡献者未对本修改背书。

> **贡献状态：中文界面正优先提交给上游官方 [PR #3](https://github.com/casualducko/eReaderDS/pull/3)**，希望未来大家通过商店同一个官方条目启用可选中文并继续获得原版签名更新。国区独立条目 [PR #16](https://github.com/zjz1012/BananaLinux/pull/16) 按维护者建议保持开放、暂缓合并，只在需要独立备选方案时使用。

## 这是什么

eReaderDS 是为 Anbernic RG DS Plus 打造的双屏电子书阅读器：横握掌机，两块屏各显示一页，支持 EPUB、TXT、CBZ、主题、自定义字体、书签、高亮、笔记、词典、KOReader 同步与从手机/电脑传书。

本中文版保留原作者的阅读逻辑与全部许可声明，仅针对中文使用体验做修改：

- **常用界面简体中文化**：799 条精确词条、25 条动态句型与独立按键提示词表，覆盖书架、阅读菜单、设置、主题、字体列表、目录、书签/高亮、查找、备份、更新提示、收书与同步界面。实体键名 `A/B/X/Y/Select/Start`、主题专名与书内原文有意保留。修订2补译了空书库说明及“获取书籍”按钮的键名提示。
- **中文书名/作者不再显示方块**：原版界面固定使用不含 CJK 的 Gentium Book Plus。中文版保留原拉丁字形，附加同字号 **Noto Sans CJK SC** 回退；不会再出现“正文正常但书名全是方块”。
- **阅读字体不被替代**：正文仍使用你在 `Settings → Fonts` 选中的字体，中文版只给应用界面/书库标题补回退，不改你的书、阅读设置或进度。
- **细节修正**：按键旁说明（打开、选项、排序、筛选、返回等）、书库 `书名` 排序标签、`在读 · 已读 xx%` / `已读完 ✓` 状态以及设置分组小标题均为中文。
- **保护中文界面不被上游自更新覆盖**：上游带签名的应用内更新会安装回英文原版，因此此中文衍生版**停用应用内自更新**；“检查更新”改为提示到 BananaOS 商店更新。请通过商店升级中文版，不要用原版 eReaderDS 覆盖安装本目录。

在 RG DS Plus / BananaOS 0.8.1 中国特供版上实机验证通过，包括中文字体书名显示、第二版按键/小标签补全。修订2的补译经实际 LÖVE 11.5 桌面渲染检查，未在掌机上重新实装。

## 安装

### BananaOS 中国特供版商店（推荐）

**本独立条目尚未上架。** 若上游最终未接纳中文贡献，且国区维护者评估允许独立上架，商店可搜索 **eReaderDS 中文版** 安装。它与原版 `eReaderDS` 是不同包名，并有独立的入口文件名与目录，可与原版同时保留而互不覆盖；两者使用同一套用户数据目录：

- 书籍与字体：`/data/roms/ebook/`
- 设置、进度、书签、高亮：`/data/roms/ebook/.ereaderds/`

卸载或切回原版不会删除这些数据。

### 从 Release 手动安装

下载本仓库 Releases 的 `eReaderDS-zh-v1.28.1.2.zip`，解压得到 `Ports/`。把其中的 `eReaderDS-ZH.sh`、`eReaderDS-ZH/`（以及保留的许可说明）放进掌机 `/data/roms/ports/`；`Imgs/eReaderDS-ZH.png` 是中文版独立图标。入口、应用目录、启动器与图标均带 `-ZH`，**不会覆盖官方 `eReaderDS.sh` / `eReaderDS/`**。这是尚未上架的备选交付，普通用户优先等待上游可选中文方案。

## 中文版与书内元数据

本应用修复的是**界面字体**，不会改写你的电子书。若个别 EPUB 仍显示异常书名，那是该书自身的书名元数据（例如 `content.opf` 的 `<dc:title>` 写错），不是界面缺字；请先备份原书，再在电脑上修正副本并使用阅读器重新扫描。本项目不附带任何电子书、ROM、账号或用户数据。

## 更新策略与已知限制

- 本包版本号 `1.28.1.2` = 上游 `1.28.1` + 中文修订2。作为独立衍生版，本仓库自己的官方应用内自更新已停用，以免被英文原版覆盖；请勿将官方更新包直接覆盖到本中文目录。
- 上游贡献 [PR #3](https://github.com/casualducko/eReaderDS/pull/3) 则相反：它保留官方签名更新、默认英文、中文为可选语言。若上游合并并发布，后续应通过官方原版条目安装/启用，不要同时维护本备选分叉。
- 上游未来发布新版本时，需要维护者重新适配、测试并发布本仓库的新 Release，商店才会更新。上游直接更新包不是本衍生版的升级。
- 这是社区汉化，不是官方完整本地化：少量长帮助段落、第三方错误信息、动态拼接消息可能仍为英文；作者名、按键符号与书内内容保留原样。

## 许可与署名

- 原版 eReaderDS：Copyright © 2026 casualducko，**MIT License**；许可原文与应用内所有第三方声明随包保留在 `Ports/eReaderDS-ZH/LICENSES/`。
- 本仓库新增的简体中文本地化代码、译文与衍生图标修改：Copyright © 2026 xuxi0125，**MIT License**（仓库根 `LICENSE`）。
- 界面回退字体为未修改的 **Noto Sans CJK SC Regular**，来自 [notofonts/noto-cjk](https://github.com/notofonts/noto-cjk)，SIL Open Font License 1.1；原文见 `Ports/eReaderDS-ZH/LICENSES/NotoSansCJK-OFL.txt`。
- LÖVE 11.5、LuaJIT、SDL2、BananaLinux 面板补丁等组件及其许可均由原发行包保留，详见 `LICENSES/NOTICES.md`。

欢迎其他朋友继续改进译文、适配上游新版。问题请发到本仓库 Issues；涉及原版功能本身请优先反馈给 casualducko/eReaderDS。
