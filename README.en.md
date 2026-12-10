# 🎬 `video-reverse-replicate` — Frame-Accurate Viral Video Reverse & Adaptive Product/Model Replication Skill

<p align="center">
  <a href="./README.zh-CN.md">简体中文</a> ｜ <b>English</b> ｜ <a href="./README.md">Bilingual Home (中英双语)</a> ｜ <a href="./docs/tutorial.en.md">📖 Illustrated Tutorial</a>
</p>

![Visual Showcase Banner](./assets/visual_showcase_comparison.jpg)

**`video-reverse-replicate`** is a global AI skill for **Google Antigravity** (purpose-built for **Seedance 2.5 / Dreamina** and modern multimodal video generators). Using `ffmpeg` single-frame hard-cut detection (`0.03s` precision) and `4fps` tiled contact sheets, it deconstructs any viral short video into objective **physical choreography prompts (`Time + Camera + Action Direction + Contact`)**, and seamlessly swaps in **any uploaded product SKU and human model**—complete with **physical fastener/cuff recalibration, trend-driven fashion buyer outfit styling, adaptive duration rules, and unified single-box negative constraints**.

---

## 🎥 Included Demo Video & Visual Case Studies (`.mp4` Included)

> 📥 **View / Download Full Original Reference Video (MP4)**: [**`examples/demo_video/reference_video.mp4`**](./examples/demo_video/reference_video.mp4) (`9:16`, `576×1024`, `30fps`, `20.30s`)

| Reference Video (GIF) | Case 1: Button Flannel Shirt | Case 2: Y2K Pullover `34` Jersey | Uploaded Model (`@Image2`) |
| :---: | :---: | :---: | :---: |
| <img src="./assets/reference_video_preview.gif" width="200" /> | <img src="./assets/case1_flannel_shirt.jpg" width="200" /> | <img src="./assets/case2_pink_jersey_34.jpg" width="200" /> | <img src="./assets/model_hijab.jpg" width="200" /> |
| [12-Shot Breakdown](./examples/case0_pure_reverse_breakdown.md) | [Case 1 16s Prompt](./examples/case1_plaid_shirt_16s.md) | [Case 2 Y2K Styled Prompt](./examples/case2_y2k_pink_jersey_16s.md) | Full-face smiling + inner sleeve sync |

---

## ✨ Key Capabilities

1. **Single-Frame (`0.03s`) Cut Detection & `4fps` Contact Sheets**: Bundled [`scripts/analyze_video.ps1`](./scripts/analyze_video.ps1) and [`scripts/analyze_video.sh`](./scripts/analyze_video.sh) run `ffprobe`/`ffmpeg` automatically so timestamps and micro-motions never drift.
2. **Cross-Category Physical Structure Calibration**: Goes far beyond color-word swapping—automatically rewrites "unzipping a zipper" into **unbuttoning resin buttons** for shirts or **rib-collar elasticity checks** for pullovers, recalibrates elastic vs. straight cuffs vs. 3/4 layered sleeves, and updates physical Foley audio to match.
3. **Trend-Driven Fashion Buyer Auto-Styling**: Upload just a top and the skill automatically replaces clashing or dated pants, bags, and shoes from the reference clip using contemporary fashion archetypes (**Y2K Blockcore, Clean Fit, Modern French Chic, Moto Utility**) and the **3-Color Harmony Rule**.
4. **Smart Adaptive Duration (`<14s` 1:1 Native vs. `16s` Condensed)**:
   - **Reference ≤ 15s (including < 14s)**: Outputs a `1:1` integer-second single-pass prompt with zero artificial slow-motion padding;
   - **Reference ≥ 16s**: Condenses redundant secondary shots into a razor-sharp **`16s` undivided single-pass prompt**.
