# Case 0: Pure Frame-Accurate Video Breakdown / 案例 0：原片 12 镜帧级拉片拆解

- **Reference Video / 参考原视频**: [examples/demo_video/reference_video.mp4](./demo_video/reference_video.mp4) (`576×1024`, `9:16`, `30 fps`, `20.30s`, `609 frames`)
- **4fps Contact Sheets / 4fps 连续分镜网格图**:
  - `0.00s – 10.25s`: [assets/storyboard_sheet_01.jpg](../assets/storyboard_sheet_01.jpg)
  - `10.50s – 20.25s`: [assets/storyboard_sheet_02.jpg](../assets/storyboard_sheet_02.jpg)

| Preview (GIF) | 4fps Contact Sheet 1 (0–10.25s) | 4fps Contact Sheet 2 (10.5–20.25s) |
| :---: | :---: | :---: |
| ![Preview](../assets/reference_video_preview.gif) | ![Sheet 1](../assets/storyboard_sheet_01.jpg) | ![Sheet 2](../assets/storyboard_sheet_02.jpg) |

---

## 🇨🇳 中文版：12 镜 7 维客观拆解表

`analyze_video.ps1` 自动检测硬切时间点（精确到 `0.03s`）：
`0.000s, 2.033s, 4.467s, 5.567s, 6.667s, 7.900s, 9.100s, 10.333s, 12.033s, 13.967s, 17.633s, 18.900s`

