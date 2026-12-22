#!/usr/bin/env bash
# Usage: export.sh picture.mp4 06_mix.wav final_9x16.mp4
set -e
ffmpeg -y -i "$1" -i "$2" -map 0:v -map 1:a -c:v libx264 -profile:v high -preset slow \
  -b:v 16M -maxrate 20M -bufsize 32M -pix_fmt yuv420p -c:a aac -b:a 320k -movflags +faststart -shortest "${3:-final_9x16.mp4}"
echo "exported -> ${3:-final_9x16.mp4}"