5. **Strict Physical Language & Unified Single-Box Output**: Enforces `Time + Camera + Direction + Contact` with zero subjective fluff ("beautiful", "intense"), detailed material Foley (`no background music, no dialogue`), and **merges negative constraints directly at the end of the same copyable block** for one-click pasting into Seedance 2.5.
6. **Batch `./refs/` Mode with Cost Gate**: Processes entire folders into `tasks.md` and enforces explicit user review & cost estimation before any paid API call.

---

## 🚀 One-Click Installation

> **Prerequisite**: Install `ffmpeg` (`winget install Gyan.FFmpeg` on Windows, or `brew install ffmpeg` on macOS).

### Windows (PowerShell)
```powershell
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git "$HOME\.gemini\config\skills\video-reverse-replicate"
```

### macOS / Linux (Bash / Zsh)
```bash
git clone https://github.com/pusatpakaiankime-bit/video-reverse-replicate.git ~/.gemini/config/skills/video-reverse-replicate
```

*(Alternatively, clone anywhere and run `.\install.ps1` or `bash ./install.sh`. Open any new Antigravity chat to start using `/video-reverse-replicate`!)*

---

## ⌨️ Command & Trigger Cheat Sheet

Drag your files into Antigravity chat and send:

- **Swap Hero Top + Model (Auto-Style Trend Bottoms, Bag & Footwear)**
  - Attach: `reference.mp4` + `Top (@Image1)` + `Model (@Image2)`
  - Send: `/video-reverse-replicate` or `Reverse this video and replace with my product and model`
- **Swap Single Product Only**
  - Attach: `reference.mp4` + `Product (@Image1)`
  - Send: `/video-reverse-replicate Replace the product in this video with my uploaded item`
- **Swap Full Multi-SKU Outfit**
  - Attach: `reference.mp4` + `Top (@Image1)` + `Bottoms (@Image2)` + `Model (@Image3)`
  - Send: `/video-reverse-replicate Replace the entire outfit and model with my uploaded items`
- **Specify Custom Bottoms or Target Duration**
  - Send: `/video-reverse-replicate Swap in my product and model, pair with crisp white parachute cargo pants, make it 15s`
- **Pure Viral Video Breakdown**
  - Attach: `reference.mp4`
  - Send: `/video-reverse-replicate Reverse-engineer the prompt for this video`
- **Adapt an Existing AI Video Prompt (`v1.1` New — No Video Needed, Supports Top↔Bottom Recalibration)**
  - Attach: `Product (@Image1)` + `Model (@Image2)`
  - Send: `[Paste existing prompt] Adapt this prompt to my uploaded product and model` (see [Case 3: Top Template → High-Waisted Pleated Wide-Leg Trousers](./examples/case3_boutique_mocha_trousers.md))
- **Zero-Video Built-in Viral Presets (`v1.3` Upgraded — Includes `Template 3` Mirror-Selfie `ABA` Matrix & Exclusive Text-Free Room Plate `@Image3`!)**
  - Attach: `Product (@Image1)` + `Model (@Image2)` (plus optional [`resources/studio_mirror_bg_1080x1920.png`](./resources/studio_mirror_bg_1080x1920.png) as `@Image3` for `Template 3`)
  - Send: `/video-reverse-replicate Use Template 1` (*Safety-Hardened Home Detail + Half-Turn*), `/video-reverse-replicate Use Template 2` (*Boutique Packing + Street Walk*), or **`/video-reverse-replicate Use Template 3`** (*Minimalist Studio Mirror-Selfie `ABA` 6-Persona Matrix*, see [Case 4](./examples/case4_template3_mirror_selfie_matrix.md))!
- **Batch Folder Reverse (`./refs/`)**
  - Send: `/video-reverse-replicate Batch reverse all videos in ./refs/ and generate tasks.md`

👉 For the full Seedance 2.5 / Dreamina UI pasting & `@Image` binding walkthrough, read the [**📖 Illustrated Step-by-Step Tutorial (English)**](./docs/tutorial.en.md).