| 镜头 | 时间段 | 景别 | 机位与运镜方向 | 主体动作及方向 | 接触或碰撞 | 光线与色调 | 环境音效（复刻拟音） |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | `00:00.00–00:02.03` | 中近景 | 固定机位，正面平视 | 右侧画外伸入铁锈棕长袖双手，左提酒红格纹立领夹克后领、右提米杏色束脚裤右腰头并排悬空，水平左右微晃 1–2cm | 手指捏紧领口与裤腰；长裤左腰贴擦夹克右前摆 | 左侧漫射自然柔光 5100K，暖米白与酒红对比 | 双层棉布悬空微晃摩擦声；无背景音乐、无台词 |
| **2** | `00:02.03–00:04.47` | 中近景 | 固定机位，正面平视 | 白底藏青碎花衬衣双手捏夹克左右肩领，从右侧向中央水平快速甩入急停展开，向左右微拉肩领垂顺 | 双手紧捏肩领缝；急停时衣摆与双袖向左甩起回落拍击空气 | 左侧漫射柔光，折痕明暗动态过渡 | 衣物快速切过空气“哗”声转回落声；无背景音乐、无台词 |
| **3** | `00:04.47–00:05.57` | 中近景 | 固定机位，正面平视 | 暗门襟掀开露黑拉链，左手上方捏紧立领固定，右手捏拉链头自上而下直线滑拉至底端 | 左手提拽绷直衣身；拉链齿逐节分离、门襟微张 | 柔光侧照纵向衣身与中央黑拉链 | 拉链齿连续“滋——”声与指尖擦布声；无背景音乐、无台词 |
| **4** | `00:05.57–00:06.67` | 中近景 | 固定机位，正面平视 | 双手捏敞开的左右立领顶端向两侧水平拉开约 20cm 并前后轻晃，展示内里、白织唛与白纸吊牌 | 手指捏领角外拉；悬垂白纸吊牌轻碰后背内衬 | 柔光斜射内腔，白织唛与吊牌高光清晰 | 衣襟拉开摩擦声与纸吊牌轻碰布面声；无背景音乐、无台词 |
| **5** | `00:06.67–00:07.90` | 近景 | 固定机位，正面平视 | 双手捏夹克单只松紧袖口两端，沿水平方向向左右连续拉伸两次再松力回缩 | 指尖紧捏包边；松紧橡筋两次水平绷直并回弹聚拢 | 柔光横掠袖口密集竖褶，凹凸清晰 | 松紧橡筋两次拉伸回弹紧绷摩擦声；无背景音乐、无台词 |
| **6** | `00:07.90–00:09.10` | 中景 | 固定机位，正面平视 | 铁锈棕长袖双手捏米杏色长裤腰头两端正面悬提，向左右微撑晃动 | 手指捏紧松紧腰头承重；腰前抽绳垂擦裤面 | 自然柔光展现浅米杏裤筒与纵向拼缝 | 阔腿棉裤悬空轻摆低频布料声；无背景音乐、无台词 |
| **7** | `00:09.10–00:10.33` | 中近景 | 固定机位，正面平视 | 长裤侧面朝镜头，右手上方单手提双层腰头，左手从斜插袋内向右抽出并轻拨袋口 | 左手掌与内袋布及袋口包边滑动摩擦，袋口微翻回贴 | 柔光打亮外侧裤筒，袋口留柔和暗影线 | 手掌从棉布袋内滑出摩挲声；无背景音乐、无台词 |
| **8** | `00:10.33–00:12.03` | 中近景 | 固定机位，正面平视 | 双手分提夹克（左）与长裤（右）由侧面贴靠同步顺时针转 90° 展开至正面并排定格 | 夹克右侧与长裤左腰腿大面积贴合滑动 | 柔光均匀铺满红白格纹与米杏裤面 | 两件棉质衣物贴合旋转展开沙沙声；无背景音乐、无台词 |
| **9** | `00:12.03–00:13.97` | 中景 | 固定机位，胸口平视 | 真人上身（黑头巾裁切不露脸、右肩背深棕皮包），从朝左侧身顺时针转 90° 至正面站定 | 皮包底轻碰夹克右肋，衣摆擦过裤腰 | 左侧柔光照亮衣袖与皮包弧面高光 | 转身衣料擦碰声与地板轻转半步声；无背景音乐、无台词 |
| **10** | `00:13.97–00:17.63` | 大中景 | 约 28° 高机位俯拍 | 穿深棕白条纹圆头鞋在地板中央原地逆时针转 360° 展示后背工字褶，末尾侧身右膝弯曲向后上方抬右脚 20cm | 鞋底与木地板交替踏步摩擦，末尾右鞋离地；皮包外摆回贴 | 灰橡木地板投柔和漫散脚影 | 鞋底连续“嗒、嗒”转圈声与衣裤摆动声；无背景音乐、无台词 |
| **11** | `00:17.63–00:18.90` | 中大景 | 固定机位，腰腹平视 | 未背包正面并脚站立，双手插长裤斜插袋，胯膝带动裤筒左右水平轻摆一轮 | 双手掌在袋内前推；两裤筒内侧轻擦 | 柔光突显长裤正面两条纵向明线 | 插袋微动与两裤腿相擦棉布声；无背景音乐、无台词 |
| **12** | `00:18.90–00:20.30` | 中近景 | 固定机位，平视略仰角 | 拉链下拉 12cm 翻成大翻领露白内搭并背回皮包；抬双手至胸前朝镜头十指张开再半握拢连续两次 | 松紧袖口微滑贴紧小臂；翻领贴靠锁骨布面 | 柔光照亮手掌肤色与翻领层次 | 抬臂挥手衣袖细碎摩挲声；无背景音乐、无台词 |

---

## 🇬🇧 English Edition: 12-Shot 7-Dimension Breakdown

