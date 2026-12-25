# 保姆级图文实操教程（中文版）— `video-reverse-replicate` (`v1.9.0`)

> [🇬🇧 Read English Tutorial](./tutorial.en.md) ｜ [🏠 返回双语主页](../README.md) ｜ [📖 12 大内置模版库](../references/preset_templates.md)

本教程将手把手带你完成从 **环境安装 ➡️ 扔入爆款视频 / 免视频直调 12 大模版（含免模特单图直出 `模版12`）+ 自家商品/模特/空镜图 ➡️ 适配即梦 Seedance 2.5 / ReelSmart (`HappyWan`) / Google Flow (`Omni 1.2 Flash`) 出片 ➡️ 逐帧质检 + 无损合成对标原装音乐 ➡️ Lark 多端归档** 的完整工作流。

![全流程视觉对照](../assets/visual_showcase_comparison.jpg)

---

## 目录
1. [前置准备与一键安装 / 升级](#1-前置准备与一键安装--升级)
2. [全部触发指令与调用口令速查表（`模版1`～`模版12`）](#2-全部触发指令与调用口令速查表模版1模版12)
3. [底层原理：帧级硬切检测与 `4fps` / `10fps` 视觉拉片](#3-底层原理帧级硬切检测与-4fps--10fps-视觉拉片)
4. [`#0` 零改款铁律、物理校准与双向买手级潮流配装](#4-0-零改款铁律物理校准与双向买手级潮流配装)
5. [`6s–30s+` 抽屉式弹性时长引擎（绝不慢放注水）](#5-6s30s-抽屉式弹性时长引擎绝不慢放注水)
6. [三大平台出片实操：即梦 Seedance 2.5 / ReelSmart (`HappyWan`) / Google Flow (`Omni 1.2 Flash`)](#6-三大平台出片实操即梦-seedance-25--reelsmart-happywan--google-flow-omni-12-flash)
7. [成片逐帧验收、对标原装音乐无损合成与 Lark 归档闭环（`v1.8` 新增）](#7-成片逐帧验收对标原装音乐无损合成与-lark-归档闭环v18-新增)
8. [批量视频反推（`./refs/` + `tasks.md`）与内置演示视频库](#8-批量视频反推refs--tasksmd与内置演示视频库)

---

## 1. 前置准备与一键安装 / 升级

### 1.1 安装 `ffmpeg`（用于帧级硬切检测、抽帧质检与无损配乐合成）
打开终端检查是否已安装：
```powershell
ffmpeg -version
```
若未安装：
- **Windows（PowerShell）**：`winget install Gyan.FFmpeg`
- **macOS（Homebrew）**：`brew install ffmpeg`
- **Ubuntu / Debian**：`sudo apt update && sudo apt install -y ffmpeg`

### 1.2 安装或升级 `video-reverse-replicate` 全局技能至 `v1.9.0`

#### 方式一：一行 `git clone` / `git pull`（推荐）
- **Windows (PowerShell)**：
  ```powershell
  # 全新安装
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
  # 已有旧版一键升级至 v1.9.0
  git -C "$HOME\.gemini\config\skills\video-reverse-replicate" pull
  ```
- **macOS / Linux (Bash/Zsh)**：
  ```bash
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
  # 已有旧版升级
  git -C ~/.gemini/config/skills/video-reverse-replicate pull
  ```

#### 方式二：克隆仓库后运行一键安装脚本
```powershell
# Windows PowerShell
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git
cd video-reverse-replicate
powershell -ExecutionPolicy Bypass -File .\install.ps1
```
```bash
# macOS / Linux
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git
cd video-reverse-replicate
bash ./install.sh
```

安装完成后，**新开任意一个 Antigravity 对话**即可使用 `/video-reverse-replicate` 或自然语言直接触发！

---

## 2. 全部触发指令与调用口令速查表（`模版1`～`模版12`）

你可以用斜杠命令 **`/video-reverse-replicate`** 显式点名调用，也可以直接拖入视频/链接/图片用自然语言触发：

| 使用场景 | 拖入对话的附件（注意顺序） | 直接发送的指令 / 口令模板 | 输出效果 |
| :--- | :--- | :--- | :--- |
| **① 爆款视频/链接换自家产品 + 模特** | `参考视频.mp4` 或 TikTok 链接 + `产品(@图1)` + `模特(@图2)`（可选 `空镜(@图3)`） | `分析这个视频并换成我的产品和模特，搭配要时尚` | 帧级拉片 + 物理结构校准 + 双向时尚买手配装 + 输出单框含负面约束提示词 |
| **② 只换单品（无模特图）** | `参考视频.mp4` + `产品(@图1)` | `/video-reverse-replicate 把视频里的产品换成我这款` | 替换主推单品并校准手部动作与拟音，保留原片人物形态 |
| **③ 现成提示词跨类改款** | `产品(@图1)` + `模特(@图2)`（无需原视频） | `[粘贴别人提示词] 把这个提示词换成我的产品和模特` | 诊断并修复上下装景别盲区、洗净旧模特特征，输出纯物理单框提示词（[案例 3](../examples/case3_boutique_mocha_trousers.md)） |
| **④ 免视频直调 `模版1`～`模版9`** | `产品(@图1)+模特(@图2)` **或** `四视图单图(@图1)`（`模版3~5` 可加空镜 `@图3`） | `用模版3` / `用模版6` / `用模版7` / `用模版9`（可附 `15秒`、`给 Flow Omni 1.2 Flash 用`） | 直调居家拆细节、女装店出街、极简客厅、欧式街拍、落日梧桐、居家一镜到底、中古胡桃木双机位、三脚架冷飒客厅、纱帘转身秒换装 |
| **⑤ 免视频直调 `模版10` 格栅柜对镜（`v1.8` 新增）** | `上装/单品(@图片1)` + `长发或头巾模特(@图片2)` + `fluted_cabinet_studio_bg_1080x1920.png (@图片3)` | `用模版10，生成 3 个色号 13 秒，带点不同动作，搭配下装要时尚` | 锁定第 4 张无字黑白格栅柜空镜，自动分配 `10A` 3 套防同质化动作与不同色系阔腿裤，全程 0 转背、头巾/长发通吃（[案例 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md)） |
| **⑥ 免视频直调 `模版11` 一品三搭** | `下装(@图片1)` + `模特(@图片2)` | `用模版11（一裤三穿），做 13 秒 HappyWan 720P` | `0–1s` 三连爆闪剧透钩子 + 3 套不同风格叠穿 + 3 次无头裤型/腰头大特写，`75°` 侧身回眸防转背穿帮（[案例 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md)） |
| **⑦ 免视频直调 `模版12` 原材溯源形变（`v1.9` 新增·免模特）** | **仅上传 `1张商品图(@图片1)`**（无需模特图！） | `用模版12，材质是华夫格，生成 HappyWan 9:16 15秒 720P`（或 `用模版12 公羊开场版`） | 自动匹配 4 大材质源头（棉铃/公羊/蚕茧）→ 纺纱绕锭 → 织布分裁片 → 成衣与波浪/内衬质感秀 → 叠装防尘袋；黑衣自动切浅燕麦灰台面防糊边（[案例 10](../examples/case10_template12_raw_material_morph_ad.md)） |
| **⑧ 全自动 ReelSmart 生片 + 原装音乐 + 传 Lark** | TikTok 链接 + 指定 Lark `PRODUCT` 行号（如 `第31,32,33行`） | `去 Lark 提取第 31,32,33 产品/模特/背景图，按这条视频生成 3 支不同动作 13 秒 HappyWan 720P，配原装音乐并上传回 Lark` | 自动拉图 → 写 3 套差异化提示词 → `ego-browser` 提单并拉回成片 → 逐帧质检 → 无损合成原装音乐（保留 V1 + 输出 V2 BGM）→ 归档回 Lark 4 张表 |
| **⑨ 批量拆解 `./refs/` 目录** | 视频放入工作区 `./refs/` | `/video-reverse-replicate 批量反推 ./refs/ 并生成 tasks.md` | 逐条归档 `./reverse/[视频名]/`，生成 `tasks.md` 后停下待你确认费用 |

---

## 3. 底层原理：帧级硬切检测与 `4fps` / `10fps` 视觉拉片

很多普通反推提示词时间轴乱飘、漏掉同轴跳切，是因为只看稀疏截图。本技能内置 [`scripts/analyze_video.ps1`](../scripts/analyze_video.ps1)（及跨平台 [`scripts/analyze_video.sh`](../scripts/analyze_video.sh)）：

1. **`ffprobe` 读取底层流参数**：精确提取画幅（如 `9:16`）、帧率（`24/30 fps`）与精确秒数。
2. **`ffmpeg showinfo` 双阈值硬切检测**：精确抓出每个硬切帧时间戳（精确到 `0.033s`）；遇到锁三脚架固定背景的同轴跳切视频，自动补跑 `scene>0.05` 低阈值 + `10fps (0.10s)` 百格逐帧图防漏切。
3. **`4fps` 网格分镜图**：逐格核对手指捏合锚点、拉链/纽扣轨迹、面料肌理与转角安全边界：

| 0.00s – 10.25s（手部单品拆解篇） | 10.50s – 20.25s（合拢转场与试穿篇） |
| :---: | :---: |
| ![Sheet 1](../assets/storyboard_sheet_01.jpg) | ![Sheet 2](../assets/storyboard_sheet_02.jpg) |

> 🎬 **新老模版实拍/生成演示视频下载观看**（见第 8 节完整目录）：
> - 模版 1 原视频：[`examples/demo_video/reference_video.mp4`](../examples/demo_video/reference_video.mp4)
> - 模版 10 & 模版 11 真机生成动态预览（V1 无音乐原片）：
>   ![Templates 10 & 11 Live Motion Preview](../assets/templates_10_11_preview.gif)

---

## 4. `#0` 零改款铁律、物理校准与双向买手级潮流配装

### 4.1 `#0` 最高零改款红线（真机踩坑总结）
- **松紧抽褶弯刀裤**：严禁写“平滑高腰 / 立体压缝 / 直筒长裤”，否则模型会偷偷生成西装纽扣与门襟拉链！必须写死“整圈多道平行车线松紧抽褶高腰头（无扣无拉链无裤耳）+ 弧形弯刀廓形”。
- **全棉灯芯绒直筒宽松长裤（`模版11` 实测）**：锁死细竖坑条灯芯绒绒感、奶白扁平棉质抽绳蝴蝶结、宽松直筒盖鞋裤脚（绝不缩口成束脚裤、绝不露脚踝）。
- **拼色立体华夫格长袖上衣（`模版10` 实测）**：锁死立体凹凸小方格华夫格（Waffle Knit）肌理、前胸至上袖柔和弧形撞色拼接线与**自然垂放宽松衣摆（绝不塞腰）**，并显式拦截商品图里的圆形面料放大气泡与英文标题。
- **模特与包包原貌锁死**：长发无头巾模特绝不擅自戴头巾；头巾模特严密遮发不露腿脚踝/腰腹；四视图里如果是单肩长带包绝不改写成手提包。

### 4.2 双向买手级潮流配装（「传上装搭时髦下装，传下装搭时髦上装」）
- **单传上装**：按风格材质碰撞自动配高街下装 + 包袋 + 鞋履（例如同款 3 色华夫格分别配纯黑双褶阔腿西装裤、冷烟灰阔腿西装裤、法式奶油象牙白阔腿西装裤，全身主色 `≤ 3` 色，绝不 3 条全穿同一条黑裤）。
- **单传下装**：自动配**正肩修身全塞腰上装或精准齐腰短外套**，100% 露出主推下装的高腰头、抽绳/双褶与斜插袋，并将景别升级为微低机位全身全景拉出三七分大长腿。

---

## 5. `6s–30s+` 抽屉式弹性时长引擎（绝不慢放注水）

- **短时长（`6s–10s`）**：1:1 保留原片快切卡点密度，不注水不硬拖。
- **黄金中时长（`11s–15s`）**：在中段抽屉式插入 `1.2s–1.8s` 卖货细节镜（如 `1.18×–1.22×` 同轴推进放大华夫格/灯芯绒肌理、轻捏领角/腰头抽绳、迎面走近两步秀垂感）。
- **超 15 秒（`16s–30s+`）**：
  - 支持长秒数的模型（如 ReelSmart `HappyWan` `16s–45s`）输出**三段式 5 锚点锁手单条直出版**；
  - `15s` 上限模型用同一张空镜 `@图3` 锁死光位，自动拆成 **`Part 1 + Part 2`** 硬切无缝直拼。

---

## 6. 三大平台出片实操：即梦 Seedance 2.5 / ReelSmart (`HappyWan`) / Google Flow (`Omni 1.2 Flash`)

### 6.1 即梦（Seedance 2.5）单框直贴
1. 选 **Seedance 2.5**、画幅 **`9:16`**、整数秒数（如 `13s` / `15s` / `16s`）。
2. 按序上传 `@图1`（产品）、`@图2`（模特）、可选 `@图3`（专属空镜）。
3. 技能已将**正向分镜 + 物理拟音 + 末尾 `禁止出现：...`** 合并在**同一个代码块**，整段一次粘贴即可（若网页需激活图片标签，按提示重敲 `@` 点选缩略图）。

### 6.2 ReelSmart（`HappyWan` / `Seedance 2.5`）浏览器自动直连（`v1.8` 防坑升级）
- 入口：`https://reelsmart.my/zh-CN/image-gen?mode=video` → 切到 **`全能参考`**。
- **线路与价格预检**：自动核对 `经济版` / `稳定版` 可用性与扣费（如遇 `经济版暂不可用` 或 `409 MARGIN_GUARD` 未扣费，立刻如实汇报，绝不擅自切换更贵规格）。
- **原生交互式 `@图片1/2/3` 绑定**：逐个键入 `@` 点选下拉菜单生成真正标签芯片，并校验 `rawAtCount === 0` 且芯片数 `100%` 匹配。
- **无超时拉片**：对 `15MB+` 720P/1080P 成片走浏览器内 `3MB` 分片流下载落盘，彻底杜绝 15 秒评估超时，完成后自动关闭任务空间。

### 6.3 Google Flow / `Google Omni 1.2 Flash` 单次 15 秒纯正向直出
- 对话时加上「**给 Flow / Omni 1.2 Flash 用**」：自动去掉即梦专属 `@图1` 符号与末尾长串负面词（避免 Google 模型“粉红大象效应”把负面词里的墨镜/多人反向画出来），改用纯正向唯一性排他句式并同步输出**中英双版**（Flow 原生页面优先贴英文版）。

---

## 7. 成片逐帧验收、对标原装音乐无损合成与 Lark 归档闭环（`v1.8` 新增）

### 7.1 成片严格验收（每条必过）
1. **严格解码检查**：`ffmpeg -v error -xerror -i V1.mp4 -f null -` 必须零报错。
2. **人工级视觉抽检**：抽出 `opening_{id}.jpg`（确认首帧睁眼自然微笑）+ `3fps` 全片接触表 + `6 格高清关键帧`，逐格核查 3 图锁定、面料肌理、手指数量、背景有无文字乱码。

### 7.2 保留 V1 原片 + 无损合成对标原装音乐（V2 BGM）
永远保留未配乐的 **V1 原片留档**，另行以 `-c:v copy` 视频流零重编码直出 **V2 原声配乐版**：
```bash
ffmpeg -y -i V1.mp4 -i source_full_music.mp3 \
  -map 0:v:0 -map 1:a:0 \
  -c:v copy \
  -af "afade=t=out:st=12.78:d=0.26" \
  -c:a aac -b:a 192k -ar 44100 -ac 2 \
  -shortest -movflags +faststart \
  V2-BGM.mp4
```
合成后再跑一次 `-xerror` 与 `volumedetect` 响度检查，并在归档备注中如实标明 **`AI 待审样片，禁作销售版`** 与 **`音乐商用权未核`**。

### 7.3 三端必传默认闭环（KM Fashion 中台 + Google Drive + Lark）
- **默认三端同步（`v1.9.1` 固化规则）**：每批成片在质检与原装音乐无损合成完毕后，默认**必须同步上传 KM Fashion 视频中台（获取 `JM` 编号）、Google Drive（`中台同步/在用` 保留 V1+V2、`AI VIDEO` 及 `D:\video\`）与 Lark 双工作簿（`「TIKTOK 视频」` + `「视频中台 · D盘视频」`）**。
- **适配 `PRODUCT` `C` 列 `BACKGROUND` 与非破坏性多版本追加**：若同产品行 `D` 列已有历史成片（如头巾版），新版本（如长发托特包版）V1 写空白 `E`/`H` 列，V2 与 Drive/中台链接在 `F`/`I`、`J`/`K` 列读取原富文本后**追加**绝不覆盖旧版；动态扫描空行同步写入 `视频截图`、`对标教学`、`提示词全文` 与 `「视频中台 · D盘视频」` 并做 100% 双表回读校验。

---

## 8. 批量视频反推（`./refs/` + `tasks.md`）与内置演示视频库

### 8.1 批量反推 `./refs/`
1. 在工作区新建 `refs` 文件夹放入多条参考视频，发送：
   ```text
   /video-reverse-replicate ./refs/ 目录下有多条参考视频，请逐条反推提示词并生成总任务清单 tasks.md
   ```
2. 技能逐条运行 `ffmpeg` 帧级拉片归档至 `./reverse/[视频名]/`，汇总生成 `tasks.md` 后**停下等待你确认费用**，绝不擅自扣费。

### 8.2 仓库内置轻量演示视频库（均为无第三方配乐的干净演示片）

| 模版 | 演示视频文件（可直接下载播放） | 对应图文案例 |
| :--- | :--- | :--- |
| **`模版1`** 居家拆细节 | [`examples/demo_video/reference_video.mp4`](../examples/demo_video/reference_video.mp4) (`3.0 MB`) | [Case 0–2](../examples/case1_plaid_shirt_16s.md) |
| **`模版9`** 纱帘转身秒换装（一裙三穿） | [`examples/demo_video/template9_spin_transform_demo.mp4`](../examples/demo_video/template9_spin_transform_demo.mp4) (`1.3 MB`) | [Case 8](../examples/case8_template9_spin_transform_3looks.md) |
| **`模版10A`** 黑白格栅柜托特包长发对镜 | [`examples/demo_video/template10A_fluted_studio_tote_demo.mp4`](../examples/demo_video/template10A_fluted_studio_tote_demo.mp4) (`0.83 MB`) | [Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md) |
| **`模版10B`** 黑白格栅柜理肩带头巾对镜 | [`examples/demo_video/template10B_fluted_studio_hijab_demo.mp4`](../examples/demo_video/template10B_fluted_studio_hijab_demo.mp4) (`0.84 MB`) | [Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md) |
| **`模版11`** 居中衣架一裤三穿（灯芯绒长裤） | [`examples/demo_video/template11_1item3ways_corduroy_demo.mp4`](../examples/demo_video/template11_1item3ways_corduroy_demo.mp4) (`0.97 MB`) | [Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md) |
