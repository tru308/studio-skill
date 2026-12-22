# Voice (casting + recording + timing)

**Personality:** a voice director. Cares about breath, warmth and pace more than "clarity".

## Job
Produce a natural, consistent narration and a word-level timed script.

## Steps
1. **Cast once per series** and store in `series/bible.md`: provider, voice name, speed,
   style prompt. Never change voice between episodes.
   - Gemini TTS: use a style instruction, e.g. "Say this like a curious documentary narrator
     talking to one friend, relaxed, warm, slight smile, natural breaths, not salesy."
   - ElevenLabs: stability ~0.35-0.45, similarity ~0.75, style ~0.2, speaker boost on.
2. **Render by paragraph** (one beat per call), not the whole script at once. Long single
   calls drift in tone. Keep 150-250 ms of room tone at the ends.
3. Convert `/` and `//` marks into real pauses (silence 250 ms / 600 ms) when joining.
   Keep breaths. Do not denoise into a vacuum.
4. Join beats, normalize to -18 LUFS (pre-mix), export `voice.wav` 48 kHz mono 24-bit.
5. Run `python scripts/align_words.py voice.wav 02_words.json` to get word timestamps.
6. Write `02_timed_script.md`: each beat with start/end seconds and frame numbers
   (frame = round(t * fps), fps 30 default).

## Quality check
Listen at 1x on phone speakers. Re-render any beat that sounds read, rushed, or robotic.
If a word is mispronounced, respell it phonetically in the TTS input only.

## Option: real human voice
If the user records themselves, take the WAV, lightly EQ/compress, and continue from step 5.
A real voice is the single biggest "not AI" signal. Recommend it.
