# 构建、测试与发布

四款表盘分别编译为 Forerunner 265S 的 Connect IQ 应用。各项目的 `manifest.xml` 指定入口、设备、语言和应用 ID。覆盖安装沿用相同的签名、应用 ID 和 PRG 文件名。

## 源码与设置

| 位置 | 职责 |
| --- | --- |
| 每款表盘的 `source/*App.mc` | 系统生命周期、设备设置通知、一级菜单及其顺序 |
| `source/*Face.mc` | 亮屏、常亮和关屏的绘制，决定何时查询时间或活动数据 |
| `source/*Settings.mc` | 读取本款的设置、默认值、子菜单和输入处理 |
| [shared/Settings.mc](shared/Settings.mc) | Terminal、LED、Orbit 编译时引用的六位 HEX 输入、属性保存和预设菜单逻辑 |
| [Orbits.mc](tv-orbit/source/Orbits.mc) | Orbit 专用的八颗行星位置计算、缓存和绘制 |
| 各项目的 `resources*` | 设备资源、三种菜单语言和设备图像 |

Minimal 沿用手表本地 Storage 和 12 个预设色。其他三款的手表菜单和配套设置页共用 Properties。Terminal 的时间制式存储为 0／1／2，Orbit 存储为 0／12／24，分别代表跟随、12 小时和 24 小时。Orbit 的轨道比例沿用 2／0／1，分别对应内圈放大（默认）、近似实距和均衡分布，3 代表同心圆。`orbitRefreshDays` 存储更新间隔的天数，默认为 2。维护菜单时保留这些值、Storage 键、属性类型和各款默认值。

菜单先放时间制式和颜色，再放布局、电量、数据行，最后放采样频率。每款只列出实际支持的设置。配套设置的项目顺序与手表一致。经 USB 侧载的 PRG 使用手表菜单。手机设置页适用于通过 Connect IQ 商店安装的应用，直接输入 HEX。[Garmin 设置说明](https://forums.garmin.com/developer/connect-iq/w/wiki/4/new-developer-faq#app-settings)

## 本地构建与验证

安装 Garmin Connect IQ SDK 9.3.0 和 `fr265s` 设备定义，将 SDK 的 `bin` 加入 PATH，并让 `CIQ_DEVELOPER_KEY` 指向本地签名密钥。从**仓库根目录**运行以下 PowerShell，`$face` 可改为表中的任一项目。启动 Connect IQ Simulator 后运行最后一行，可以在模拟器中打开安装包。

| 项目 | 安装包 | 标签前缀 |
| --- | --- | --- |
| tv-minimal | TVMIN.prg | `v` |
| tv-terminal | TVTERM.prg | `tv-terminal-v` |
| tv-led | TVLED.prg | `tv-led-v` |
| tv-orbit | TVORBIT.prg | `tv-orbit-v` |

```powershell
$face = 'tv-minimal'
$packages = @{'tv-minimal'='TVMIN'; 'tv-terminal'='TVTERM'; 'tv-led'='TVLED'; 'tv-orbit'='TVORBIT'}
$file = $packages[$face]
monkeyc -f "$face/monkey.jungle" -d fr265s -y $env:CIQ_DEVELOPER_KEY -o "bin/$face/$file.prg" -r -w -l 3 -O 2
monkeydo "bin/$face/$file.prg" fr265s
```

仓库根目录的 `monkey.jungle` 可构建 Minimal。其他项目从同一份仓库检出构建，以便引用相邻的 `shared`。Terminal 和 LED 的字模已随项目提交。运行 `python tv-orbit/tools/make_orbits.py` 可用 Pillow 重建四张轨道底图，运行 `python tv-led/tools/make_fonts.py` 可重建七段字模。测试套件和星历核对脚本由维护者在本地运行。

## v1.2.0 验证结果

在 SDK 9.3.0 的 Forerunner 265S 模拟器中运行 49 项测试。另用同一把本地验证密钥分别编译旧版和新版，在旧版写入非默认设置，再以相同应用 ID 和文件名运行新版，四款均读回原值。表中大小按上面的发布选项和本地密钥测量。

| 表盘 | 测试 | PRG（字节） | 覆盖更新时核对的设置 |
| --- | ---: | ---: | --- |
| Minimal | 16 | 23,004 | 琥珀色、15 分钟间隔、电池图标 |
| Terminal | 14 | 27,772 | 12 小时制、楼层行、自定义文字颜色 |
| LED | 9 | 22,524 | 自定义颜色、17 秒校时、60% 大小、137% 高度 |
| Orbit | 10 | 34,252 | 12 小时制、同心圆、每 3 天更新 |

### 绘制和采样

- **Minimal** 亮屏复用 360 × 284 的内容区，仅时间变化时擦写 360 × 136 的时钟区域。默认每 3 秒查询心率，开启仅抬腕模式后沿用本次亮屏的首个有效值。[布局与功耗](tv-minimal/构建与功耗评估.md)
- **Terminal** 亮屏复用 248 × 204 的内容区。单独换分时只更新 248 × 62 的时间区域，心率变化只重绘显示心率的行。切换距离单位直接换算已采样的厘米数，保持原采样期限。
- **LED** 默认尺寸直接绘制字模。自定义尺寸使用 240 × 76 的源字图，最大亮屏缓存为 240 × 114，16 位像素占 54,720 字节。亮屏缓存分配失败时直接缩放源字图，源字图也无法分配时退回原生尺寸。
- **Orbit** 优先绘制 269 × 269 的合成星图。只有直接绘图的回退路径才持续保留底图引用。隐藏后重开表盘，仍在当前 UTC 时段时复用已算好的行星坐标。[精度与更新间隔](tv-orbit/README.md)

### 画面核对

在 360 × 360 的圆屏上导出 59 张模拟器截图。逐像素检查 13 对相邻分钟的常亮画面，亮点交集均为零。对比 6 组缓存刷新与完整重绘画面，含心率缺值、12／24 小时制切换和两种对齐方式，像素差异均为零。LED 使用字模遍历两种制式全天的时间，并单独复核加大后的 AM／PM，最大笔画宽度为 233 像素。

四款均由系统回调驱动。常亮只绘制调暗的时分与适用的 AM／PM，关屏时在读时、采样和绘制前返回。模拟器数据用于核对查询次数、布局与图形开销，实际续航需控制亮度、抬腕频率和常亮设置后在实表测量。

## 发布与更新

推送审查后的提交及版本标签，GitHub Actions 从标签检出源码，严格编译、签名并核对上传资产的 SHA-256。发布标题和正文写明表盘名和版本号，版本号与对应 manifest 一致。预览标签追加 `-preview.N`，工作流生成草稿供验证。一次发布四款时分批推送标签，每次最多三个，以触发每个标签的工作流。Minimal 稳定版使用仓库 Latest，其余下载链接固定到各自标签。[发布工作流](.github/workflows/release.yml) · [GitHub 标签推送规则](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#push)

发布完成后，从每个 Release 下载 PRG 并核对摘要、发布状态和首页入口。确认新版本可下载后移除同款旧 Release，保留 Git 标签，每款对外保留一个发布。重建当前公开版本时，只在该版标签上手动运行工作流并启用 `rebuild_release`。签名材料由 GitHub 的 `release` 环境管理，加密备份位于 `CIQ_RECOVERY_PEM_B64`，恢复口令由维护者单独保管。
