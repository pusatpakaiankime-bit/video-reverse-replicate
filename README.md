# 🎬 `video-reverse-replicate`
### 爆款视频帧级反推与任意产品/模特潮流复刻 Skill ｜ Frame-Accurate Viral Video Reverse & Product/Model Replication Skill

<p align="center">
  <a href="./README.zh-CN.md"><b>🇨🇳 纯中文文档 (Chinese Docs)</b></a> ｜
  <a href="./README.en.md"><b>🇬🇧 Full English Docs</b></a> ｜
  <a href="./docs/tutorial.zh-CN.md"><b>📖 中文保姆级图文教程</b></a> ｜
  <a href="./docs/tutorial.en.md"><b>📖 English Illustrated Tutorial</b></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Antigravity-Global_Skill-4285F4?style=flat-square" alt="Antigravity Skill" />
  <img src="https://img.shields.io/badge/Target_Model-Seedance_2.5-FF4B4B?style=flat-square" alt="Seedance 2.5" />
  <img src="https://img.shields.io/badge/Precision-0.03s_FFmpeg_Frame_Level-00C853?style=flat-square" alt="0.03s Frame Accuracy" />
  <img src="https://img.shields.io/badge/Language-中文_%7C_English-7C4DFF?style=flat-square" alt="Bilingual" />
  <img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="MIT License" />
</p>

![Visual Showcase Comparison](./assets/visual_showcase_comparison.jpg)

---

## 🌟 项目简介 / Overview (`v1.3` Anti-Glitch & Mirror-Selfie Matrix Edition)

- **🇨🇳 中文**：`video-reverse-replicate` (`v1.3`) 是面向 **Google Antigravity** 的全局视频反推与零翻车商品复刻技能（默认针对 **即梦 Seedance 2.5** 优化）。支持**三输入源**：① 参考视频（`.mp4`/链接）`0.03s` `ffmpeg` 硬切检测与 `4fps` 抽帧、② 现成 AI 视频提示词跨类诊断改写、③ **免视频直调 3 大内置爆款模版库（含源自 9 条爆款拉片的 `模版3` 极简买手客厅全身镜对镜自拍 `ABA` 6 人设矩阵 + 专属无字 `1080×1920` 空镜背景底座 `@图3`）**。同时内置**四大真机实测防穿帮护栏**：无背面图禁 360° 转背（防前胸印花贴后背拧头）、双手物理锚定（防空手鸡爪断指）、单侧右缘同源伸手（防左右双人隔空提衣）、宽肩衣架撑肩（防软衣塌缩成童装）。
- **🇬🇧 English**: `video-reverse-replicate` (`v1.3`) is a global **Google Antigravity** skill purpose-built for **Seedance 2.5 (Dreamina)**. Supporting **triple input modes**—① reference videos (`.mp4`/URL) via `0.03s` `ffmpeg` cut detection & `4fps` storyboards, ② existing AI video prompts/scripts, and ③ **zero-video built-in viral presets (including `Template 3`: Minimalist Monochrome Studio Mirror-Selfie `ABA` 6-Persona Matrix distilled from 9 viral clips + exclusive text-free `1080×1920` empty studio plate `@Image3`)**—it enforces **4 field-tested anti-glitch guardrails** (zero 360° back-spin head-twist, dual-hand prop anchoring, single-side right-border off-camera arms, and wide-hanger shoulder support).

---

## 🪞 `v1.3` 重磅新增：模版 3 极简买手客厅对镜自拍 `ABA` 矩阵 + 专属无字背景底座

![Template 3 Mirror Matrix & Exclusive Studio Plate](./assets/template3_mirror_matrix_storyboards.jpg)

> 🖼️ **下载专属无字 `1080×1920` 极简买手客厅空镜背景底座（可作为 `@图3` / `@Image3` 锁死品牌空间，0 文字乱码）**：
> 👉 [**`resources/studio_mirror_bg_1080x1920.png`**](./resources/studio_mirror_bg_1080x1920.png) ｜ [**查看模版 3 完整双语实战与 6 套人设分镜 (`Case 4`)**](./examples/case4_template3_mirror_selfie_matrix.md)

