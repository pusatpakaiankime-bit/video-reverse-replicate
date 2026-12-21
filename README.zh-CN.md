# 🎬 `video-reverse-replicate` (`v1.9.0`) — 爆款视频帧级反推与任意产品/模特零翻车复刻 Skill

<p align="center">
  <b>简体中文</b> ｜ <a href="./README.en.md">English</a> ｜ <a href="./README.md">中英双语主页 (Bilingual)</a> ｜ <a href="./docs/tutorial.zh-CN.md">📖 保姆级图文教程</a>
</p>

![全流程视觉展示](./assets/visual_showcase_comparison.jpg)

**`video-reverse-replicate` (`v1.9.0`)** 是一款专为 **Google Antigravity** 打造的全局 AI 视频拆解与零翻车商品/穿搭复刻技能，深度适配 **即梦 Seedance 2.5**、**ReelSmart (`HappyWan` / `Seedance 2.5`)** 以及 **Google Flow / `Google Omni 1.2 Flash`** 单次 15 秒纯正向直出，现已内置 **12 大爆款模版（含首个免模特纯商品原材形变广告 `模版12`）**、**4 张无字空镜底座**、**对标原装音乐无损合成（V1+V2）** 与 **Lark / Google Drive / 中台归档闭环**。

---

## 🧶 `v1.9` 重磅新增：`模版12` 免模特纯商品高奢大片（原材溯源一镜到底物理形变 · 4 大材质路由）

![模版12 原材溯源一镜到底 8 格分镜海报](./assets/template12_raw_material_morph_storyboard.jpg)

- **`模版12` / `原材溯源形变` / `一物变衣`（`v1.9` 新增）**：全库首个**免模特、仅传 1 张商品图（`@图片1`）直出**的 `15s`（`0` 硬切一镜到底 7 段形变）高奢品牌广告模板！源自小红书爆款《一只羊变成一件大衣》，升级内置 **`12A` 棉感华夫格/针织（棉铃绽放→双纱锭织 3D 华夫格→波浪旋涡肌理秀）**、**`12B` 羊毛大衣（公羊原味版 + 反差萌一键替换开场）**、**`12C` 丹宁/灯芯绒裤装** 与 **`12D` 桑蚕丝/缎面裙衫** 4 大材质智能路由，配套**深色商品浅燕麦灰台面反差自适应**（防黑衣糊边）与多视图商品卡去圆框去字保护！（详见 [案例 10](./examples/case10_template12_raw_material_morph_ad.md)）

---

## 🔥 `v1.8` 王牌：11 大内置模版 + 第 4 张无字空镜底座 + 演示视频与双语保姆级教程

![模版10与模版11 5格真机成片展示](./assets/templates_10_11_fluted_studio_and_1item3ways.jpg)

![模版10与模版11 动态预览](./assets/templates_10_11_preview.gif)

- **内置轻量演示视频（V1 无第三方音乐，直接下载播放）**：[`模版10A 托特包长发版`](./examples/demo_video/template10A_fluted_studio_tote_demo.mp4) · [`模版10B 头巾肩带版`](./examples/demo_video/template10B_fluted_studio_hijab_demo.mp4) · [`模版11 一裤三穿`](./examples/demo_video/template11_1item3ways_corduroy_demo.mp4) · [`模版9 转身秒换装`](./examples/demo_video/template9_spin_transform_demo.mp4) · [`模版1 原始参考视频`](./examples/demo_video/reference_video.mp4)

