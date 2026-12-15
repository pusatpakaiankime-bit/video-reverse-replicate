# Illustrated Step-by-Step Tutorial (English Edition) — `video-reverse-replicate`

> [🇨🇳 阅读中文版图文教程](./tutorial.zh-CN.md) ｜ [🏠 Back to Bilingual Home](../README.md)

This guide walks you step-by-step from **one-click installation ➡️ dropping in any viral reference video + your own product/model photos ➡️ trigger commands ➡️ pasting the unified single-box prompt into Seedance 2.5 (Dreamina)**.

![End-to-End Visual Showcase](../assets/visual_showcase_comparison.jpg)

---

## Table of Contents
1. [Prerequisites & One-Click Installation](#1-prerequisites--one-click-installation)
2. [Complete Command & Prompt Cheat Sheet](#2-complete-command--prompt-cheat-sheet)
3. [Under the Hood: Frame-Level Cut Detection & 4fps Storyboards](#3-under-the-hood-frame-level-cut-detection--4fps-storyboards)
4. [Physical Structure Calibration & Trend-Driven Fashion Styling](#4-physical-structure-calibration--trend-driven-fashion-styling)
5. [Smart Adaptive Duration Rules (<14s vs >16s)](#5-smart-adaptive-duration-rules-14s-vs-16s)
6. [Seedance 2.5 (Dreamina) UI Walkthrough](#6-seedance-25-dreamina-ui-walkthrough)
7. [Batch Video Reverse Mode (`./refs/` + `tasks.md`)](#7-batch-video-reverse-mode-refs--tasksmd)

---

## 1. Prerequisites & One-Click Installation

### 1.1 Install `ffmpeg` (for `0.03s` frame-accurate cut detection & `4fps` contact sheets)
Verify `ffmpeg` is available on your `PATH`:
```bash
ffmpeg -version
```
If not installed:
- **Windows (PowerShell)**: `winget install Gyan.FFmpeg`
- **macOS (Homebrew)**: `brew install ffmpeg`
- **Ubuntu / Debian**: `sudo apt update && sudo apt install -y ffmpeg`

### 1.2 Install the `video-reverse-replicate` Global Skill

#### Option A: Direct 1-Line `git clone` into Your Global Skills Folder (Recommended)
- **Windows (PowerShell)**:
  ```powershell
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
  ```
- **macOS / Linux (Bash/Zsh)**:
  ```bash
  git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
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

## 2. Complete Command & Prompt Cheat Sheet

You can trigger the skill explicitly with **`/video-reverse-replicate`** or via natural-language instructions while attaching files:

| Scenario | Attachments to Drag In (Order Matters) | Command / Prompt to Send | What You Get |
| :--- | :--- | :--- | :--- |
| **① Swap Hero Top + Model (Auto-Style Trend Bottoms/Bag/Shoes)** | `reference.mp4` + `Top (@Image1)` + `Model (@Image2)` | `/video-reverse-replicate` or `Reverse this video and replace with my product and model` | Calibrates garment mechanics (buttons/pullover/cuffs), re-styles bottoms/bag/footwear via fashion buyer 3-color harmony, outputs 1-box prompt with merged negative constraints |
| **② Swap Product Only (No Model Photo)** | `reference.mp4` + `Product (@Image1)` | `/video-reverse-replicate Replace the item in this video with my uploaded product` | Swaps hero product, calibrates hand actions & Foley audio, preserves original presenter framing |
| **③ Swap Full Outfit Inventory** | `reference.mp4` + `Top (@Image1)` + `Pants (@Image2)` + `Bag (@Image3)` + `Model (@Image4)` | `/video-reverse-replicate Replace the entire outfit and model with my uploaded items` | Locks 100% of your uploaded SKU set across every shot |
| **④ Custom Bottoms or Custom Duration** | `reference.mp4` + `Top (@Image1)` + `Model (@Image2)` | `/video-reverse-replicate Swap in my product and model, pair with crisp white parachute cargo pants, make it 15s` | Follows your exact specified styling & target duration |
| **⑤ Pure Viral Video Breakdown** | `reference.mp4` | `/video-reverse-replicate Reverse-engineer the prompt for this video` | Outputs 7-dimension frame-level shot table + pure replication prompt |
| **⑥ Adapt Existing AI Video Prompt** | `Product (@Image1)` + `Model (@Image2)` (No video needed) | `[Paste existing prompt] Adapt this prompt to my uploaded product and model` | Diagnoses & upgrades Top↔Bottom framing (e.g. waist-up cardigan template → full-length wide-leg trousers), purges old model traits, outputs unified single-box prompts (see [Case 3](../examples/case3_boutique_mocha_trousers.md)) |
| **⑦ Zero-Video Built-in 9 Viral Presets (`v1.7`: `Template 1–9`)** | `Product (@Image1) + Model (@Image2)` **or** `Pre-Dressed 4-View Sheet (@Image1)` (optional empty plate `@Image3` for `Template 3–5`; `Template 9` supports 1-SKU 3-Looks or 2–3 colorways) | `Use Template 6` / `Use Template 7` / `Use Template 8` / `Use Template 9` (optionally add `15s` / `for Flow OmniFlash 1.2` / `generate on ReelSmart HappyWan`) | Invokes 9 field-tested viral blueprints (including `15s` zero-cut home one-take, walnut dual-POV `45°` + full-length mirror, hands-free arched-lamp tripod walk, and sheer-curtain studio hanger-hook spin-to-transform 3-looks) under the `#0` Zero-Mutation Fidelity Law & Bidirectional Fashion-Buyer Styling (see [Case 6](../examples/case6_template6_onetake_and_omniflash.md), [Case 7](../examples/case7_templates_7_and_8_dual_angle_and_tripod.md), [Case 8](../examples/case8_template9_spin_transform_3looks.md)) |
| **⑧ Batch Folder Reverse (`./refs/`)** | *(Place videos inside `./refs/` in workspace)* | `/video-reverse-replicate Batch reverse all videos in ./refs/ and generate tasks.md` | Saves per-video breakdowns to `./reverse/[video_name]/`, generates `tasks.md`, and pauses for cost/task approval |

---

## 3. Under the Hood: Frame-Level Cut Detection & 4fps Storyboards

Generic AI video breakdowns hallucinate timestamps and miss micro-interactions because they guess from sparse keyframes. This skill executes [`scripts/analyze_video.ps1`](../scripts/analyze_video.ps1) (or [`scripts/analyze_video.sh`](../scripts/analyze_video.sh)):

1. **`ffprobe` Stream Inspection**: Reads exact resolution (`576×1024`, `9:16`), `30 fps`, and `20.300s` duration.
2. **`ffmpeg showinfo` Hard-Cut Detection**: Extracts all 11 hard-cut timestamps accurate to `0.033s` (1 frame):
   `0.000s, 2.033s, 4.467s, 5.567s, 6.667s, 7.900s, 9.100s, 10.333s, 12.033s, 13.967s, 17.633s, 18.900s`
3. **`4 fps` (`0.25s` interval) Tiled Contact Sheets**: Enables forensic verification of finger grips, fastener travel, sleeve rebound, and 360° spin footwork:

| 0.00s – 10.25s (Hand Garment Inspection) | 10.50s – 20.25s (Match Cut & 360° On-Body Try-On) |
| :---: | :---: |
| ![Sheet 1](../assets/storyboard_sheet_01.jpg) | ![Sheet 2](../assets/storyboard_sheet_02.jpg) |

> 🎬 **View / Download the Full Original Reference Video Included in This Repo**: [`examples/demo_video/reference_video.mp4`](../examples/demo_video/reference_video.mp4)

---

## 4. Physical Structure Calibration & Trend-Driven Fashion Styling

### Why Simple Noun-Swapping Fails
The sample video features a **burgundy stand-collar zipper jacket with elastic cuffs** and a **faceless chin-cropped presenter**.
- **Case 1 (Button-Down Flannel Shirt)**: Keeps the exact cut rhythm, but recalibrates "unzipping a zipper" into **unbuttoning black resin buttons top-to-bottom**, and "stretching elastic cuffs" into **flattening straight buttoned cuffs + thumb-stroking brushed flannel** ([Full Case 1 Prompt](../examples/case1_plaid_shirt_16s.md)).
- **Case 2 (Y2K Pullover `Pretty 34` 3/4-Sleeve Jersey)**: Recalibrates into **rib-collar elasticity check + chest graphic smoothing + modest 3/4-sleeve layering over cream ribbed inner sleeves**, AND triggers **Trend-Driven Fashion Buyer Re-Styling**—replacing dated beige joggers, brown office bag, and brown clogs with **high-waisted vintage light-wash wide-leg puddle jeans + silver metallic crescent shoulder bag + white-and-navy chunky skate sneakers** ([Full Case 2 Prompt](../examples/case2_y2k_pink_jersey_16s.md)).

---

## 5. Smart Adaptive Duration Rules (<14s vs >16s)

- **Reference Video ≤ 15s (including < 14s, e.g., `8s`, `10s`, `13s`)**: **Never pad or slow down fast cuts to force 16s!** A `9.6s` viral clip outputs a **`10s` 1:1 single-pass prompt**, preserving exact cut density. Only if you explicitly ask to expand to 16s will the skill add 1–2 high-conversion macro/back-view shots at the original brisk pace.
- **Reference Video 16s–22s (like the `20.3s` demo)**: Automatically trims redundant secondary shots into a razor-sharp **`16s` single-pass prompt**.
- **Reference Video > 22s**: Condenses into a **`16s` viral highlight single-pass prompt** by default (or splits at natural transitions upon request).

---

## 6. Seedance 2.5 (Dreamina) UI Walkthrough

1. Open **Dreamina / Seedance 2.5**, select aspect ratio **`9:16`** (or `16:9` for landscape), and set the integer duration slider to match the prompt header (e.g., **`16s`** or **`10s`**).
2. Upload your reference images in order:
   - **Image 1 (`@图1` / `@Image1`)**: Your product flat-lay / packshot
   - **Image 2 (`@图2` / `@Image2`)**: Your model portrait
3. **One-Click Paste**:
   - Every prompt produced by this skill **merges positive shot choreography, physical Foley audio, and the trailing `禁止出现：... / Prohibited elements:...` negative clause into a single unified text block**—copy once and paste directly into Seedance 2.5's single prompt box!
   - *Tip*: Re-bind `@图1` / `@Image1` via the `@` picker in Dreamina's text box if required by the web UI.

---

## 7. Batch Video Reverse Mode (`./refs/` + `tasks.md`)

1. Place multiple reference videos in `./refs/` inside your active workspace folder.
2. Send:
   ```text
   /video-reverse-replicate Batch reverse all videos in ./refs/ and generate tasks.md
   ```
3. The skill inspects every video via `ffmpeg`, writes each breakdown & prompt under `./reverse/[video_name]/`, generates `tasks.md`, and **halts for your explicit review and cost confirmation** before any paid external generation call.
