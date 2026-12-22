# Running Concept Studio in Gemini

## A. Gemini CLI or Antigravity (recommended: full pipeline, renders the MP4)
1. Put this folder at `~/.gemini/skills/concept-studio/` (Gemini CLI) or
   `~/.gemini/antigravity/skills/concept-studio/` (Antigravity), or in a project at
   `.agents/skills/concept-studio/`. Or: `npx skills add <your-repo>/concept-studio -g`.
2. Make sure Node 20+, ffmpeg, Python 3.10+ are installed; run `bash scripts/check_tools.sh`.
3. Set `GEMINI_API_KEY` (for TTS) in your environment.
4. Prompt: `/concept-studio explain how a refrigerator moves heat out, 9:16, 60 seconds`
   or simply "Make a studio episode about how GPS knows where you are."
5. The agent stops at Gates A, B, C for your picks, then renders `final.mp4`.

## B. Gemini web / a Gem (no shell)
Create a Gem and paste `SKILL.md` + all `agents/*.md` + `references/anti-ai-tells.md` into
its instructions (or upload them as knowledge files). Then the crew writes every artifact
(brief, script, timed script template, shot list JSON, style bible) and the complete
Remotion project code file by file. You run locally:
```
npx create-video@latest video && cd video && (paste files) && npm i ... && npx remotion render ...
```
For voice in the web app, generate the narration in Google AI Studio's speech generation
with the voice + style prompt from `series/bible.md`, download the WAV, and run the align script.

## C. Using Gemini's own media models
Veo / Imagen / Flow outputs are allowed ONLY as mood boards and reference for the Art
Director. Shipped frames come from code. This is the whole point of the channel's look.

## Prompt templates
- New episode: "Run concept-studio on: <topic>. Platform: Reels. Length: 60s. Audience: curious teens/adults."
- Fully automatic: "...run fully automatic, no gates."
- Revise: "Critic says scene 3 camera feels floaty: Director, re-plan S03; Animator, rebuild."