- **`模版10` / `格栅柜对镜`（`v1.8` 新增）**：源自 TikTok `@_outfitalesha_` 2026 新布景爆款，附第 4 张零文字空镜底座 [`resources/fluted_cabinet_studio_bg_1080x1920.png`](./resources/fluted_cabinet_studio_bg_1080x1920.png)（彻底剔除 `505`/`ESSENTIALS` 乱码），内置 **`10A` 挽托特包 3 动作防同质化变体**、**`10B` 理肩带→`1.22×` 近景秀华夫格→抚头巾/撩发** 与 **`10C` 极简换重心**，全程 0 背转、头巾/长发通吃！（详见 [案例 9](./examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md)）
- **`模版11` / `一品三搭`（`v1.8` 新增）**：暖米灰竖纹墙 + 居中银色滚轮挂衣架工作室，第 0 秒直接穿着主推下装通过 **`0–1s` 三连闪现剧透钩子** + **3 次无头下装/腰头大特写**打透卖点（已实测灯芯绒直筒宽松长裤 `1324–1326`）。
- **无损原声配乐与多端防坑归档**：成片经 `ffmpeg -xerror` + 首帧睁眼/3fps 验收后，保留 V1 原片留档并用 `-c:v copy` 无损合成对标原装音乐（`V2 BGM`，末尾 `0.26s` 淡出），支持 ReelSmart 线路预检、3MB 分片无超时拉片与 Lark `PRODUCT` `C` 列 `BACKGROUND` 非破坏性多版本追加！

---

## ✨ `v1.7` 王牌：`模版9` 极简米白纱帘工作室 · 挂衣怼镜 + 一款三穿/一衣三色转身秒换装

![模版9 挂衣怼镜与转身秒换装 8 格分镜海报](./assets/template9_spin_transform_3looks_storyboard.jpg)

- **`模版9` / `转身秒换装`（`v1.7` 新增）**：源自 TikTok `@renasoniaaa` 爆款工作室换装 Lookbook，全程锁定米白竖褶纱帘 + 黑金属挂衣架 + 银色三层玻璃滑轮边几，通过 **「0.5s 挂衣架怼镜开场 → 原地顺时针转身动作接力秒换装 → 全景 / 七分景 / 胸腰特写高频三档硬切 + 同轴三连卡点跳切」**（`15s` / 12 镜），智能双模适配 **「1 件主推单品一裙/一衣三穿」** 与 **「同款 2～3 色秒换装」**！（详见 [案例 8](./examples/case8_template9_spin_transform_3looks.md)）

---

## 📸 `v1.6` 王牌：`模版7` 双机位俯拍对镜 & `模版8` 三脚架冷飒客厅 + `#0` 零改款最高铁律

![模版7与模版8百格逐帧分镜对照](./assets/templates_7_8_dual_angle_and_tripod_storyboards.jpg)

- **`模版7` / `双机位俯拍对镜`（`v1.6` 新增）**：中古胡桃木美学工作室「`45°` 高机位俯拍大头贴视角 ⇄ 平视全身落地镜自拍」双固定机位交替卡点（`15s` / 10 镜，含举复古银黑卡片相机合拍、俏皮后勾腿露鞋、平视全身镜 `3.7s` 主力秀裤型、Wink 飞吻收尾），支持分开传图与四视图单图双输入自适应！（详见 [案例 7](./examples/case7_templates_7_and_8_dual_angle_and_tripod.md)）
- **`模版8` / `三脚架冷飒客厅`（`v1.6` 新增）**：极简黑白钓鱼灯买手客厅「全程无人手持固定三脚架走位 + 波斯地毯 `80°` 侧身插袋回眸 + 结尾迎面走近遮满镜头收尾」（`15s` / 7 镜），彻底解放双手插袋整领，自动剔除原片后期三格分屏与英文字幕水印！（详见 [案例 7](./examples/case7_templates_7_and_8_dual_angle_and_tripod.md)）
- **`#0` 最高零改款铁律**：严禁篡改上传模特与产品图任何细节——松紧抽褶弯刀裤禁用“平滑高腰 / 直筒 / 立体压缝”防变异西装门襟扣，包包背法 100% 沿用原图绝不乱改手提，半身模特图已露领口优先同款顺延全塞腰。

---

## 🏠 `v1.5` 王牌：`模版6`（居家 `15s` 一镜到底）+ 双输入自适应 + Flow / `Omni 1.2 Flash` 支持

![模版6一镜到底百格逐帧图](./assets/template6_onetake_01s_storyboard.jpg)

