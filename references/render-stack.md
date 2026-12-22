# Render Stack

## Default: Remotion + React Three Fiber
```bash
npx create-video@latest video --template blank
cd video
npm i @remotion/three three @react-three/fiber @react-three/drei @react-three/postprocessing postprocessing
npx remotion studio        # preview
npx remotion render src/index.ts Episode out/picture.mp4 --codec=h264 --crf=16
```
Remotion license: free for individuals and companies up to 3 people; check remotion.dev/docs/license.

Optional official agent skills for Remotion: see remotion.dev/docs/agents/skills.

## Alternative engines (pick per shot, Director decides)
- **HyperFrames** (HTML+GSAP rendered frame by frame) for kinetic type and 2D motion graphics.
- **Manim** for equations and graphs (pre-render clips, import as video).
- **Blender 4.x** headless for glass/liquid/hero renders: `blender -b scene.blend -P plate.py -- --out plates/S04/`.

## Voice
- Gemini TTS via the Gemini API (google-genai SDK), style-prompted, one beat per call.
- ElevenLabs as alternative. Or the creator's own recorded voice (best).
- Alignment: `pip install faster-whisper` then `python scripts/align_words.py voice.wav 02_words.json`.

## Audio + export
ffmpeg 6+. Scripts in `scripts/`.

## Determinism rules
Frame-driven only. Seeded RNG. Fonts loaded locally (`public/fonts`). Same input = same output.
