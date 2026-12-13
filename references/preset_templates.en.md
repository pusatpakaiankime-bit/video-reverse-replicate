# Built-in Viral Preset Templates Library (`v1.5` — 6 Flagship Presets, Dual-Input Auto-Routing & `6s–30s+` Elastic Duration Engine)

When the user uploads **product/model images (either separate images or a pre-dressed 4-view turnaround sheet) without a reference video or source text prompt**, and invokes **`Use Template 1` ~ `Use Template 6`** (`用模版1` ~ `用模版6`), load the corresponding per-second storyboard skeleton below and combine with [physical_calibration.en.md](./physical_calibration.en.md).

---

## Available 6 Preset Templates Overview

| Preset ID & Trigger | Preset Name & Bundled `1080×1920` Empty Plate (`@Image3`) | Native Duration & Elastic Range | Anti-Glitch Safety Guardrails | Best Hero Categories |
| :--- | :--- | :--- | :--- | :--- |
| **`Template 1`** (`模版1` / `居家拆细节`) | **Home Daylight Single-Side Hand Inspection + Half-Turn Try-On** | Default `16s` (9 cuts)<br>Elastic `10s–20s` | Single-person right-edge arms only, wide hanger prevents soft jersey shrinkage, bans 360° back spin, anchors hands to bag/pocket | Jackets, shirts, jerseys/tees, hoodies, wide-leg pants |
| **`Template 2`** (`模版2` / `女装店出街`) | **Boutique Packing + Outdoor Street Walk** | Default `16s` (7 cuts)<br>Elastic `15s–28s` | Hands anchored to tablet/bag/door-handle/belt-loop; zero 180°/360° back spin; low-angle full-body framing for trousers | Tailored wide-leg trousers, coats, knit cardigans, dresses |
| **`Template 3`** (`模版3` / `对镜自拍`) | **Minimalist Monochrome Studio Mirror-Selfie `ABA` 6-Persona Matrix**<br>*Plate*: [`resources/studio_mirror_bg_1080x1920.png`](../resources/studio_mirror_bg_1080x1920.png) | Default `10s–16s` (`ABA` 3 cuts)<br>Elastic `10s–24s` | Left hand locks phone + right hand 90% locked to persona bag (0 claw hands), zero back spin, text-free abstract art room (`@Image3`), 3-point color echo | **Indoor Universal Flagship** across commuter, coquette, Y2K, boho layered skirts, dark chic, and old-money styles |
| **`Template 4`** (`模版4` / `欧式街拍`) | **European Neoclassical Avenue · Locked-Tripod Depth Jump-Cut & Bag-Swing Runway**<br>*Plate*: [`resources/european_street_bg_1080x1920.png`](../resources/european_street_bg_1080x1920.png) | Native `10s` (11 beat jump-cuts)<br>Elastic `8s–25s+` | Locked street tripod (0 camera shake), folded-arms + woven hobo-bag swing & action jump-cut onto shoulder (100% hand lock), `80°` side over-shoulder glance, cool editorial expression | Jackets, plaid flannel shirts, trench coats, wool coats, fluid midi/maxi skirts |
| **`Template 5`** (`模版5` / `落日街拍`) | **Golden-Hour Sycamore Street Backlight · Self-Tap Step-Back Hook + Front/Side Beat Cuts**<br>*Plate*: [`resources/sunset_sycamore_street_bg_1080x1920.png`](../resources/sunset_sycamore_street_bg_1080x1920.png) | Native `9s/10s` (7 cuts)<br>Elastic `6s–30s+` | `0–2.5s` bend-forward lens-tap & 3-step backward walk breaks AI mannequin stiffness, `4000K` sunset golden hair rim-light, hand-to-chest / hands-on-hips / folded-arms locks | **Outdoor Vibe Flagship** for fitted knits, lace/bow tops, shirts, dresses, pleated skirts |
| **`Template 6`** (`模版6` / `居家一镜到底`) | **Cozy Home Dressing Corner · `15s` Zero-Cut One-Take Playful Step-Back Try-On (`v1.5` NEW)**<br>*Distilled from 191K-View SEA TikTok Shop Hit* | Native `15s` (**0 Cuts, Continuous 8 Beats**)<br>Elastic `10s–20s` | **Dual-Input Auto-Routing (Separate SKU+Model ↔ Pre-Dressed 4-View Sheet)**; mirror-free background; top hem pinch ↔ elastic waistband stretch + pocket hand-in; playful cheek-pose back-kick + walk-up single-hand lens block | **SEA TikTok Shop High-Conversion Flagship** for elastic high-waisted wide-leg trousers, short jackets, casual shirts, full outfits |

---

## Template 1 Skeleton: Single-Side Hand Inspection + `35°` Half-Turn Try-On (`16s` / 9 Hard Cuts)
- All off-camera arms in `0.0s–8.0s` belong to **one person outside the RIGHT frame edge extending both forearms parallel from right to left (zero left-edge arms)**; soft tops hang on a **wide-shoulder hanger**. In `8.0s–16.0s`, pivot max `±35°` (zero back turns) with hands anchored to pocket / bag strap / collar edge.

