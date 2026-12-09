# Case 3: Existing Prompt Adaptation (Top Template → High-Waisted Wide-Leg Trousers) / 案例 3：现成提示词改款（上衣模板跨类重构为高腰双褶西装阔腿裤）

| `@图1` / `@Image1` (Hero Bottoms) | `@图2` / `@Image2` (Korean Bob Model) |
| :---: | :---: |
| <img src="../assets/case3_mocha_trousers.jpg" width="300" /> | <img src="../assets/model_korean_bob.jpg" width="300" /> |

## v1.1 Cross-Category Diagnosis & Recalibration / v1.1 跨类冲突诊断与重构亮点
1. **Top-to-Bottom Framing Recalibration / 上衣半身模板重构为下装全景构图**：The user's source text prompt was originally written for a **pink cable-knit cardigan**, using 10 waist-up `[Medium Shots]` focused on pulling collars and brushing hair ends—which would cut off the trousers entirely! `v1.1` automatically upgrades the try-on and street-walk shots to **full-length slightly low-angle wide shots (`head-to-shoes`)**, swaps coat-hanger picking to **trouser-clip unfastening & folding into the `CHITRATTO` paper bag**, and focuses motion on **the high-waisted black button, front double pleats, and fluid wide-leg suiting waves while walking**.
2. **Bottom-Hero Clean Fit 3-Color Styling / 下装主推买手级三色配装**：Auto-styles `@图1` mocha-taupe trousers with a **tucked-in cream fine-knit scoop-crew long-sleeve top** (100% exposing the wide waistband, black round button, belt loops, and double pleats for a 3:7 leg ratio) + **glossy black square-toe lug-sole loafers** (echoing the black waist button and black tablet, while cream knit echoes `@图2`'s cream resin hoop earrings).
3. **Model Trait Purge & Accessory Lock / 旧模特特征彻底洗净**：Purges the old prompt's "long straight brown hair" and "under-eye mole" (explicitly blocking them in the trailing negative clause) and locks `@图2`'s **cool ash-brown collarbone-length outward-flipped bob + chunky cream-ivory hoop drop earrings**.

---

## 🇨🇳 中文一键复制提示词（方案 A：16 秒黄金稳出版｜Seedance 2.5 选 `16s`）

```text
竖屏 9:16 简约女装店与店外街拍自然光实拍视频，总时长 16 秒，共 7 个干脆硬切镜头。核心主推下装严格参考 @图1 的卡其棕高腰双褶垂感西装阔腿长裤（宽边高腰头带对称裤耳，门襟正上方一颗黑色四孔圆形纽扣，前胯左右各有两道向下散开的立体双压褶，哑光顺滑垂坠西装面料，宽松直筒微阔腿拖地裤型）；出镜人物严格参考 @图2 的 22 岁韩系年轻女模特（冷茶棕蓬松中分八字刘海及肩微外翘锁骨中短发，双耳戴奶白色圆珠大圆环耳坠，白皙肤色配清透水光淡粉腮红与豆沙粉微笑唇，无眼下痣）；上身搭配奶白色修身一字圆领细针织长袖上衣（衣摆整齐塞入高腰裤头内，完整露出 @图1 黑色圆扣与前胯双褶），脚穿亮面黑色方头厚底乐福皮鞋，不背任何包包。室内为浅灰与米白色调简约女装店（金属衣架挂有棕灰秋冬女装，灰色收银台摆有米色台灯、玻璃水杯与文件），店外为晴天浅灰地砖街道与绿植紫花；室内柔和顶侧补光，室外柔和暖调日光，无硬阴影，无屏幕字幕与贴纸。

0.0秒–2.0秒：固定机位室内平视中景。@图2 锁骨短发女模特站在店内金属衣架旁，左手轻触裤夹衣架上悬挂的同款 @图1 卡其棕高腰双褶西装阔腿裤腰头与顺滑裤腿面料，随后低头看向右手托着的黑色平板电脑，右手食指在屏幕上向上滑动核对，耳畔奶白色大圆环耳坠随低头轻微晃动。
2.0秒–4.0秒：硬切，固定机位收银台平视中近景。女模特在灰色收银台前身体微前倾，右手扶住印有“CHITRATTO”字样的白色纸质购物袋袋口边缘，左手将叠整齐的 @图1 卡其棕西装阔腿裤平稳放入购物袋内，西装裤面轻擦纸袋内壁。
4.0秒–6.2秒：硬切，固定机位店内居中微低机位全景（头顶至黑色厚底乐福鞋完整入画）。女模特身穿塞入裤腰的奶白色修身针织上衣与 @图1 卡其棕高腰双褶西装阔腿裤站在店内中央，双臂向身体两侧微张并顺时针轻转半身约 35 度，完整展示高腰黑色圆扣、立体前胯双褶与直筒垂坠拖地裤腿比例，抬头面向镜头露齿微笑。
6.2秒–8.2秒：硬切，固定机位店门内侧中大景（头顶至小腿入画）。女模特左手提白色“CHITRATTO”购物袋，右手握住玻璃门金属把手向前推开门扇迈步走出店外，阔腿西装裤筒随迈步向前推起垂顺折痕。
8.2秒–11.2秒：硬切，固定机位店外浅灰地砖街道正面跟拍全景（头顶至鞋底完整入画）。女模特左手提白色购物袋在绿植与紫花旁的街道向镜头方向平稳迈步走来，每一步膝盖轻顶 @图1 卡其棕西装阔腿裤筒形成流动垂坠波纹，微堆叠裤脚轻擦黑色厚底乐福鞋面，随后停步将右手大拇指轻搭在高腰裤耳旁侧身展示腰臀与裤腿线条。
11.2秒–13.6秒：硬切，固定机位店铺外玻璃门前侧面中大景（头顶至脚踝入画）。女模特侧身面向玻璃门，左手提白色购物袋垂于体侧，右手手指轻拨锁骨处微外翘短发发尾与奶白圆环耳坠，并向下轻抚抚平卡其棕阔腿裤侧缝垂顺线条，玻璃门映出清晰侧影。
13.6秒–16.0秒：硬切，固定机位回到店内灰色收银台后中大景（头顶至大腿中下部入画，高腰黑扣与双褶清晰可见）。女模特将白色购物袋放在收银台面，双手拿起黑色平板电脑低头确认一眼后缓缓抬头看向镜头自然微笑定格。

环境音效：安静女装店与晴朗街边轻柔环境底噪，0.0–2.0秒手指摩挲顺滑西装裤料声与指尖触控平板微响，2.0–4.0秒西装裤装入硬挺纸质购物袋的折痕摩擦声，4.0–6.2秒转身时垂坠西装裤筒相擦声，6.2–8.2秒握金属门把推开玻璃门的轻响，8.2–11.2秒黑色乐福皮鞋底踏在浅灰街道地砖上的清晰平稳“嗒、嗒”脚步声与阔腿裤摆流动声，11.2–13.6秒轻拨发丝与抚平裤侧声，13.6–16.0秒纸袋轻放台面声；无背景音乐、无台词。

禁止出现：粉色麻花针织开衫、白色长裤、顺直长发、过肩长卷发、眼下黑痣、手提包或单肩包、半身截断看不见裤腿、牛仔裤材质、松紧抽绳裤腰、束脚裤口、裤褶扭曲穿模、黑色裤扣消失或错位、人物换脸、面部崩坏、僵硬假笑、多余手指、手指粘连畸形、脚底悬空滑步、屏幕字幕、文字水印、贴纸、淡入淡出叠化转场、慢动作拖影、镜头剧烈晃动、模糊失焦、过曝、背景音乐、BGM、说话声、旁白台词。
```

---

## 🇬🇧 English Single-Box Prompt (Option A: `16s` High-Conversion Edition | Seedance 2.5 `16s`)

```text
Vertical 9:16 minimalist women's boutique and outdoor street natural-light live-action video, 16 seconds total, 7 crisp hard-cut shots. The hero bottom strictly matches @Image1: mocha-taupe (khaki-brown) high-waisted double-pleated fluid tailored wide-leg trousers (wide waistband with symmetrical belt loops, single black 4-hole round button above hidden fly, two crisp downward-flaring front pleats on each hip, matte smooth drape suiting fabric, full-length straight wide-leg silhouette). The model strictly matches @Image2: a 22-year-old Korean-style young woman (cool ash-brown center-parted curtain-bang collarbone-length bob with softly outward-flipped ends, chunky cream-ivory resin hoop drop earrings on both ears, fair dewy skin with soft pink blush and rose-pink smiling lips, no under-eye mole); auto-styled with a fitted cream-ivory scoop-crew fine-knit long-sleeve top neatly tucked into the waistband to fully expose @Image1's black waist button and front double pleats, glossy black square-toe lug-sole leather loafers, and no handbag. Indoors is a bright light-grey and off-white boutique (metal rack with autumn garments, grey counter with beige lamp, glass cup, and papers); outdoors is a sunny light-grey tiled sidewalk with greenery and purple flowers; soft top-and-side indoor fill and warm outdoor daylight, no harsh shadows, no subtitles or stickers.

0.0s–2.0s: Static indoor eye-level medium shot. @Image2 collarbone-bob model stands beside the metal garment rack, left hand lightly touching the waistband and fluid fabric of a matching pair of @Image1 mocha-taupe pleated wide-leg trousers hanging on a clip hanger, then looks down at a black tablet in her right hand as her index finger scrolls upward and her cream hoop earrings sway slightly.
2.0s–4.0s: Hard cut, static counter eye-level medium close-up. Leaning slightly forward at the grey counter, her right hand steadies the rim of a white paper shopping bag printed with "CHITRATTO" while her left hand places the neatly folded @Image1 mocha-taupe wide-leg trousers smoothly inside as fabric brushes the paper wall.
4.0s–6.2s: Hard cut, static boutique-center slight low-angle full shot (head to black lug-sole loafers fully visible). Wearing the tucked cream fine-knit top and @Image1 mocha-taupe high-waisted double-pleated wide-leg trousers, she spreads both arms slightly outward and pivots 35 degrees clockwise to showcase the black waist button, crisp front pleats, and floor-grazing drape, looking up at camera with a natural smile.
6.2s–8.2s: Hard cut, static interior doorway medium-long shot (head to calves). Carrying the white "CHITRATTO" shopping bag in her left hand, her right hand grips the metal door handle and pushes the glass door outward, stepping onto the sidewalk as the wide-leg suiting trousers ripple forward cleanly.
8.2s–11.2s: Hard cut, static outdoor sidewalk front full shot (head to soles visible). Carrying the white shopping bag in her left hand, she walks steadily forward along the grey tiled sidewalk past greenery and purple flowers; each knee stride pushes fluid vertical waves down @Image1's mocha-taupe trouser legs as hems brush her black loafers, then she pauses placing her right thumb lightly beside the belt loop in a 3/4 stance.
11.2s–13.6s: Hard cut, static exterior glass-door profile medium-long shot (head to ankles). Standing angled toward the boutique glass door reflection with the shopping bag in her left hand, her right fingers lightly tuck her outward-flipped collarbone bob and cream hoop earring, then smooth downward along the outer side seam of the mocha-taupe wide-leg trousers.
13.6s–16.0s: Hard cut, static indoor grey counter medium-long shot (head to mid-thighs, high-waisted black button and pleats clearly visible). She sets the white paper bag onto the counter, lifts the black tablet with both hands to glance at the screen, then raises her eyes to camera with a warm smile.

Ambient Foley audio: Quiet boutique and sunny street ambience, 0.0–2.0s fingers brushing smooth suiting fabric and light tablet swipe, 2.0–4.0s folded trousers sliding into crisp paper shopping bag, 4.0–6.2s fluid wide-leg trouser legs brushing during pivot, 6.2–8.2s metal handle latch and glass door push, 8.2–11.2s steady leather loafer footsteps tapping grey sidewalk tiles with flowing fabric rustle, 11.2–13.6s light hair touch and trouser seam smoothing, 13.6–16.0s paper bag resting on counter; no background music, no dialogue.

Prohibited elements: pink cable-knit cardigan, white trousers, long straight waist-length hair, wavy long hair, under-eye mole, handbag, shoulder bag, waist-up crop hiding trouser legs, untucked shirt covering waistband, denim texture, drawstring waist, elastic ankle cuffs, warped pleats, missing black waist button, face swap, deformed face, uncanny stiff smile, extra fingers, fused fingers, floating feet, sliding walk, subtitles, watermark, stickers, cross-dissolve transition, motion smear, shaky camera, out of focus, overexposed, background music, BGM, speech, voiceover.
```