| Shot | Timestamp | Framing | Camera & Motion | Subject Action & Direction | Physical Contact / Collision | Lighting & Palette | Physical Foley Audio |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | `00:00.00–00:02.03` | MCU | Static, eye-level | Rust-sleeved arms reach in from right; left hand holds burgundy tartan jacket collar, right hand holds cream jogger waist side-by-side, swaying 1–2cm horizontally | Fingers pinch collar & elastic waist; left pants waist rubs against right jacket hem | Soft diffused left window daylight 5100K, warm cream & burgundy | Double cotton fabric sway rustle; no BGM, no dialogue |
| **2** | `00:02.03–00:04.47` | MCU | Static, eye-level | Floral-sleeved hands pinch jacket shoulders, flick jacket horizontally from right to center and stop abruptly to spread flat | Fingers grip shoulder seams; hem and lantern sleeves whip left and settle against air | Soft left daylight creating dynamic fold shading | Crisp air-whip "whoosh" settling into cotton rustle; no BGM, no dialogue |
| **3** | `00:04.47–00:05.57` | MCU | Static, eye-level | Storm placket lifted; left hand anchors top stand collar while right hand pulls black zipper slider vertically top-to-bottom | Left hand tensions garment upward; zipper teeth separate sequentially | Side daylight across gathered body & black zipper tape | Crisp continuous zipper pull "zzz" & finger-on-cotton rub; no BGM, no dialogue |
| **4** | `00:05.57–00:06.67` | MCU | Static, eye-level | Both hands pull unzipped collar tips 20cm apart horizontally and tilt gently, revealing inner tartan, woven neck label & white paper hangtag | Fingers pull collar outward; hanging paper tag taps inner back fabric | Angled daylight illuminating white neck label & paper tag | Placket spread rustle & faint paper tag tap; no BGM, no dialogue |
| **5** | `00:06.67–00:07.90` | CU | Static, eye-level | Both hands pinch opposite ends of one elastic cuff and stretch outward horizontally twice, releasing to rebound | Elastic band stretches taut flattening gathers, then snaps back | Side grazing light across dense cuff gathers | Two taut elastic-band stretch-and-rebound rubs; no BGM, no dialogue |
| **6** | `00:07.90–00:09.10` | MS | Static, eye-level | Rust-sleeved hands hold cream drawstring wide-leg joggers front-facing by waist ends, swaying gently | Fingers bear load on waist; front drawstrings brush fly surface | Soft daylight sculpting front vertical seam lines & ankle cuffs | Low-frequency soft cotton pants sway; no BGM, no dialogue |
| **7** | `00:09.10–00:10.33` | MCU | Static, eye-level | Pants turned 90° side-on; right hand holds folded waist at top while left hand slides rightward out of side slant pocket | Left palm slides against pocket bag & binding, flipping pocket lip slightly | Daylight across outer leg with soft shadow along pocket opening | Smooth palm-sliding-from-cotton-pocket friction; no BGM, no dialogue |
| **8** | `00:10.33–00:12.03` | MCU | Static, eye-level | Hands hold jacket (left) and pants (right) side-on together, then rotate wrists 90° clockwise to spread front-facing side-by-side | Jacket right side & pants left leg slide against each other during unfold | Even daylight across burgundy plaid & cream cotton | Dual-garment sliding unfold rustle; no BGM, no dialogue |
| **9** | `00:12.03–00:13.97` | MS | Static, chest-level | Match cut to wearer (black hijab cropped below chin, brown shoulder bag); turns 90° clockwise from left profile to front stance | Bag base taps right ribs; loose hem brushes pants waist | Left window light rimming sleeve & curved leather bag | Turn fabric rustle, faint leather strap creak & half-step pivot; no BGM, no dialogue |
| **10** | `00:13.97–00:17.63` | MLS | Static, ~28° high-angle | Wearing brown white-striped clogs, spins 360° counter-clockwise showing back box pleat, ending in side pose lifting right foot 20cm backward | Soles step & pivot on laminate floor; right shoe lifts off at end; bag swings & settles | Soft diffuse floor shadow; three-tier color layering | Rhythmic shoe taps on wood laminate & billowing fabric rustle; no BGM, no dialogue |
| **11** | `00:17.63–00:18.90` | MLS | Static, waist-level | No bag, feet together front-facing, both hands inside slant pockets; hips sway pant legs left then right | Palms push pocket bags forward; inner pant legs brush lightly | Side light emphasizing front vertical seams & ankle gathers | Pocket hand shift & soft trouser-leg brush; no BGM, no dialogue |
| **12** | `00:18.90–00:20.30` | MCU | Static, slight low-angle | Top 12cm unzipped into wide lapels over white inner tee, bag back on right shoulder; raises both hands to chest, opening & half-closing fingers twice | Elastic cuffs slide slightly gripping forearms; lapels rest on collarbone | Warm daylight across palms, open lapels & plaid | Forearm sleeve rustle during two-hand wave; no BGM, no dialogue |