---

## 🎥 内置原视频与 4 套实战案例展示 / Included Reference Video & Worked Cases

> 🎬 **仓库内置完整参考原视频（点击在线查看或下载 `.mp4`）/ Full Original Reference Video (`.mp4` in Repo)**:
> 👉 [**`examples/demo_video/reference_video.mp4`**](./examples/demo_video/reference_video.mp4) (`576×1024`, `9:16`, `30 fps`, `20.30s`, `3.08 MB`)

| 原片动态预览<br>Ref Video (GIF) | 案例 1：纽扣法兰绒衬衫<br>Case 1: Flannel Shirt | 案例 2：Y2K 套头 34 号球衣<br>Case 2: Y2K Pullover Jersey | 案例 3 (`v1.1`)：现成上衣提示词改高腰西装阔腿裤<br>Case 3: Prompt Adapt → Wide-Leg Trousers |
| :---: | :---: | :---: | :---: |
| <img src="./assets/reference_video_preview.gif" width="175" /> | <img src="./assets/case1_flannel_shirt.jpg" width="175" /> | <img src="./assets/case2_pink_jersey_34.jpg" width="175" /> | <img src="./assets/case3_mocha_trousers.jpg" width="175" /> |
| [📄 12 镜双语拉片表<br>12-Shot Breakdown](./examples/case0_pure_reverse_breakdown.md) | [📄 案例 1 双语提示词<br>Case 1 16s Prompt](./examples/case1_plaid_shirt_16s.md) | [📄 案例 2 潮流配装提示词<br>Case 2 Y2K Prompt](./examples/case2_y2k_pink_jersey_16s.md) | [📄 案例 3 跨类重构双语提示词<br>Case 3 Trousers Prompt](./examples/case3_boutique_mocha_trousers.md) |

---

## 🧠 工作流架构与 4fps 帧级拉片 / Workflow Architecture & 4fps Storyboards

```mermaid
flowchart LR
    A["🎬 参考视频 + 产品/模特图<br/>Ref Video + Product/Model"] --> B["⚡ FFmpeg 硬切检测 + 4fps 抽帧<br/>0.03s Cut Detect & 4fps Sheets"]
    B --> C["📐 7 维物理镜头拆解<br/>7-Dim Physical Breakdown"]
    C --> D["🔧 结构校准 + 买手潮流配装<br/>Physical Calibration & Trend Styling"]
    D --> E["⏱️ 智能时长 (<14s 1:1 / 16s 浓缩)<br/>Smart Duration Adaptation"]
    E --> F["📋 单框含负面词一键复制提示词<br/>Unified Single-Box Seedance 2.5 Prompt"]
```

### 自动生成的 `4fps` 帧级分镜网格图 & 原始反推方法论卡片 / Automated `4fps` Contact Sheets & Rules Card

| `0.00s – 10.25s` (4fps Sheet 1) | `10.50s – 20.25s` (4fps Sheet 2) | 反推提示词方法论原图 / Methodology Card |
| :---: | :---: | :---: |
| <img src="./assets/storyboard_sheet_01.jpg" width="250" /> | <img src="./assets/storyboard_sheet_02.jpg" width="250" /> | <img src="./assets/prompt_rules_reference.jpg" width="320" /> |

---

## 📦 安装教程（双平台一键安装）/ Installation Guide

### 1. 安装前置工具 `ffmpeg` / Prerequisite: Install `ffmpeg`
- **Windows (PowerShell)**: `winget install Gyan.FFmpeg`
- **macOS (Homebrew)**: `brew install ffmpeg`
- **Ubuntu / Debian**: `sudo apt update && sudo apt install -y ffmpeg`

### 2. 安装全局 Skill / Install the Global Skill

