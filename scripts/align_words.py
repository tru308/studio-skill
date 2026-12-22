#!/usr/bin/env python3
"""Word-level timestamps for the narration. Usage: align_words.py voice.wav out.json [fps]"""
import json, sys
from faster_whisper import WhisperModel
wav, out = sys.argv[1], sys.argv[2]
fps = int(sys.argv[3]) if len(sys.argv) > 3 else 30
model = WhisperModel("medium", device="auto", compute_type="auto")
segments, _ = model.transcribe(wav, word_timestamps=True, vad_filter=False)
words = []
for seg in segments:
    for w in seg.words:
        words.append({"word": w.word.strip(), "start": round(w.start, 3), "end": round(w.end, 3),
                      "startFrame": round(w.start * fps), "endFrame": round(w.end * fps)})
json.dump({"fps": fps, "words": words}, open(out, "w"), indent=1)
print(f"{len(words)} words -> {out}")
