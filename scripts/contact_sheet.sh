#!/usr/bin/env bash
# Usage: contact_sheet.sh video.mp4 [every_n_seconds] -> sheet.png (4 columns)
set -e
N=${2:-1}
ffmpeg -y -i "$1" -vf "fps=1/$N,scale=270:-1,tile=4x6:padding=6:margin=6:color=0x111111" -frames:v 1 sheet.png
echo "contact sheet -> sheet.png"
