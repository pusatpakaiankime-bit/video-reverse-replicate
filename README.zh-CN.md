# 🎬 `video-reverse-replicate` — 爆款视频帧级反推与任意产品/模特潮流复刻 Skill

<p align="center">
  <b>简体中文</b> ｜ <a href="./README.en.md">English</a> ｜ <a href="./README.md">中英双语主页 (Bilingual)</a> ｜ <a href="./docs/tutorial.zh-CN.md">📖 保姆级图文教程</a>
</p>

![全流程视觉展示](./assets/visual_showcase_comparison.jpg)

**`video-reverse-replicate`** 是一款专为 **Google Antigravity** 打造的全局 AI 视频拆解与爆款复刻技能（默认针对 **即梦 Seedance 2.5** 深度优化）。它通过 `ffmpeg` 单帧级硬切点检测与 `4fps` 分镜抽帧，将任意爆款短视频反推为**纯物理机械描述（「时间 + 机位 + 动作方向 + 接触」）**提示词，并支持一键替换为你自己的**任意品类产品与真人模特**，自带**物理结构校准、资深潮流买手全身配装、智能时长适配与单框一体化负面约束**。

---

## 🎥 演示原视频与素材对照（含仓库内置 `.mp4` 原片）

> 📥 **完整高清原片（MP4）下载/在线查看**：[**`examples/demo_video/reference_video.mp4`**](./examples/demo_video/reference_video.mp4)（竖屏 `9:16`，`576×1024`，`30fps`，`20.30s`）

| 原片动态预览（GIF） | 换款案例 1：纽扣法兰绒衬衫 | 换款案例 2：Y2K 套头七分袖球衣 | 替换真人模特（`@图2`） |
| :---: | :---: | :---: | :---: |
| <img src="./assets/reference_video_preview.gif" width="200" /> | <img src="./assets/case1_flannel_shirt.jpg" width="200" /> | <img src="./assets/case2_pink_jersey_34.jpg" width="200" /> | <img src="./assets/model_hijab.jpg" width="200" /> |
| [查看 12 镜帧级拉片表](./examples/case0_pure_reverse_breakdown.md) | [查看案例 1 完整 16s 提示词](./examples/case1_plaid_shirt_16s.md) | [查看案例 2 潮流买手版提示词](./examples/case2_y2k_pink_jersey_16s.md) | 完整露脸微笑 + 内搭叠穿统一 |

---

## ✨ 六大核心能力

1. **`0.03s` 单帧级硬切检测 + `4fps` 分镜表**：内置 [`scripts/analyze_video.ps1`](./scripts/analyze_video.ps1) 与 [`scripts/analyze_video.sh`](./scripts/analyze_video.sh)，自动调用 `ffprobe`/`ffmpeg` 提取精确切镜时间戳与连续分镜网格图，彻底杜绝漏镜头与时间轴漂移。
2. **跨品类物理结构自适应校准**：绝不只是“替换颜色名词”——原片“拉拉链”遇到**纽扣衬衫**自动改为逐颗解扣，遇到**套头卫衣/球衣**自动改为领圈弹力测试与抚平印花；“拉松紧袖”自动校准为平直克夫摩挲或敞口七分袖叠穿；物理拟音（Foley）同步切换。
3. **资深潮流买手全身配装（Auto-Styling）**：当你只传一件上装时，拒绝保留原片土味或撞色的旧裤子、旧皮包与旧鞋子！自动按流派（**Y2K Blockcore / Clean Fit / 摩登轻法式 / 复古酷飒**）及**全身三色呼应铁律**成套重塑下装、包袋与鞋履。
4. **全时长智能适配（`<14s` 原长直出 / `>16s` 黄金浓缩）**：
   - **原片 ≤ 15 秒（含低于 14 秒）**：按原片秒数 `1:1` 整数秒单条直出，绝不硬拖慢动作毁掉卡点节奏；
   - **原片 ≥ 16 秒**：默认剔除次要冗余镜头，精炼为 **`16 秒` 单条直出（不分段）**。