#### 方法 A：一行命令直接克隆到 Antigravity 全局技能目录（最推荐 / Recommended 1-Liner）
- **Windows (PowerShell)**:
  ```powershell
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
  ```
- **macOS / Linux (Bash / Zsh)**:
  ```bash
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
  ```

#### 方法 B：运行一键安装脚本 / Run Installer Script (`install.ps1` / `install.sh`)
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

> ✅ **生效方式 / Activation**：安装完成后，在 Antigravity **新开一个对话（Start a new chat）**，输入 `/video-reverse-replicate` 或直接用自然语言发送即可自动触发！

---

## ⌨️ 全部使用指令大全（中英双语）/ Complete Command & Trigger Cheat Sheet

在 Antigravity 聊天框按顺序拖入附件，直接复制以下任一指令发送：
*(Drag attachments into Antigravity chat in order, then send any command below:)*

| 玩法模式 / Mode | 上传附件顺序 / Attachments | 中文触发指令 (Chinese Command) | English Trigger Command |
| :--- | :--- | :--- | :--- |
| **1. 换上装 + 模特（自动买手级潮流配下装/鞋包）**<br>*Hero Top + Model (Auto Fashion Styling)* | `视频.mp4` + `上装(@图1)` + `模特(@图2)` | `/video-reverse-replicate` 或 `反推视频，换成我的产品和模特` | `/video-reverse-replicate Reverse this video and replace with my product and model` |
| **2. 只换单品（不传模特图）**<br>*Single Product Swap Only* | `视频.mp4` + `产品(@图1)` | `/video-reverse-replicate 把视频里的产品换成我上传的这款` | `/video-reverse-replicate Replace the product in this video with my uploaded item` |
| **3. 全套多单品货盘替换**<br>*Full Multi-SKU Outfit Swap* | `视频.mp4` + `上装(@图1)` + `下装(@图2)` + `模特(@图3)` | `/video-reverse-replicate 全部换成我上传的这套上下装和模特` | `/video-reverse-replicate Replace the entire outfit and model with my uploaded items` |
| **4. 指定下装款式或自定义秒数**<br>*Custom Styling or Custom Duration* | `视频.mp4` + `上装(@图1)` + `模特(@图2)` | `/video-reverse-replicate 换成我的产品和模特，配纯白降落伞工装阔腿裤，做成 15 秒` | `/video-reverse-replicate Swap in my product and model, pair with white parachute cargo pants, make it 15s` |
| **5. 纯拆解原片（不换产品）**<br>*Pure Viral Video Breakdown* | `视频.mp4` | `/video-reverse-replicate 反推这条视频的提示词` | `/video-reverse-replicate Reverse-engineer the prompt for this video` |
| **6. 现成提示词/脚本改款 (`v1.1` 新增)**<br>*Adapt Existing AI Video Prompt* | `产品图(@图1)` + `模特图(@图2)`（无需原视频） | `[粘贴别人的提示词] 把这个提示词换成我的产品和模特` | `[Paste existing prompt] Adapt this prompt to my uploaded product and model` |
| **7. 免视频直调内置模版 (`v1.3` 升级)**<br>*Zero-Video Built-in Viral Presets* | 仅传 `产品图(@图1)` + `模特图(@图2)`（可选加 [`@图3` 专属无字客厅背景](./resources/studio_mirror_bg_1080x1920.png)） | `/video-reverse-replicate 用模版1`（居家拆细节）或 `用模版2`（女装店出街）或 **`用模版3`**（对镜自拍 `ABA` 零翻车矩阵，支持 `3A~3F` 6 种人设） | `/video-reverse-replicate Use Template 1` / `Use Template 2` / **`Use Template 3`** (Mirror-Selfie `ABA` 6-Persona Matrix) |
| **8. 把新片沉淀进模版库 (`v1.2` 新增)**<br>*Save New Viral Video as Preset* | （在任意一次反推完成后发送） | `把这个新玩法存成模版3` | `Save this choreography as Template 3` |
| **9. 批量反推 `./refs/` 目录**<br>*Batch Folder Reverse (`tasks.md`)* | 将多条视频放入工作区 `./refs/` | `/video-reverse-replicate 批量反推 ./refs/ 下的视频并生成 tasks.md` | `/video-reverse-replicate Batch reverse all videos in ./refs/ and generate tasks.md` |