---

## Template 2 Skeleton: Boutique Packing + Street Walk (`16s` / 7 Hard Cuts)
- `0.0–2.0s` rack touch & tablet scroll → `2.0–4.0s` fold into unbranded paper bag → `4.0–6.2s` boutique `35°` half-turn smile → `6.2–8.2s` push glass door out → `8.2–11.2s` street front runway walk + thumb on waistband → `11.2–13.6s` glass reflection hair/hijab touch → `13.6–16.0s` counter tablet smile hold.

---

## Template 3 Skeleton: Minimalist Studio Mirror-Selfie `ABA` Matrix (`3A`–`3F` 6 Personas)
- Pair with [`resources/studio_mirror_bg_1080x1920.png`](../resources/studio_mirror_bg_1080x1920.png) as `@Image3`. Auto-selects `3A` Chic Commuter (`15s`), `3B` Sweet Coquette Dual-Hand Lock (`10s`), `3C` Y2K Streetwear Kick (`16s`), `3D` Boho Skirt-over-Jeans (`16s`), `3E` Dark Chic Cross-Step (`14s`), or `3F` Old-Money Cloud Clutch & 3-Point Embroidery Echo (`16s`).

---

## Template 4 Skeleton (`v1.4` NEW): European Street Locked-Tripod Depth Jump-Cut Runway (Native `10s` / 11 Cuts)
- **Exclusive Text-Free & Pedestrian-Free Plate**: [`resources/european_street_bg_1080x1920.png`](../resources/european_street_bg_1080x1920.png) (`@Image3` — light-grey granite sidewalk pavers, matte black geometric wrought-iron railing, empty avenue, warm cream European neoclassical sandstone building with numberless tick-mark clock pediment and golden autumn leaves, `5400K` afternoon sun).
- **1:1 Zero-Drift Vibe & Motion Rules**: Maintain **cool, relaxed editorial supermodel micro-expressions** (subtle closed-lip poise & downward candid gaze—never a constant wide grin), **untucked full top silhouette + fluid asymmetric chiffon midi/ankle-length skirt + pointed ankle boots + dark-brown woven leather hobo bag** so every jump-cut ripples the skirt hem dynamically.
- **Native `10.0s` 11-Cut Timeline**:
  - `0.0–0.7s` (Close-up leaning forward toward lens, arms folded, bag on left shoulder, subtle blink & faint poised smile) → `0.7–1.6s` (Jump-cut half-step back to medium shot, chin lifted `15°` cool downward gaze, arms folded) → `1.6–2.7s` (Jump-cut to full-body in front of black iron railing, walking 2 steps right-to-center holding bag in left hand & pivoting front) → `2.7–3.7s` (Jump-cut full-body crossed-legs toe-tap pose, head tilted right with **downward candid gaze at ground**) → `3.7–4.5s` (Jump-cut full-body straight front cool stance `0.8s`) → `4.5–5.7s` (Hard cut walking 3 bold steps straight toward fixed camera into 3/4 medium-long shot, skirt & bag swinging) → `5.7–6.4s` (Hard cut 3/4 shot swinging bag outward `45°` mid-air with left hand) → `6.4–7.4s` (**Action jump-cut**: bag already hooked on left shoulder, both hands smoothing wide strap down) → `7.4–7.9s` (Jump-cut `85°` left-profile over-shoulder cool glance) → `7.9–8.9s` (Jump-cut front 3/4 cool stance, subtle hip shift) → `8.9–10.0s` (Jump-cut `80°` left-profile walking out of left frame edge while glancing back at lens, leaving `@Image3` heritage street).

---

## Template 5 Skeleton (`v1.4` NEW): Golden-Hour Sycamore Street Backlight Vlog-Hook & Beat Cuts (Native `9s/10s`)
- **Exclusive Text-Free & Pedestrian-Free Plate**: [`resources/sunset_sycamore_street_bg_1080x1920.png`](../resources/sunset_sycamore_street_bg_1080x1920.png) (`@Image3` — open grey asphalt road with diagonal golden sunlight streaks, tall mottled-bark French sycamore autumn canopy, vintage clay-tile-roof boutique with warm amber wood windows, `4000K` golden sunset sunburst peeking through upper-right-center branches).
- **Native `9.0s` (or `10.0s`) 7-Cut Timeline**:
  - `0.0–2.5s` (Shot 1, unbroken Vlog opening hook: `0.0–0.5s` bending forward close to lens with left palm shielding neckline → `0.5–1.0s` reaching left fingertips to tap bottom-right lens edge as if pressing record → `1.0–1.7s` straightening torso & stepping 3 steps backward along center axis into 8/10 full-body view → `1.7–2.5s` standing poised in center road tilting head `15°` right with golden sunset rim-light behind hair/hijab) → `2.5–3.6s` (Shot 2, hard cut `80°–85°` left-side profile looking back over left shoulder with gentle smile) → `3.6–4.7s` (Shot 3, hard cut front 3/4 shot placing both hands lightly on hips with subtle left-hip weight shift) → `4.7–5.8s` (Shot 4, hard cut 9/10 full-body front crossed-leg pose elongating leg line) → `5.8–6.9s` (Shot 5, hard cut `85°` left-side profile hands on front waist looking back over shoulder, never `180°` full back) → `6.9–8.0s` (Shot 6, hard cut 1 step closer MCU folding arms across chest, tilting head `15°` right to showcase collar/buttons/fabric macro) → `8.0–9.0s` (Shot 7, hard cut 9/10 full-body keeping arms folded, pivoting smoothly `80°` clockwise from left-side profile back to full front crossed-leg smile hold).

