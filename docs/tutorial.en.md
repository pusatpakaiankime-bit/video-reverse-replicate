# Illustrated Step-by-Step Tutorial (English Edition) — `video-reverse-replicate` (`v1.9.0`)

> [🇨🇳 阅读中文版图文教程](./tutorial.zh-CN.md) ｜ [🏠 Back to Bilingual Home](../README.md) ｜ [📖 12 Built-in Preset Templates](../references/preset_templates.en.md)

This guide walks you end-to-end from **one-click installation ➡️ dropping in any viral video/link or invoking any of the 12 built-in presets (including zero-model `Template 12`) with your SKU/model/plate images ➡️ generating on Dreamina Seedance 2.5, ReelSmart (`HappyWan`), or Google Flow (`Omni 1.2 Flash`) ➡️ frame-level QA + lossless original-music muxing ➡️ non-destructive Lark archiving**.

![End-to-End Visual Showcase](../assets/visual_showcase_comparison.jpg)

---

## Table of Contents
1. [Prerequisites & One-Click Installation / Upgrade](#1-prerequisites--one-click-installation--upgrade)
2. [Complete Command & Prompt Cheat Sheet (`Template 1`–`Template 12`)](#2-complete-command--prompt-cheat-sheet-template-1template-12)
3. [Under the Hood: Frame-Level Cut Detection & `4fps` / `10fps` Storyboards](#3-under-the-hood-frame-level-cut-detection--4fps--10fps-storyboards)
4. [`#0` Zero-Mutation Fidelity, Physical Calibration & Bidirectional Buyer Styling](#4-0-zero-mutation-fidelity-physical-calibration--bidirectional-buyer-styling)
5. [`6s–30s+` Modular Drawer Elastic Duration Engine (Zero Slow-Motion Padding)](#5-6s30s-modular-drawer-elastic-duration-engine-zero-slow-motion-padding)
6. [Multi-Platform Generation: Dreamina Seedance 2.5 / ReelSmart (`HappyWan`) / Google Flow (`Omni 1.2 Flash`)](#6-multi-platform-generation-dreamina-seedance-25--reelsmart-happywan--google-flow-omni-12-flash)
7. [Frame-by-Frame QA, Lossless Original-BGM Muxing & Non-Destructive Lark Archiving (`v1.8` NEW)](#7-frame-by-frame-qa-lossless-original-bgm-muxing--non-destructive-lark-archiving-v18-new)
8. [Batch Video Reverse Mode (`./refs/` + `tasks.md`) & Included Demo Video Gallery](#8-batch-video-reverse-mode-refs--tasksmd--included-demo-video-gallery)

---

## 1. Prerequisites & One-Click Installation / Upgrade

### 1.1 Install `ffmpeg` (for frame-accurate cut detection, QA grids & lossless audio muxing)
Verify `ffmpeg` is available on your `PATH`:
```bash
ffmpeg -version
```
If not installed:
- **Windows (PowerShell)**: `winget install Gyan.FFmpeg`
- **macOS (Homebrew)**: `brew install ffmpeg`
- **Ubuntu / Debian**: `sudo apt update && sudo apt install -y ffmpeg`

### 1.2 Install or Upgrade `video-reverse-replicate` to `v1.9.0`

#### Option A: Direct 1-Line `git clone` / `git pull` (Recommended)
- **Windows (PowerShell)**:
  ```powershell
  # Fresh install
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
  # Upgrade existing install to v1.9.0
  git -C "$HOME\.gemini\config\skills\video-reverse-replicate" pull
  ```
- **macOS / Linux (Bash/Zsh)**:
  ```bash
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
  # Upgrade existing install
  git -C ~/.gemini/config/skills/video-reverse-replicate pull
  ```

#### Option B: Clone Anywhere & Run the Installer Script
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

Once installed, **open any new Antigravity conversation** and invoke `/video-reverse-replicate` or describe your request in natural language!

---

## 2. Complete Command & Prompt Cheat Sheet (`Template 1`–`Template 12`)

Trigger the skill explicitly via **`/video-reverse-replicate`** or via natural-language prompts alongside your attachments:

| Scenario | Attachments (Order Matters) | Command / Prompt to Send | What You Get |
| :--- | :--- | :--- | :--- |
| **① Swap Hero SKU + Model on Any Viral Video/Link** | `reference.mp4` or TikTok URL + `Product (@Image1)` + `Model (@Image2)` (optional `Plate (@Image3)`) | `Analyze this video and replace with my product and model; style it fashionably` | Frame-accurate cut breakdown + physical structure calibration + bidirectional fashion-buyer styling + unified single-box prompt |
| **② Swap Product Only** | `reference.mp4` + `Product (@Image1)` | `/video-reverse-replicate Replace the garment in this video with my uploaded SKU` | Swaps hero item & Foley audio while keeping original presenter framing |
| **③ Adapt Existing AI Video Prompt** | `Product (@Image1)` + `Model (@Image2)` (no video needed) | `[Paste existing prompt] Adapt this prompt to my uploaded product and model` | Fixes Top↔Bottom framing blind spots, strips old model traits, outputs clean single-box prompts ([Case 3](../examples/case3_boutique_mocha_trousers.md)) |
| **④ Zero-Video Built-in `Template 1`–`Template 9`** | `Product (@Image1) + Model (@Image2)` **or** `Pre-Dressed 4-View Sheet (@Image1)` (optional plate `@Image3` for `Template 3–5`) | `Use Template 3` / `Use Template 6` / `Use Template 7` / `Use Template 9` (optionally add `15s` / `for Flow Omni 1.2 Flash`) | Invokes 9 field-tested viral blueprints (home inspection, boutique walk, studio mirror, European & golden-hour street, `15s` one-take, walnut dual-POV, hands-free tripod room, sheer-curtain spin-to-transform) |
| **⑤ Zero-Video `Template 10` Fluted-Cabinet Studio (`v1.8` NEW)** | `Hero Top (@Image1)` + `Long-Hair or Hijabi Model (@Image2)` + `fluted_cabinet_studio_bg_1080x1920.png (@Image3)` | `Use Template 10, generate 3 colorways at 13s with varied actions and chic bottoms` | Locks the 4th text-free monochrome fluted-cabinet plate, assigns distinct paired trousers & `10A` anti-repetition micro-actions per colorway, zero back turns, works for both hijabi & non-hijabi models ([Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md)) |
| **⑥ Zero-Video `Template 11` `1 Item 3 Ways`** | `Hero Bottoms (@Image1)` + `Model (@Image2)` | `Use Template 11 (1 Item 3 Ways) at 13s HappyWan 720P` | `0–1s` 3-look rapid flash teaser + 3 distinct layered outfits + 3× headless bottoms/waistband close-ups + safe `75°` side pocket look-back ([Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md)) |
| **⑦ Zero-Model `Template 12` Raw-Material Morph Ad (`v1.9` NEW)** | **Single `Product Photo (@Image1)` only** (no model needed!) | `Use Template 12, fabric is waffle knit, generate HappyWan 9:16 15s 720P` (or `with Ram opening`) | Auto-routes raw origin (cotton boll / ram / cocoon) → bobbins → fabric & pattern panels → garment assembly + texture ripple/lining showcase → fold & unbranded garment bag; auto-calibrates tabletop contrast for dark SKUs ([Case 10](../examples/case10_template12_raw_material_morph_ad.md)) |
| **⑧ Full End-to-End: ReelSmart + Original Music + Lark** | TikTok URL + target Lark `PRODUCT` rows (e.g. `Rows 31, 32, 33`) | `Pull Rows 31-33 product, model & background from Lark, generate 3 varied-action 13s HappyWan 720P videos, mux original music, and archive back to Lark` | Pulls Lark images → writes 3 varied prompts → submits & downloads via `ego-browser` → audits frames → losslessly muxes original audio (keeping V1 + V2 BGM) → archives cleanly across all 4 Lark tabs |
| **⑨ Batch Folder Reverse (`./refs/`)** | Place videos in workspace `./refs/` | `/video-reverse-replicate Batch reverse all videos in ./refs/ and generate tasks.md` | Saves per-video breakdowns under `./reverse/[video_name]/`, generates `tasks.md`, and halts for cost approval |

---

## 3. Under the Hood: Frame-Level Cut Detection & `4fps` / `10fps` Storyboards

Generic AI breakdowns miss coaxial jump-cuts and hallucinate timestamps. This skill runs [`scripts/analyze_video.ps1`](../scripts/analyze_video.ps1) (or [`scripts/analyze_video.sh`](../scripts/analyze_video.sh)):

1. **`ffprobe` Stream Inspection**: Reads exact resolution (`9:16`), frame rate (`24/30 fps`), and precise duration.
2. **`ffmpeg showinfo` Dual-Threshold Cut Detection**: Captures hard cuts accurate to `0.033s`, automatically adding low-threshold `scene>0.05` + `10fps (0.10s)` contact grids on locked-tripod jump-cut videos so zero coaxial cuts are missed.
3. **`4fps` Contact Sheets**: Used for forensic verification of finger grips, fastener motion, fabric texture, and safe body angles:

| 0.00s – 10.25s (Hand Garment Inspection) | 10.50s – 20.25s (Match Cut & Try-On) |
| :---: | :---: |
| ![Sheet 1](../assets/storyboard_sheet_01.jpg) | ![Sheet 2](../assets/storyboard_sheet_02.jpg) |

> 🎬 **Live Motion Preview of `Template 10A`, `Template 10B` & `Template 11` (Real V1 Foley-Only Renders)** — full MP4 list in Section 8:
> ![Templates 10 & 11 Live Motion Preview](../assets/templates_10_11_preview.gif)

---

## 4. `#0` Zero-Mutation Fidelity, Physical Calibration & Bidirectional Buyer Styling

### 4.1 Supreme Law `#0` (Field-Tested Zero-Mutation Rules)
- **Elastic Curved Barrel Pants**: Never write `smooth high waist`, `pressed crease`, or `straight trousers` (triggers hallucinated suit buttons/zipper fly). Explicitly lock `full-circumference multi-stitch gathered elastic waistband (zero buttons, zero zipper fly, zero belt loops)`.
- **Corduroy Straight-Cut Loose-Fit Pants (`Template 11` tested)**: Lock fine vertical corduroy wales, front cream flat cotton drawstring bow, and wide straight puddle hem covering shoes (never tapered jogger cuffs or exposed ankles).
- **Color-Block Waffle Knit Tops (`Template 10` tested)**: Lock 3D square waffle-knit texture (`Waffle Knit`), curved chest-to-sleeve color-block seam, **untucked loose hem**, and explicitly ban circular fabric-zoom bubbles & e-commerce spec captions from product cards.
- **Model & Bag Fidelity**: Never add a hijab to a long-hair model; keep hijabi styling modest (zero exposed hair/ankles/midriff); preserve exact bag carry styles from 4-view sheets.

### 4.2 Bidirectional Fashion-Buyer Styling
- **Hero Top Uploaded**: Pairs elevated contrasting bottoms, structured bag & shoes (`≤ 3` main colors); when batching multiple colorways in one studio plate, assigns **distinct bottoms + distinct micro-actions per SKU** so outputs never look copy-pasted.
- **Hero Bottoms Uploaded**: Pairs a **fitted tucked or waist-cropped top** that exposes 100% of the waistband, drawstring, pleats, and side pockets in low-angle full-body framing.

---

## 5. `6s–30s+` Modular Drawer Elastic Duration Engine (Zero Slow-Motion Padding)

- **Short (`6s–10s`)**: Preserves crisp `1:1` native beat cuts with zero slow-motion stretching.
- **Medium (`11s–15s`)**: Inserts modular `1.2s–1.8s` high-converting detail shots (`1.18×–1.22×` coaxial fabric close-up, collar/waistband touch, 2-step forward drape walk).
- **Long (`16s–30s+`)**: Routes automatically to either a **3-Act 5-Anchor Single-Pass Prompt** (for long-duration models like ReelSmart `HappyWan` `16s–45s`) or a **Locked-Plate `Part 1 + Part 2` Seamless Hard-Cut Relay** (for `15s`-capped models).

---

## 6. Multi-Platform Generation: Dreamina Seedance 2.5 / ReelSmart (`HappyWan`) / Google Flow (`Omni 1.2 Flash`)

### 6.1 Dreamina / Seedance 2.5 (One-Click Single-Box Paste)
1. Select **Seedance 2.5**, aspect ratio **`9:16`**, and integer duration (`13s` / `15s` / `16s`).
2. Upload `@Image1` (product), `@Image2` (model), and optional `@Image3` (clean studio/street plate) in order.
3. Paste the entire single code block (choreography + physical Foley audio + merged trailing negative clause) in one shot.

### 6.2 ReelSmart (`HappyWan` / `Seedance 2.5`) Automated Browser Pipeline (`v1.8` Hardened)
- Opens `https://reelsmart.my/zh-CN/image-gen?mode=video` in **`全能参考`** mode via `ego-browser`.
- **Pre-Submit Lane & Margin Guard Check**: Inspects `/api/available-models?category=video&grid=1` before submitting; if a lane returns `null` (`暂不可用`) or `HTTP 409 MARGIN_GUARD` (`not_charged`), pauses and reports immediately without silently switching to a pricier tier.
- **Native Interactive `@图片1/2/3` Pills**: Types `@` and clicks the dropdown pill for every single reference, asserting `rawAtCount === 0` and exact pill count parity before confirming.
- **Timeout-Proof Chunked Downloads**: Fetches `15MB+` 720P/1080P outputs asynchronously in browser memory and streams in `3MB` chunks to disk before closing the task space cleanly with `task.finish({ keep: [] })`.

### 6.3 Google Flow / `Google Omni 1.2 Flash` Native `15s` Pure-Positive Mode
- Add **"for Flow / Omni 1.2 Flash"**: strips Dreamina-only `@图1` tokens and long trailing negative dumps (preventing Google's "pink-elephant effect"), outputting clean bilingual pure-positive single-pass `15s` prompts (paste the English edition directly into Flow).

---

## 7. Frame-by-Frame QA, Lossless Original-BGM Muxing & Non-Destructive Lark Archiving (`v1.8` NEW)

### 7.1 Mandatory Output QA
1. **Strict Decode Verification**: `ffmpeg -v error -xerror -i V1.mp4 -f null -` must exit cleanly with zero warnings/errors.
2. **Visual Audit**: Extracts `opening_{id}.jpg` (verifying eyes open), a `3fps` contact sheet, and a `6-shot` high-res keyframe grid for frame-by-frame inspection via `read_file`.

### 7.2 Preserving `V1` Original + Lossless Original-Music Muxing (`V2 BGM`)
Never overwrite the untouched `V1` original; build `V2-BGM.mp4` with zero video re-encoding (`-c:v copy`):
```bash
ffmpeg -y -i V1.mp4 -i source_full_music.mp3 \
  -map 0:v:0 -map 1:a:0 \
  -c:v copy \
  -af "afade=t=out:st=12.78:d=0.26" \
  -c:a aac -b:a 192k -ar 44100 -ac 2 \
  -shortest -movflags +faststart \
  V2-BGM.mp4
```
Run a second `-xerror` + `volumedetect` pass on `V2-BGM.mp4`, and always label outputs honestly as **`AI draft pending review — not for direct sales use`** and **`Commercial music license unverified`**.

### 7.3 Mandatory Three-Platform Sync Loop (KM Fashion Video Hub + Google Drive + Lark)
- **All 3 Platforms by Default (`v1.9.1`)**: After QA and lossless original-audio muxing, every finished batch is uploaded and cross-linked by default to **KM Fashion Video Hub (`JM-` IDs)**, **Google Drive (`中台同步/在用` V1+V2 + `AI VIDEO` + `D:\video\`)**, and **both Lark workbooks (`「TIKTOK 视频」` + `「视频中台 · D盘视频」`)**.
- Respects Lark `PRODUCT`'s `C=BACKGROUND` column offset, never overwrites existing historical versions (writes secondary V1s to empty `E`/`H` and non-destructively appends new V2/Drive/Hub links into `F`/`I` and `J`/`K`), dynamically scans next empty rows across all tabs, embeds opening & reference images, extends filters, enriches `「视频中台 · D盘视频」`, and runs 100% dual-workbook readback assertions.

---

## 8. Batch Video Reverse Mode (`./refs/` + `tasks.md`) & Included Demo Video Gallery

### 8.1 Batch Mode (`./refs/`)
1. Place multiple reference videos inside `./refs/` in your workspace and send:
   ```text
   /video-reverse-replicate Batch reverse all videos in ./refs/ and generate tasks.md
   ```
2. Generates per-video breakdowns under `./reverse/[video_name]/` plus `tasks.md`, halting for your review and cost approval before any paid generation call.

### 8.2 Bundled Lightweight Demo Videos (Clean Copyright-Safe V1 Foley Previews)

| Preset | Lightweight Demo MP4 (Ready to Download & Play) | Worked Case & Prompt |
| :--- | :--- | :--- |
| **`Template 1`** Home Detail Inspection | [`examples/demo_video/reference_video.mp4`](../examples/demo_video/reference_video.mp4) (`3.0 MB`) | [Cases 0–2](../examples/case1_plaid_shirt_16s.md) |
| **`Template 9`** Sheer-Curtain Spin-to-Transform (1 Skirt 3 Ways) | [`examples/demo_video/template9_spin_transform_demo.mp4`](../examples/demo_video/template9_spin_transform_demo.mp4) (`1.3 MB`) | [Case 8](../examples/case8_template9_spin_transform_3looks.md) |
| **`Template 10A`** Fluted-Cabinet Studio Tote-Bag Long-Hair Fit Check | [`examples/demo_video/template10A_fluted_studio_tote_demo.mp4`](../examples/demo_video/template10A_fluted_studio_tote_demo.mp4) (`0.83 MB`) | [Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md) |
| **`Template 10B`** Fluted-Cabinet Studio Hijab Strap-Adjust Fit Check | [`examples/demo_video/template10B_fluted_studio_hijab_demo.mp4`](../examples/demo_video/template10B_fluted_studio_hijab_demo.mp4) (`0.84 MB`) | [Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md) |
| **`Template 11`** Centered-Rack `1 Item 3 Ways` (Corduroy Loose Pants) | [`examples/demo_video/template11_1item3ways_corduroy_demo.mp4`](../examples/demo_video/template11_1item3ways_corduroy_demo.mp4) (`0.97 MB`) | [Case 9](../examples/case9_templates_10_and_11_fluted_studio_and_1item3ways.md) |
