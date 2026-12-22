#!/usr/bin/env bash
ok(){ printf "  [ok] %s\n" "$1"; }; miss(){ printf "  [missing] %s -> %s\n" "$1" "$2"; }
echo "Concept Studio tool check"
command -v node >/dev/null && ok "node $(node -v)" || miss node "install Node 20+"
command -v ffmpeg >/dev/null && ok "ffmpeg" || miss ffmpeg "install ffmpeg 6+"
command -v python3 >/dev/null && ok "python3 $(python3 -V 2>&1)" || miss python3 "install Python 3.10+"
python3 -c "import faster_whisper" 2>/dev/null && ok "faster-whisper" || miss faster-whisper "pip install faster-whisper"
command -v blender >/dev/null && ok "blender (optional)" || echo "  [optional] blender not found (only needed for glass/liquid plates)"
[ -n "$GEMINI_API_KEY" ] && ok "GEMINI_API_KEY set" || echo "  [optional] GEMINI_API_KEY not set (needed for Gemini TTS)"