---

## Template 6 Skeleton (`v1.5` NEW): Cozy Home `15s` Zero-Cut One-Take Playful Try-On (Dual-Input Adaptive)

- **Mirror-Free Home Dressing Corner**: Matte warm off-white wall, white low shoe cabinet with blank wood board behind center, minimalist white floor lamp on left (zero mirrors—prevents fake AI mirror reflections), dark walnut wardrobe side & potted plant in woven basket on right, glossy light-grey tiles, even `5200K` front light.
- **Dual-Input Auto-Routing (8-Beat Backbone Locked 100%, Only 2 Local Slots Smart-Adapt)**:
  1. **Mode A (Separate `Product @Image1` + `Model @Image2`)**: Pairs full outfit via Bidirectional Buyer Styling. Beats 2 & 6 pinch outer bottom corners if hero is an untucked top, or gently stretch elastic waistband + slip hands into slant pockets with a forward half-step to highlight vertical center seams if hero is high-waisted bottoms (keeping tucked top untouched). Beat 5 (`6.8–8.5s`) runs a `360°` turn if a back view is supplied, or downshifts to **left `45°` ⇄ right `45°` half-turns** when only a single front photo with complex prints/plackets is uploaded.
  2. **Mode B (Pre-Dressed Single Image / 4-View Turnaround Sheet `@Image1`)**: Locks 100% of the outfit worn on `@Image1`, enforces **`single solo woman in room throughout (no 4-person lineup or white split-screen)`**, and unlocks the full `360°` counterclockwise spin using the sheet's side/back views!
- **Locked `15.0s` Continuous 8-Beat Timeline**: `0.0–1.7s` MCU warm smile stepping 3 steps backward → `1.7–3.2s` 1st hero garment showcase (hem pinch or waistband stretch + pocket hand-in) → `3.2–5.0s` hands on bag base/hips swaying hips right & left → `5.0–6.8s` hands near cheeks sweet smile + playful 25 cm right-foot backward kick → `6.8–8.5s` full-body `360°` spin (or `±45°` half-turns) returning front → `8.5–10.2s` 2nd full-body hero garment showcase + half-step forward → `10.2–13.4s` hands on high waist swaying hips to highlight 3:7 leg ratio → `13.4–15.0s` walking 3 steps forward toward fixed camera & extending left palm gently to block lens.

---

## Universal `6s–30s+` Modular Drawer Elastic Duration Engine (Zero Slow-Motion Padding!)

Never stretch 7 shots into slow-motion! Keep crisp `1.0s–1.8s` beat density by inserting/removing modular safety drawers:
- **Short (`6s–8s`, 4–5 Cuts)**: Keep `Opening Hook (2.2s)` + `80° Left-Side Look-Back (1.2s)` + `Close-Up Folded-Arms Detail (1.5s)` + `Full-Body Pivot-to-Front Finale (1.5s)`.
- **Medium (`11s–15s`, 8–10 Cuts)**: Insert 2–3 high-converting detail drawers into mid-section: **[Drawer M1]** 3/4 close-up pinching collar tip / touching placket buttons (`1.5s`); **[Drawer M2]** 2-step forward walk toward fixed lens showcasing hem/skirt drape (`1.8s`); **[Drawer M3]** symmetrical `45°` right-side over-shoulder glance (`1.4s`).
- **Long (`16s–30s+`, Auto Dual-Mode Routing)**:
  - **Mode A (Single-Pass Long Models like ReelSmart `HappyWan` `16s–30s`)**: 3-Act single prompt (`Opening Hook` → `Alternating Full/Close Walk & M1–M3 Detail Drawers` → `Folded-Arms Pivot + 80° Side-Walk Exit`), cycling hands across 5 physical anchors (*chest-shield / hips / collar-pinch / folded-arms / bag-handle*) to prevent late-sequence hand decay.
  - **Mode B (`15s`-Capped Models like Standard `Seedance`, or `22s–30s` Zero-Decay Ultra-HD)**: Lock identical `@Image1 + @Image2 + @Image3` plate and split cleanly on a hard cut into **`Part 1 (10–12s)` + `Part 2 (10–12s)`** for seamless hard-cut concatenation!
