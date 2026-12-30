# watchface

为 Garmin Forerunner 265S 设计的四款 AMOLED 表盘。可同时安装，支持简体中文、繁體中文和 English。

## 正式版下载

| [Minimal](tv-minimal/) | [Terminal](tv-terminal/) | [LED](tv-led/) | [Orbit](tv-orbit/) |
| :---: | :---: | :---: | :---: |
| [![Minimal 表盘预览](tv-minimal/preview.png)](tv-minimal/) | [![Terminal 表盘预览](tv-terminal/preview-left.png)](tv-terminal/) | [![LED 表盘预览](tv-led/preview.png)](tv-led/) | [![Orbit 表盘预览](tv-orbit/preview.png)](tv-orbit/) |
| 大字时间与日常读数 | 点阵时钟与三行数据 | 可调大小的七段数字 | 八颗行星与四种轨道 |
| [v1.2.0](https://github.com/thetvplus/watchface/releases/tag/v1.2.0) | [v1.2.0](https://github.com/thetvplus/watchface/releases/tag/tv-terminal-v1.2.0) | [v1.2.0](https://github.com/thetvplus/watchface/releases/tag/tv-led-v1.2.0) | [v1.2.0](https://github.com/thetvplus/watchface/releases/tag/tv-orbit-v1.2.0) |
| [TVMIN.prg](https://github.com/thetvplus/watchface/releases/latest/download/TVMIN.prg) | [TVTERM.prg](https://github.com/thetvplus/watchface/releases/download/tv-terminal-v1.2.0/TVTERM.prg) | [TVLED.prg](https://github.com/thetvplus/watchface/releases/download/tv-led-v1.2.0/TVLED.prg) | [TVORBIT.prg](https://github.com/thetvplus/watchface/releases/download/tv-orbit-v1.2.0/TVORBIT.prg) |

点击预览查看设置，点击文件名下载已签名的安装包。旧版用户可继续使用原文件名覆盖更新。

[USB 安装](#install) · [覆盖更新](#update) · [卸载](#uninstall) · [全部发布](https://github.com/thetvplus/watchface/releases)

<a name="install"></a>

## USB 安装

准备一台 Windows 电脑、一根支持数据传输的 USB 线和 Forerunner 265S。265S 使用 MTP，macOS 的 Finder 不会把它显示为普通 USB 磁盘。[Garmin MTP 设备说明](https://support.garmin.com/en-US/?faq=CZqibgTHMb0dAYEaj2UiU7)

1. 从上表下载想安装的 `.prg` 文件，保留原文件名。
2. 通过 USB 将手表连到电脑。在文件资源管理器中打开「此电脑 → Forerunner 265S → Internal Storage → GARMIN → Apps」，把 `.prg` 复制到 `Apps`。
3. 等待复制完成，再断开 USB。回到手表时间页，长按 **UP**，选「表盘」，用 **UP／DOWN** 找到刚安装的表盘，按 **START → 应用**。

如果手表连接电脑后只充电，检查手表的「系统 → USB 模式」是否选了 **MTP**。如果设备已连接但文件资源管理器看不到，先退出 Garmin Express，再重新连接。[Garmin 侧载指南](https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/) · [265 系列系统设置](https://www8.garmin.com/manuals-apac/webhelp/forerunner265series/ZH-CN/GUID-C672ECF6-A8F1-427A-B405-BB7132F27A7A-819.html) · [265 系列表盘菜单](https://www8.garmin.com/manuals-apac/webhelp/forerunner265series/ZH-CN/GUID-6DBDF548-1D84-4D73-9A97-E5E25DA9E329-1709.html)

<a name="update"></a>

## 覆盖更新

从 v1.2.0 起，手表上的名称统一为 Minimal、Terminal、LED 和 Orbit。应用 ID 和安装包名保持不变。

下载同一款的新版 `.prg`，保留原文件名并按安装步骤复制到 `GARMIN/Apps`。如果 Windows 提示文件同名，选择替换。直接覆盖可保留表盘设置。已安装的 `.prg` 可能在文件资源管理器中隐藏，仍将新版复制到同一目录即可。[Garmin 开发者论坛的侧载说明](https://forums.garmin.com/developer/connect-iq/f/discussion/367718/sideload-prg-file-no-longer-working?pifragment-1298=1)

<a name="uninstall"></a>

## 卸载

1. 如果正在使用要卸载的表盘，先切换到手表自带表盘。
2. 用 USB 连接手表，打开 Garmin Express，选中手表并进入 **IQ Apps**。
3. 找到对应表盘，点击旁边的 **×**，再同步手表。同步完成后，回到「表盘」菜单确认该表盘已移除。

也可以在手表上按 **START** 打开活动与应用列表，进入 **Connect IQ Store**。如果表盘出现在已安装列表，选中它并确认卸载。[Garmin Express 卸载说明](https://support.garmin.com/in-ID/?faq=ZOJb1R5G9M4PKsnxOyIdv7) · [手表端 Connect IQ 商店说明](https://support.garmin.com/en-US/?faq=nHn3HyFFzr17WgC2tJ7sb8)

## 开发

[构建、测试与发布](DEVELOPMENT.md)