5. **纯物理机械铁律 + 单框一体化负面约束**：严格遵循「时间 + 机位 + 动作方向 + 接触」，禁用“很唯美/很激烈/很时尚”等空词；写清真实材质音效并注明「无背景音乐、无台词」；**负面约束（`禁止出现：...`）直接合入同一文本框末尾，一键复制直贴即梦 Seedance 2.5**。
6. **支持 `./refs/` 批量反推与扣费确认门禁**：支持批量生成 `tasks.md` 总任务清单，任何外部扣费生成前强制估算费用并停下等待用户确认。

---

## 🚀 一键安装

> **前置依赖**：确保系统已安装 `ffmpeg`（Windows 执行 `winget install Gyan.FFmpeg`；macOS 执行 `brew install ffmpeg`）。

### Windows (PowerShell)
```powershell
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
```

### macOS / Linux (Bash / Zsh)
```bash
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
```

*(或者克隆到任意目录后运行 `.\install.ps1` 或 `bash ./install.sh`。安装后新开任意 Antigravity 对话即可生效！)*

---

## ⌨️ 常用指令与调用口令

在 Antigravity 对话框拖入文件并发送：

- **换上装 + 换模特（自动潮流搭下装与鞋包）**
  - 附件：`参考视频.mp4` + `上装图(@图1)` + `模特图(@图2)`
  - 指令：`/video-reverse-replicate` 或 `反推这条视频，换成我的产品和模特`
- **只换单品（不传模特图）**
  - 附件：`参考视频.mp4` + `产品图(@图1)`
  - 指令：`/video-reverse-replicate 把视频里的产品换成我上传的这款`
- **全套货盘替换（上衣 + 裤/裙 + 鞋包 + 模特）**
  - 附件：`参考视频.mp4` + `上衣(@图1)` + `下装(@图2)` + `模特(@图3)`
  - 指令：`/video-reverse-replicate 全部换成我上传的这套产品和模特`
- **口头指定下装或指定秒数**
  - 指令：`/video-reverse-replicate 换成我的产品和模特，配纯白降落伞工装阔腿裤，做成 15 秒`
- **纯反推原视频**
  - 附件：`参考视频.mp4`
  - 指令：`/video-reverse-replicate 反推这条视频的提示词`
- **现成 AI 视频提示词改款（`v1.1` 新增：无需原视频，支持上衣模板改卖裤装/裙装）**
  - 附件：`产品图(@图1)` + `模特图(@图2)`
  - 指令：`[直接粘贴别人的提示词] 把这个提示词换成我的产品和模特`（参见 [案例 3：女装店上衣模板跨类重构为卡其棕高腰双褶西装阔腿裤](./examples/case3_boutique_mocha_trousers.md)）
- **免视频直接点菜内置模版（`v1.3` 升级：含 `模版3` 对镜自拍零翻车矩阵 + 专属无字客厅空镜背景 `@图3`！）**
  - 附件：`产品图(@图1)` + `模特图(@图2)`（用 `模版3` 时可额外上传 [`resources/studio_mirror_bg_1080x1920.png`](./resources/studio_mirror_bg_1080x1920.png) 作为 `@图3` 锁死背景）
  - 指令：`/video-reverse-replicate 用模版1`（居家单侧伸手拆细节+半侧身试穿，已内置四大防穿帮护栏）、`/video-reverse-replicate 用模版2`（女装店理货打包+推门出街走秀）、或 **`/video-reverse-replicate 用模版3`**（极简买手客厅对镜自拍 `ABA` 6 人设零翻车矩阵，详见 [案例 4](./examples/case4_template3_mirror_selfie_matrix.md)）！
- **批量反推 `./refs/` 目录**
  - 指令：`/video-reverse-replicate 批量反推 ./refs/ 下的参考视频并生成 tasks.md`

👉 完整即梦（Seedance 2.5）粘贴与 `@图` 绑定实操步骤请阅读：[**📖 保姆级图文实操教程（中文版）**](./docs/tutorial.zh-CN.md)
