# Built-in Viral Preset Templates Library (`v1.2`)

When the user uploads **only product/model images without a reference video or source text prompt**, and invokes **`Use Template 1` (`用模版1`)**, **`Use Template 2` (`用模版2`)**, or asks **`List templates` (`有哪些模版`)**, load the corresponding skeleton below and combine it with [physical_calibration.en.md](./physical_calibration.en.md) for **physical fastener/cuff calibration + fashion buyer 3-color styling + unified single-box negative constraints**.

---

## Available Preset Templates Overview

| Preset ID & Trigger | Preset Name | Core Shot Choreography (Default `16s` Single-Pass) | Best Hero Categories |
| :--- | :--- | :--- | :--- |
| **`Template 1`** (`模版1` / `居家拆细节`) | **Home Daylight Detail Fast-Cut + 360° On-Body Spin** | `0–8s` off-camera hands 6-shot inspection (dual-hold hook → flick-in unfold → fastener/collar/waist check → interior/pleat view → cuff/hem macro → side-to-front match-cut prep) + `8–16s` on-body 4-shot try-on (90° turn-in → high-angle 360° spin & pose → pocket sway → smiling two-hand wave) | Jackets, shirts, jerseys/tees, hoodies, wide-leg trousers, skirts (highlights construction & 360° drape) |
| **`Template 2`** (`模版2` / `女装店出街`) | **Boutique Packing + Outdoor Street Walk** | `16s` golden 7-shot cut (optional `28s` 10-shot): rack touch & tablet scroll → folding into crisp paper bag at counter → boutique full-body pivot → pushing glass door outside → sunny street front-walk showcasing fluid motion → glass-door reflection hair tuck → counter tablet smile close | Tailored wide-leg trousers, coats/trenches, knit cardigans, dresses, commuter sets (highlights retail luxury & walking drape) |

---

## Template 1 Skeleton: Home Daylight Detail Fast-Cut + 360° Spin (`16s` / 10 Hard Cuts)

- **Fixed Space & Lighting Base**: Vertical `9:16` natural-daylight indoor live-action video, `16 seconds`, 10 crisp hard cuts. Fixed warm off-white wall, light grey-oak wood floor, white storage cabinet & pegboard on the left with print card and pastel decor, white rolling chair behind; diffused `5100K` left window daylight, no harsh shadows, no subtitles or stickers.
- **Per-Second Adaptive Choreography Slots**:
  - `0.0s–1.4s` (Static eye-level MCU): Two forearms matching the model's inner sleeve reach in from right, holding top collar (left) and bottom waist (right) side-by-side, swaying 1–2 cm horizontally.
  - `1.4s–3.0s` (Hard cut, static MCU): Both hands pinch hero item's shoulders (or waist ends for bottoms), flick horizontally from right to center and stop abruptly to spread flat against air.
  - `3.0s–4.2s` (Hard cut, static MCU — **Fastener Calibration Slot**):
    - *Buttoned*: Anchor collar stand with left hand, unbutton front buttons top-to-bottom with right hand;
    - *Zippered*: Anchor top collar, pull zipper slider vertically top-to-bottom;
    - *Pullover*: Stretch ribbed collar horizontally to test rebound, then smooth palm downward across chest print;
    - *Hero Bottoms*: Unfasten/fasten top waist button and smooth palm down front pleats.
  - `4.2s–5.3s` (Hard cut, static MCU): Reveal inner label/lining (spread open 20 cm for placket tops; tilt neckline 15° for pullovers; slide hand out of side slant pocket for trousers).
  - `5.3s–6.5s` (Hard cut, static CU macro — **Cuff/Hem Calibration Slot**): Stretch elastic cuff twice / flatten straight buttoned cuff & thumb-stroke fabric / rub double-stitched open knit hem.
  - `6.5s–8.0s` (Hard cut, static MCU): Hold top (left) and bottoms (right) side-on together, then rotate wrists 90° clockwise to spread front-facing side-by-side.
  - `8.0s–9.8s` (Match-cut hard cut, static MS/MLS, full smiling model visible): Model wearing trend-styled outfit + shoulder bag pivots 90° clockwise from left profile to front smiling stance.
  - `9.8s–13.2s` (Hard cut, ~25° high-angle FS, head-to-shoes): Model steps in place spinning 360° counter-clockwise showing back tailoring & full proportions, ending in side pose smiling at camera while lifting right foot ~20 cm backward.
  - `13.2s–14.5s` (Hard cut, static waist-level MLS, no bag): Hands in slant pockets (or pinching skirt outer edges), swaying pant legs/skirt horizontally left then right.
  - `14.5s–16.0s` (Hard cut, static MCU, full head to hips): Smiling at camera, raises both hands beside chest/collarbones, opening ten fingers and half-closing into palms twice.

---

## Template 2 Skeleton: Boutique Packing + Outdoor Street Walk (`16s` / 7 Hard Cuts)

- **Fixed Space & Lighting Base**: Vertical `9:16` minimalist light-grey/off-white women's boutique (metal rack, grey counter with beige lamp, glass cup, papers) and sunny grey-tiled sidewalk with greenery & flowers; soft indoor fill + warm outdoor daylight, no handbag, carrying black tablet and crisp white paper shopping bag.
- **Per-Second Adaptive Choreography Slots (`16s` Golden Cut)**:
  - `0.0s–2.0s` (Static rack MS): Model touches matching `@Image1` hero item on hanger/clip rack with left hand, then scrolls black tablet in right hand.
  - `2.0s–4.0s` (Hard cut, counter MCU): Right hand steadies white paper shopping bag rim while left hand places folded `@Image1` hero item smoothly inside.
  - `4.0s–6.2s` (Hard cut, boutique center — **Top↔Bottom Framing Slot**): Slight low-angle Full Shot (`head-to-shoes`, top tucked in to expose waist button & pleats) for Hero Bottoms, or Medium-Long Shot for Hero Tops; pivots 35° clockwise smiling at camera.
  - `6.2s–8.2s` (Hard cut, doorway MLS): Left hand carries white shopping bag, right hand pushes glass door handle outward stepping onto street.
  - `8.2s–11.2s` (Hard cut, outdoor street front Full Shot, `head-to-soles`): Walks steadily toward camera along tiled sidewalk (showcasing fluid knee-driven trouser ripples for bottoms, or shoulder/hem drape for tops), pausing in a 3/4 stance.
  - `11.2s–13.6s` (Hard cut, exterior glass-door profile MLS): Uses glass reflection to lightly tuck `@Image2`'s actual hair/earring/hijab edge and smooth garment side line.
  - `13.6s–16.0s` (Hard cut, indoor counter MLS): Sets paper bag on counter, checks black tablet with both hands, and looks up smiling warmly at camera.

---

## Saving New Presets (`Save as Template 3` / `存成模版3`)

Whenever the user asks to save a newly reverse-engineered video or adapted script as **`Template N` (`模版N`)**, strip SKU-specific colors into reusable `[Hero Top / Hero Bottom]` slots, add a summary row to the overview table above, and append `## Template N Skeleton` to `preset_templates.md` (and `preset_templates.en.md` when syncing to GitHub).