---

## 🔥 核心规则详解 / Core Engine Rules

### 1. 跨品类物理结构自适应校准 / Physical Structure Calibration
详见双语手册 / Full Manuals：[`references/physical_calibration.md`](./references/physical_calibration.md) (中文) ｜ [`references/physical_calibration.en.md`](./references/physical_calibration.en.md) (English)

- **拉链夹克 ➡️ 单排纽扣衬衫** (`Zipper → Button Shirt`)：动作由“拉拉链”自动改写为“左手捏领座固定，右手将门襟纽扣自上而下逐颗推出扣眼”，拟音由拉链声切换为树脂纽扣滑出扣眼声。
- **开襟外套 ➡️ 套头无扣卫衣/球衣/T恤** (`Open Placket → Pullover Tee/Jersey`)：自动改写为“双手轻拉罗纹领圈测微弹回缩 + 手掌向下轻抚胸前印花 + 撑开领口展示后领内侧织带”，并在负面约束中拉黑 `拉链、纽扣、开衫门襟`。
- **松紧袖口 ➡️ 平直克夫袖 / 敞口七分袖叠穿** (`Elastic Cuff → Buttoned Cuff / 3/4 Layered Sleeve`)：自动校准为展平克夫压线摩挲绒面，或七分袖内叠穿模特同款长袖打底衫（符合头巾穿搭不露小臂逻辑）。
- **无口袋连衣裙 / 箱包 / 美妆百货**：自动将“插裤兜”改写为轻提裙摆微晃；箱包与美妆自动切换为磁吸扣/翻盖/旋盖/泵头按压与真实材质拟音。

### 2. 资深买手级潮流配装法则 / Trend-Driven Fashion Buyer Auto-Styling
只传单件上装时，**彻底换掉原片里老气或跨风格违和的旧裤子、旧皮包与旧鞋子**，遵循**全身主色 ≤ 3 色呼应法则**：
- **Blockcore 球衣 / Y2K 印花 T 恤** ➡️ 高腰复古浅水洗蓝阔腿直筒拖地牛仔裤 + 银色亮面软皮月牙腋下包 + 白藏青厚底复古运动板鞋。
- **Clean Fit 格纹法兰绒衬衫 / 针织开衫** ➡️ 高腰奶白/燕麦色垂感阔腿长裤 + 黑色/麂皮极简法棍腋下包 + 复古德训鞋/厚底乐福鞋。
- **摩登通勤 / 轻法式衬衫** ➡️ 高腰垂坠西装阔腿裤/醋酸阔腿裤 + 几何金属扣单肩包 + 方头玛丽珍单鞋。

### 3. 全时长智能适配 / Smart Adaptive Duration
- **原片 ≤ 15 秒（含 `< 14 秒` 短片）**：**`1:1` 原时长整数秒单条直出**（如 `9.6s` 直出 `10s`），绝不注水拖慢快切节奏！仅当用户主动要求加长时，才保持原快切速度补充 1–2 个高转化产品镜头。
- **原片 16–22 秒**：默认剔除非主推品冗余镜头，浓缩为 **`16 秒` 黄金单条直出（不分段）**。
- **原片 > 22 秒**：默认提炼 **`16 秒` 爆款精华单条**（或按需切段）。

### 4. 单框一体化输出（即梦 Seedance 2.5 一键直贴）/ Unified Single-Box Prompt for Seedance 2.5
1. 在 **即梦（Dreamina）** 选择 **Seedance 2.5**，设置画幅（如 `9:16`）与对应整数秒（如 `16s`）。
2. 按顺序上传参考图：第 1 张产品图（`@图1` / `@Image1`），第 2 张模特图（`@图2` / `@Image2`）。
3. **一次复制粘贴**：本技能输出的提示词已将 **正面分镜动作 + 材质环境音效（注明无背景音乐、无台词） + 末尾 `禁止出现：...` 负面约束** 合并在同一个文本框内，一键复制直接粘贴进单一输入框即可生成！

