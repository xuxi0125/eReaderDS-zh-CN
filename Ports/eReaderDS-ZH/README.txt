====================================================================
eReaderDS 中文版 v1.28.1.2（非官方社区备选衍生版，基于 v1.28.1）
原作者 casualducko · 简体中文界面/字体回退由 xuxi0125 修改并维护
项目与更新：https://github.com/xuxi0125/eReaderDS-zh-CN

中文贡献已优先提交上游：https://github.com/casualducko/eReaderDS/pull/3
上游若合并，请通过官方原版条目启用可选中文并保留官方签名更新。
本独立备选版停用了会把自己覆盖回英文的官方应用内自更新，也不替代
尚未上架的商店条目。原版 MIT 许可、LÖVE/LuaJIT/SDL 等声明保留在
LICENSES/；新增 NotoSansCJK-OFL.txt 为界面回退字体的 OFL 1.1。
英文原版说明如下，供参考。中文使用说明见项目仓库 README.md。
====================================================================

eReaderDS v1.28.1 - two-page ebook reader for the Anbernic RG DS Plus
Created by casualducko. For the RG DS Plus on its stock firmware, ROCKNIX or BananaOS.

INSTALL / UPDATE
  中文版的独立入口是 "eReaderDS-ZH.sh"、"eReaderDS-ZH" 文件夹和
  "Imgs/eReaderDS-ZH.png"，不会覆盖原版 "eReaderDS.sh" / "eReaderDS"。

  1. Copy "eReaderDS-ZH.sh" and the "eReaderDS-ZH" folder (inside this zip's Ports
     folder) into the Ports folder on the SD card. When updating, replace the
     old ones; your settings and reading positions are kept.
  2. Put .epub or .txt books in the card's "Ebook" folder.
  3. On the device: Ports > eReaderDS 中文版 (eReaderDS-ZH).
  Copy the two items, not the whole Ports folder, or you may lose other ports.
  ROCKNIX: copy over Wi-Fi, not with the card in your computer (its roms
  folder is on a Linux part of the card that Mac and Windows can't open; if
  asked to initialize or format the card, choose Ignore). On a Mac: Finder >
  Go > Connect to Server > smb://<device address>; on Windows: \\<address>.
  Copy both into the games-roms share's "ports" folder, books into "ebook",
  then Start > Game settings > Update gamelists.
  BananaOS: turn on File sharing (Start > Network) and copy the same two items
  over Wi-Fi into the "banana" share's roms/ports folder (books into
  roms/ebook). It shows on the menu's Ports shelf by itself; nothing to update.

  独立中文备选版不使用官方应用内自更新，以免被英文版覆盖；查看项目
  Releases 或等待国区商店方案，勿把官方更新直接套到本目录。

CONTROLS (hold it turned counter-clockwise; directions as held)
  D-pad ................. turn pages; in menus up/down move, left/right change
  A ..................... select; while reading: show footnotes
  Press stick in ........ settings while reading; select in menus
  B ..................... settings / back (after a jump: go back)
  Select ................ bookmark this page (press again to remove);
                          in the library: get books over Wi-Fi
  Start, X, ↩ ........... open / close settings
  Y ..................... look up a word
  Menu (Anbernic) ....... quit
  Analog stick .......... like the D-pad

TOUCH (bottom screen)
  Swipe left/right ...... turn pages
  Slide up/down ......... brightness
  Tap right/left half ... next/previous page (Settings > Reading & device > Tap)
  Tap top-right corner .. bookmark this page
  Pinch ................. text size
  Hold a word ........... look it up

YOUR OWN FONTS
  Copy .ttf/.otf files into Ebook/Fonts, then pick them in Settings > Font.

PROBLEMS?
  Send Ports/eReaderDS-ZH/log.txt, the version (top of Settings) and what
  happened to whoever gave you eReaderDS, or open an issue at
  https://github.com/xuxi0125/eReaderDS-zh-CN/issues