- **`模版6` / `居家一镜到底`（`v1.5` 新增）**：源自东南亚 TikTok Shop `19万+` 播带货爆款，全程 `0 切镜` 连续 8 节拍（近景连退三步 → 展版型 → 左右摆胯 → 俏皮捧脸后勾腿 → 全身转身 → 二次展版型 → 叉腰摆胯 → 迎面走近挡镜收尾）。**同时支持「分开传产品图+模特图」与「已穿好四视图定妆卡单图」双输入自动适配**！（详见 [案例 6](./examples/case6_template6_onetake_and_omniflash.md)）
- **双向时尚买手配装铁律**：单传上装自动配时髦高腰下装+鞋包；单传下装自动配时髦且绝不遮腰的全塞腰上装+鞋包，三点一线锁色。
- **Google Flow / `Omni 1.2 Flash` 单次 15 秒纯正向语法**：自动去 `@图1` 专有符、去长串负面词防“粉红大象效应”，一键输出中英双语单框 15s 直出提示词。

---

## 🌇 `v1.4` 全新升级：5 大内置爆款模版 + 3 张专属 `1080×1920` 空镜底座 + `6s–30s+` 弹性时长引擎

![模版4与模版5实测百格分镜及专属空镜](./assets/templates_4_5_outdoor_street_showcase.jpg)

1. **5 大免视频直调爆款模版（附 3 张零文字、零路人 `1080×1920` 空镜背景 `@图3`）**：
   - **`模版1`（居家拆细节）**：右缘单人同源伸手 + 宽肩衣架撑肩 + 35° 半侧身试穿（`16s`）；
   - **`模版2`（女装店出街）**：理货滑平板 + 折叠入纸袋 + 推门出街走秀（`16s/28s`）；
   - **`模版3`（极简买手客厅全身镜对镜自拍 `ABA` 6 人设矩阵）**：附 [`resources/studio_mirror_bg_1080x1920.png`](./resources/studio_mirror_bg_1080x1920.png)（[案例 4](./examples/case4_template3_mirror_selfie_matrix.md)）；
   - **`模版4`（欧式古典街景 · 三脚架同轴跳切拎包走秀，`v1.4` 新增）**：高冷松弛超模气场 + 扬包半空硬切上肩，附 [`resources/european_street_bg_1080x1920.png`](./resources/european_street_bg_1080x1920.png)（[案例 5](./examples/case5_outdoor_street_templates_4_and_5.md)）；
   - **`模版5`（落日梧桐老街金色逆光 · 俯身按屏退步卡点，`v1.4` 新增）**：前 2.5s 真人俯身护胸按屏连退三步钩子 + `4000K` 梧桐树缝金色发丝逆光，附 [`resources/sunset_sycamore_street_bg_1080x1920.png`](./resources/sunset_sycamore_street_bg_1080x1920.png)（[案例 5](./examples/case5_outdoor_street_templates_4_and_5.md)）。
2. **`6s–30s+` 抽屉式弹性时长伸缩引擎（绝不硬拉慢放注水！）**：
   - **短时长（`6s–10s`）**：1:1 快切精炼卡点；
   - **中时长（`11s–15s`）**：中段抽屉式插入「近景捏翻领角/纽扣细节 + 迎面走近两步秀垂感 + 对称 `45°` 侧颜回眸」；
   - **超 15 秒长时长（`16s–30s+`）**：在 `ReelSmart HappyWan` 等长时长模型上输出「三段式 5 锚点锁手单条直出版」；在 `15s` 上限模型上利用同空镜 `@图3` 锁死光位输出「`Part 1 + Part 2` 双段硬切无缝接力版」。
3. **原片 1:1 零跑偏三原则 + 四大防穿帮安全护栏**：严禁篡改原片高冷/低眸抓拍气场、严禁胡乱塞衣角遮挡主推上衣下摆或破坏飘逸半裙动势、严禁吞掉扬包跳帧切点；无背面图禁 180°/360° 转背、双手全程物理锚定防鸡爪手。
4. **支持 ReelSmart (`HappyWan` / `Seedance 2.5`) 浏览器自动上传与 `@图片1~3` 原生交互标签直连出片**。

---

## 🚀 一键安装与升级

```powershell
# Windows PowerShell 全新安装
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
# 已有旧版升级至 v1.9.0
git -C "$HOME\.gemini\config\skills\video-reverse-replicate" pull
```

```bash
# macOS / Linux
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
```

👉 详细操作指南请阅读：[**📖 保姆级图文实操教程（中文版）**](./docs/tutorial.zh-CN.md)
