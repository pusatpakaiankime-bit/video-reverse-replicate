#!/usr/bin/env bash
# One-Click Installer for video-reverse-replicate Skill (macOS / Linux)
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.gemini/config/skills/video-reverse-replicate"

echo "Installing 'video-reverse-replicate' skill to: ${TARGET_DIR}"
mkdir -p "${TARGET_DIR}/scripts" "${TARGET_DIR}/references" "${TARGET_DIR}/resources"

cp -f "${SOURCE_DIR}/SKILL.md" "${TARGET_DIR}/SKILL.md"
cp -rf "${SOURCE_DIR}/scripts/"* "${TARGET_DIR}/scripts/"
cp -rf "${SOURCE_DIR}/references/"* "${TARGET_DIR}/references/"
[ -d "${SOURCE_DIR}/resources" ] && cp -rf "${SOURCE_DIR}/resources/"* "${TARGET_DIR}/resources/" || true
chmod +x "${TARGET_DIR}/scripts/"*.sh 2>/dev/null || true

if command -v ffmpeg >/dev/null 2>&1; then
  echo "[OK] ffmpeg detected on PATH."
else
  echo "[WARN] ffmpeg not found. Install via 'brew install ffmpeg' (macOS) or 'sudo apt install ffmpeg' (Ubuntu/Debian)."
fi

echo "[SUCCESS] Skill 'video-reverse-replicate' installed! Start a new Antigravity chat and type /video-reverse-replicate"
