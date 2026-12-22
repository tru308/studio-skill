#!/usr/bin/env bash
# Usage: mix_and_master.sh voice.wav music.wav sfx_bus.wav out.wav
# VO on top, music sidechain-ducked under VO, sfx bus mixed, master to -14 LUFS / -1 dBTP.
set -e
VO=$1; MUS=$2; SFX=$3; OUT=${4:-06_mix.wav}
ffmpeg -y -i "$VO" -i "$MUS" -i "$SFX" -filter_complex "\
[0:a]aformat=sample_rates=48000:channel_layouts=stereo,asplit=2[vo][vokey];\
[1:a]aformat=sample_rates=48000:channel_layouts=stereo,volume=-6dB[mus];\
[mus][vokey]sidechaincompress=threshold=0.03:ratio=8:attack=20:release=350[duck];\
[2:a]aformat=sample_rates=48000:channel_layouts=stereo,volume=-8dB[sfx];\
[vo][duck][sfx]amix=inputs=3:normalize=0[mix];\
[mix]loudnorm=I=-14:TP=-1:LRA=9[out]" -map "[out]" -ar 48000 "$OUT"
echo "mastered -> $OUT"
