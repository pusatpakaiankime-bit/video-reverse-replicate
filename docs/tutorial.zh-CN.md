# 保姆级图文实操教程（中文版）— `video-reverse-replicate`

> [🇬🇧 Read English Tutorial](./tutorial.en.md) ｜ [🏠 返回双语主页](../README.md)

本教程将手把手带你完成从 **环境安装 ➡️ 扔入爆款视频与自家商品图 ➡️ 一键调用指令 ➡️ 复制单框提示词到即梦（Seedance 2.5）生成成片** 的全流程。

![全流程视觉对照](../assets/visual_showcase_comparison.jpg)

---

## 目录
1. [前置准备与一键安装](#1-前置准备与一键安装)
2. [全部触发指令与调用口令速查表](#2-全部触发指令与调用口令速查表)
3. [底层原理：帧级硬切检测与 4fps 视觉拉片](#3-底层原理帧级硬切检测与-4fps-视觉拉片)
4. [单品物理校准与买手级潮流配装实战](#4-单品物理校准与买手级潮流配装实战)
5. [智能时长规则（低于 14 秒 vs 超过 16 秒）](#5-智能时长规则低于-14-秒-vs-超过-16-秒)
6. [即梦（Seedance 2.5）粘贴与 `@图` 绑定实操步骤](#6-即梦seedance-25粘贴与-图-绑定实操步骤)
7. [批量视频反推（`./refs/` + `tasks.md`）教程](#7-批量视频反推refs--tasksmd教程)

---

## 1. 前置准备与一键安装

### 1.1 安装 `ffmpeg`（用于 `0.03s` 单帧级硬切点检测与 `4fps` 抽帧）
打开终端检查是否已安装：
```powershell
ffmpeg -version
```
若未安装：
- **Windows（PowerShell）**：`winget install Gyan.FFmpeg`
- **macOS（Homebrew）**：`brew install ffmpeg`
- **Ubuntu / Debian**：`sudo apt update && sudo apt install -y ffmpeg`

### 1.2 安装 `video-reverse-replicate` 全局技能

#### 方式一：一行 `git clone` 直接装入全局技能目录（推荐）
- **Windows (PowerShell)**：
  ```powershell
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
  ```
- **macOS / Linux (Bash/Zsh)**：
  ```bash
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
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

## 2. 全部触发指令与调用口令速查表

你可以用斜杠命令 **`/video-reverse-replicate`** 显式点名调用，也可以直接拖入视频和图片用自然语言触发：

| 使用场景 | 拖入对话的附件（注意上传顺序） | 直接发送的指令 / 口令模板 | 输出效果 |
| :--- | :--- | :--- | :--- |
| **① 爆款换我的上装 + 模特（自动潮流搭下装与鞋包）** | `参考视频.mp4` + `上装图(@图1)` + `模特图(@图2)` | `/video-reverse-replicate` 或 `反推视频，换成我的产品和模特` | 自动校准上装结构（纽扣/套头/袖口），按潮流买手三色法则重搭下装与鞋包，输出单框含负面约束提示词 |
| **② 只换单品（无模特图）** | `参考视频.mp4` + `产品图(@图1)` | `/video-reverse-replicate 把视频里的产品换成我这款` | 只替换核心商品并校准手部动作与材质音效，沿用原片人物形态 |
| **③ 全套货盘替换（上装+下装+鞋包+模特）** | `参考视频.mp4` + `上装(@图1)` + `下装(@图2)` + `包(@图3)` + `模特(@图4)` | `/video-reverse-replicate 全部换成我上传的这套产品和模特` | `100%` 锁定你自己的上下装与配饰成套复刻 |
| **④ 指定下装款式或指定秒数** | `参考视频.mp4` + `上装(@图1)` + `模特(@图2)` | `/video-reverse-replicate 换成我的产品和模特，配纯白降落伞工装阔腿裤，做成 15 秒` | 严格按你口头指定的下装与秒数编排镜头 |
| **⑤ 纯拆解爆款视频（不换产品）** | `参考视频.mp4` | `/video-reverse-replicate 反推这条视频的提示词` | 输出 7 维帧级拉片表 + 原样复刻单框提示词 |
| **⑥ 现成提示词/脚本跨类改款** | `产品图(@图1)` + `模特图(@图2)`（无需原视频） | `[粘贴别人的提示词] 把这个提示词换成我的产品和模特` | 自动诊断并修正上下装景别盲区（如上衣半身模板自动升级为阔腿裤全景）、洗净旧模特特征、输出单框提示词（见 [案例 3](../examples/case3_boutique_mocha_trousers.md)） |
| **⑦ 免视频直调 9 大爆款模版（`v1.7` 含 `模版1~9`）** | `产品(@图1)+模特(@图2)` **或** `已穿好四视图单图(@图1)`（`模版3~5` 可加对应空镜 `@图3`；`模版9` 支持单品一衣/一裙三穿或 2～3 色同款） | `用模版6` / `用模版7` / `用模版8` / `用模版9`（可附带 `做成15秒` / `给 Flow OmniFlash 1.2 用` / `到 ReelSmart 用 HappyWan 生成`） | 直接调用 9 套真机验证爆款骨架（含居家一镜到底、中古胡桃木双机位俯拍对镜、极简黑白钓鱼灯三脚架冷飒客厅、米白纱帘工作室挂衣怼镜转身秒换装），严格执行 `#0` 零改款铁律与双向买手潮流配装（见 [案例 6](../examples/case6_template6_onetake_and_omniflash.md)、[案例 7](../examples/case7_templates_7_and_8_dual_angle_and_tripod.md)、[案例 8](../examples/case8_template9_spin_transform_3looks.md)） |
| **⑧ 批量拆解 `./refs/` 文件夹** | （无需手动拖文件，视频放入工作区 `./refs/`） | `/video-reverse-replicate 批量反推 ./refs/ 下的参考视频并生成 tasks.md` | 逐条归档至 `./reverse/[视频名]/`，输出 `tasks.md` 总清单并停下等你确认 |

---

## 3. 底层原理：帧级硬切检测与 4fps 视觉拉片

很多普通反推提示词之所以时间轴乱飘、漏掉关键动作，是因为没有做帧级切点检测。本技能内置了 [`scripts/analyze_video.ps1`](../scripts/analyze_video.ps1)（及跨平台 [`scripts/analyze_video.sh`](../scripts/analyze_video.sh)）：

1. **`ffprobe` 读取底层流参数**：精确提取 `576×1024 (9:16)`、`30 fps`、总时长 `20.300s`。
2. **`ffmpeg showinfo` 硬切检测**：精准抓出全部 11 个硬切帧时间戳（精确到 `0.033s`）：
   `0.000s, 2.033s, 4.467s, 5.567s, 6.667s, 7.900s, 9.100s, 10.333s, 12.033s, 13.967s, 17.633s, 18.900s`
3. **`4 fps`（每 `0.25 秒` 一帧）网格分镜图**：直接供多模态模型逐格核对手指捏合位置、拉链/纽扣轨迹与转身方向：

| 0.00s – 10.25s（手部单品拆解篇） | 10.50s – 20.25s（合拢转场与真人 360° 试穿篇） |
| :---: | :---: |
| ![Sheet 1](../assets/storyboard_sheet_01.jpg) | ![Sheet 2](../assets/storyboard_sheet_02.jpg) |

> 🎬 **点击查看/下载本仓库附带的完整示例原视频**：[`examples/demo_video/reference_video.mp4`](../examples/demo_video/reference_video.mp4)

---

## 4. 单品物理校准与买手级潮流配装实战

### 为什么不能“只替换衣服名字”？
原视频是一条**酒红细格纹立领拉链夹克（带松紧灯笼袖口）+ 黑头巾不露脸**的视频。
- 如果你上传的是**黑白格纹纽扣衬衫（平直纽扣克夫袖）**，照抄“拉拉链、拉松紧袖”会导致生成画面严重穿模（衬衫凭空长出拉链！）。本技能会自动改写为**单排黑纽扣逐颗推出扣眼 + 展平克夫袖口并用拇指摩挲磨毛法兰绒面**（详见 [案例 1](../examples/case1_plaid_shirt_16s.md)）。
- 如果你上传的是**粉色 `Pretty 34` 七分袖套头运动球衣（无扣无拉链）**，本技能不仅自动改写为**轻拉深藏青罗纹领圈测回弹 + 轻抚胸前印花 + 七分袖内叠穿米白长袖打底**，还会触发**买手级 Y2K Blockcore 潮流重塑**——把原片土气的束脚棉裤、棕色老式皮包和木屐鞋一并升级为**高腰复古浅水洗蓝阔腿拖地牛仔裤 + 银色亮面月牙单肩腋下包 + 白藏青厚底复古运动板鞋**（详见 [案例 2](../examples/case2_y2k_pink_jersey_16s.md)）。

---

## 5. 智能时长规则（低于 14 秒 vs 超过 16 秒）

- **原片 ≤ 15 秒（含低于 14 秒，如 `8s`、`10s`、`13s`）**：**严禁硬拖水凑 16 秒**！原片 `9.6 秒` 就直接输出 **`10 秒` 单条直出提示词**，100% 保留原片快切卡点密度。只有你明确要求扩充秒数时，才会保持原快切速度不变、额外新增 1–2 个高转化产品微距/背面镜头填满时长。
- **原片 16–22 秒（如示例原片 `20.3s`）**：自动剔除不展示你主推品的次要冗余镜头，浓缩为 **`16 秒` 黄金单条直出**。
- **原片 > 22 秒**：默认提炼 `16 秒` 爆款精华单条（或按你要求切段）。

---

## 6. 即梦（Seedance 2.5）粘贴与 `@图` 绑定实操步骤

1. 打开 **即梦（Dreamina）** 视频生成界面，模型选择 **Seedance 2.5**。
2. 画幅比例选 **`9:16`**（横屏片选 `16:9`），生成时长滑块调至提示词标明的整数秒（如 **`16s`** 或 **`10s`**）。
3. 在参考图上传区：
   - **第 1 张上传你的产品白底/平铺图**（对应 `@图1`）；
   - **第 2 张上传你的模特图**（对应 `@图2`）。
4. **一键粘贴单框提示词**：
   - 本技能输出的提示词**已将正面分镜、环境拟音与末尾 `禁止出现：...` 负面约束合在同一个文本框内**，点击代码块右上角复制按钮一次贴入主输入框即可，无需分两次粘贴！
   - *小贴士*：若网页输入框需要激活图片引用标签，在粘贴后将文字中的 `@图1`、`@图2` 重新敲 `@` 点选对应上传缩略图即可直出成片。

---

## 7. 批量视频反推（`./refs/` + `tasks.md`）教程

1. 在电脑新建一个工作文件夹（例如 `my-viral-batch`），在里面创建 `refs` 子文件夹，放入 `N` 条参考视频。
2. 在 Antigravity 中将该文件夹设为当前工作区，发送：
   ```text
   /video-reverse-replicate ./refs/ 目录下有多条参考视频，请逐条反推提示词并生成总任务清单 tasks.md
   ```
3. 技能会自动逐条运行 `ffmpeg` 帧级拉片，输出到 `./reverse/[视频名]/` 下，并生成 `tasks.md` 汇总表，随后**自动停下等待你确认清单与费用估算**，绝不会擅自发起任何外部扣费请求。