---

## 📂 仓库目录结构 / Repository Structure

```text
video-reverse-replicate/
├── SKILL.md                                  # Antigravity 核心技能主指令文件 (Core Skill Runbook)
├── README.md                                 # 中英双语旗舰主页 (Bilingual Homepage)
├── README.zh-CN.md                           # 纯中文主页 (Chinese README)
├── README.en.md                              # 纯英文主页 (English README)
├── install.ps1                               # Windows PowerShell 一键安装脚本
├── install.sh                                # macOS / Linux Bash 一键安装脚本
├── scripts/
│   ├── analyze_video.ps1                     # Windows FFprobe + 硬切点检测 + 4fps 分镜网格脚本
│   └── analyze_video.sh                      # macOS / Linux 跨平台拉片抽帧脚本
├── references/
│   ├── physical_calibration.md               # 跨品类物理结构校准与买手潮流配装手册 (中文)
│   ├── physical_calibration.en.md            # Physical Calibration & Fashion Styling Manual (EN)
│   ├── preset_templates.md                   # 内置快捷爆款模版库：模版1居家拆细节 / 模版2女装店出街 + 无限扩展 (中文)
│   └── preset_templates.en.md                # Built-in Viral Preset Templates Library (EN)
├── docs/
│   ├── tutorial.zh-CN.md                     # 中文保姆级图文实操教程
│   └── tutorial.en.md                        # English Illustrated Step-by-Step Tutorial
├── assets/                                   # 图文视觉教程素材与 4fps 实测分镜表
│   ├── reference_video_preview.gif           # 原视频内嵌动态预览 (Inline Animated GIF)
│   ├── visual_showcase_comparison.jpg        # 原片 -> 两款实测产品 + 真人模特 四联对照海报
│   ├── storyboard_sheet_01.jpg               # 4fps 帧级拉片网格图 1 (0.00s - 10.25s)
│   ├── storyboard_sheet_02.jpg               # 4fps 帧级拉片网格图 2 (10.50s - 20.25s)
│   ├── case1_flannel_shirt.jpg               # 实测产品图 1：黑白灰格纹法兰绒纽扣衬衫
│   ├── case2_pink_jersey_34.jpg              # 实测产品图 2：Y2K 甜酷 34 号七分袖套头球衣
│   ├── model_hijab.jpg                       # 实测模特图：雾霾蓝雪纺头巾微笑女模特
│   └── prompt_rules_reference.jpg            # 反推爆款提示词方法论原卡
├── resources/
│   └── studio_mirror_bg_1080x1920.png        # v1.3 专属无字极简黑白买手客厅 1080P 空镜背景底座 (@图3)
├── examples/
│   ├── demo_video/
│   │   └── reference_video.mp4               # 完整高清参考原视频 (Full 20.30s Reference MP4)
│   ├── case0_pure_reverse_breakdown.md       # 实战案例 0：原片 12 镜双语帧级拆解表
│   ├── case1_plaid_shirt_16s.md              # 实战案例 1：纽扣法兰绒衬衫 + 头巾模特 (双语 16s 单框提示词)
│   ├── case2_y2k_pink_jersey_16s.md          # 实战案例 2 (v1.3 加固)：Y2K 套头球衣零穿帮配装提示词
│   ├── case3_boutique_mocha_trousers.md      # 实战案例 3：现成上衣提示词跨类改高腰双褶西装阔腿裤
│   └── case4_template3_mirror_selfie_matrix.md # 实战案例 4 (v1.3)：模版3 对镜自拍 ABA 矩阵 + 专属无字背景 (@图3)
```

---

## 📄 License

Released under the [MIT License](./LICENSE).
