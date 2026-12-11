# Cross-Category Physical Calibration, Anti-Glitch Guardrails, 1:1 Zero-Drift & Elastic Duration Manual (`v1.4`)

When replacing products/models across reference videos, existing prompts, or the 5 built-in templates (`@Image1` product, `@Image2` model, optional `@Image3` clean background plate), strictly enforce the rules below.

---

## 1. Four Field-Tested AI Video Anti-Glitch Guardrails (Highest Priority)

| Real-World AI Glitch | Broken Prompt Phrasing | `v1.4` Hardened Physical Phrasing | Mandatory `禁止出现：` / Negative Bans |
| :--- | :--- | :--- | :--- |
| **① Phantom Dual-Person Arms** (one arm enters from left border, one from right) | `Left hand holds top on left, right hand holds pants on right` | **`One single person standing off-camera outside the RIGHT frame edge extends both forearms parallel from right to left (zero arms ever enter from the left edge)`** | `arm entering from left edge, hands from both sides, two people holding clothes` |
| **② Soft Top Shrinks to Child Size** (chest print swallowed by folds) | `Single hand pinches soft knit/jersey back collar in mid-air` | **Mount soft tees/knits/jerseys on a minimalist wide-shoulder hanger keeping full adult shoulder width**, or hold both outer shoulder seams horizontally taut | `garment collapsing into narrow strip, child-sized proportions, warped chest print` |
| **③ 180° "Owl Head-Twist"** (chest print / front drawstring pasted onto back) | Only 1 front product image uploaded, yet prompt asks for `360-degree spin showing back` | **Ban 360° spins & 180° full-back views whenever no back product photo is provided!** Replace with **`Front ⇄ 30°–45° half-turn angled step`** or **`75°–85° side profile while glancing back over shoulder at lens`** | `180-degree full back view, 360-degree spin, front print on back, inverted torso` |
| **④ Empty Swinging Claw Hands** (reversed thumbs, fused fingers) | `Arms hang loosely swinging at sides` / `open and close all ten fingers in wide shot` | **Enforce Dual-Hand Physical Anchoring**: fold arms across chest, shield neckline & tap lens edge, rest hands on hips, carry/swing structured or woven bag, hold phone, grip wide strap, or slip hand into slant pocket | `empty swinging hands, reversed thumbs, claw hands, extra or fused fingers` |

---

## 2. Three 1:1 Zero-Drift Fidelity Rules (`v1.4` NEW)

1. **1:1 Expression & Editorial Aura Alignment**:
   - Even if `@Image2` is a smiling headshot, if the reference video's viral appeal comes from **cool, relaxed editorial supermodel poise** (leaning forward with faint closed-lip poise → chin lifted `15°` cool downward gaze → crossed-legs candid downward glance at pavement → poised runway walk), explicitly lock `@Image2`'s facial identity while directing cool editorial micro-expressions—never flatten every shot into a repetitive wide toothy grin.
2. **1:1 Garment Hem Integrity & Lower-Body Motion Physics**:
   - When a reference video relies on **an untucked top + a fluid asymmetric chiffon skirt rippling in the wind**, never over-complicate with invented half-tucks, belts, bag scarves, or stiff trousers that hide `@Image1`'s true hem and kill dynamic motion. For hijabi models (`@Image2`), calibrate mini skirts seamlessly into **fluid ankle-length chiffon/pleated maxi skirts + ankle boots (zero bare leg skin)** while preserving 100% of the wind-blown skirt motion.
   - Filter `@Image1` collage noise: if `@Image1` is a **front+back side-by-side dual-view collage** or shows a headless crop-top model with an old crossbody bag, explicitly specify **`single woman in frame throughout, modest top fully covering waist with zero bare midriff`** and ban `twins, two people, bare midriff, old brown bag` in negatives.
3. **1:1 Signature Action Jump-Cut Preservation**:
   - Preserve rhythmic **Action Jump-Cuts** (e.g., Shot A `left hand swings woven hobo bag 45° outward mid-air` → Shot B **`hard jump-cut: bag is already perched on left shoulder as both hands smooth the strap downward`**) as two distinct hard-cut timestamps rather than smoothing them into one slow continuous lift.

---

## 3. Bidirectional Fashion-Buyer Styling Matrix ("Upload Top → Pair Chic Bottoms; Upload Bottoms → Pair Chic Waist-Exposing Top")

- **Bidirectional Fashion Styling Law (Zero Plain Filler Pieces)**:
  1. **User Uploads Hero TOP (`@Image1`)** → Automatically pair **trend-forward BOTTOMS + designer-silhouette BAG + chic FOOTWEAR** with intentional texture & silhouette contrast (e.g., brushed plaid flannel × fluid ankle-length chiffon skirt or tailored pleated wide-leg trousers + dark-brown woven leather hobo bag + square-toe chunky loafers/pointed ankle boots; Y2K jersey × vintage light-wash baggy puddle jeans + silver crescent shoulder bag + retro chunky sneakers).
  2. **User Uploads Hero BOTTOMS (`@Image1`: wide-leg pants, tailored trousers, jeans, midi/maxi skirts)** → Automatically pair a **chic WAIST-EXPOSING TOP + BAG + FOOTWEAR** that **100% showcases the hero bottoms' high waistband, pleats, center seams, and slant pockets** (e.g., fitted fine-rib crew-neck knit top or structured shirt neatly tucked into the high waist with zero bare midriff skin for hijabi models—**strictly forbidding loose long tops that cover the hero waistband**—while upgrading camera framing to low-angle full-body head-to-shoe shots for 3:7 supermodel leg proportions!).
- **Fasteners & Cuffs**: Zipper ↔ unbuttoning resin buttons one by one ↔ gentle horizontal stretch of pullover rib crew-neck; elastic cuff ↔ smoothing flat buttoned cuff (3/4 sleeves auto-layer a cream fine-rib long-sleeve base top for hijabi models).
- **3-Point Color Echo (`≤ 3` Main Colors)**: Match **`① Hijab/Earring color + ② Phone-case color (mirror mode) + ③ Bag/Shoe accent`** to the hero garment's dominant or embroidery color.
- **Multi-Platform Reference Tag Formatting**:
  - **Dreamina Seedance 2.5**: Use `@图1` / `@图2` / `@图3` (`@Image1`–`@Image3`).
  - **ReelSmart (`HappyWan` / `Seedance 2.5`)**: Upload sequentially into `全能参考` and insert native interactive **`@图片1`**, **`@图片2`**, **`@图片3`** mention pills via the `@` popup selector inside the prompt editor.
