#!/usr/bin/env bash
# Cross-platform FFprobe + Scene Hard-Cut Detection + 4fps Contact Sheet Generator (macOS / Linux)
set -euo pipefail

VIDEO_PATH="${1:?Usage: ./analyze_video.sh <video_path> <out_dir> [scene_threshold=0.12] [fps=4]}"
OUT_DIR="${2:?Usage: ./analyze_video.sh <video_path> <out_dir> [scene_threshold=0.12] [fps=4]}"
THRESHOLD="${3:-0.12}"
FPS="${4:-4}"

mkdir -p "${OUT_DIR}"

echo "=== 1. FFPROBE METADATA ==="
ffprobe -v quiet -print_format json -show_format -show_streams "${VIDEO_PATH}" | tee "${OUT_DIR}/metadata.json"

echo ""
echo "=== 2. SCENE HARD-CUT TIMESTAMPS (threshold=${THRESHOLD}) ==="
ffmpeg -hide_banner -i "${VIDEO_PATH}" -vf "select='gt(scene,${THRESHOLD})',showinfo" -f null - 2>&1 \
  | grep "pts_time" \
  | sed -E 's/.*pts_time:([0-9.]+).*/\1/' \
  | tee "${OUT_DIR}/cuts.txt" || true

echo ""
echo "=== 3. EXTRACTING ${FPS}FPS CONTACT SHEETS (6x7 tiles = 42 frames/sheet) ==="
ffmpeg -hide_banner -y -loglevel error -i "${VIDEO_PATH}" \
  -vf "fps=${FPS},scale=240:426:force_original_aspect_ratio=decrease,pad=240:426:(ow-iw)/2:(oh-ih)/2,tile=6x7" \
  "${OUT_DIR}/sheet_%02d.jpg"

ls -1 "${OUT_DIR}"/sheet_*.jpg
