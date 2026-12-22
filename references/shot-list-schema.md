# `03_shotlist.json` schema

```json
{
  "fps": 30,
  "width": 1080,
  "height": 1920,
  "durationInFrames": 1800,
  "scenes": [
    {
      "id": "S01",
      "beat": "hook",
      "startFrame": 0,
      "endFrame": 54,
      "vo": "Why does this lock open for one key and not a million others?",
      "shots": [
        {
          "id": "S01a",
          "startFrame": 0,
          "endFrame": 54,
          "size": "macro",
          "lensMm": 100,
          "camera": {
            "move": "macro-slider",
            "from": { "pos": [0.2, 0.05, 0.4], "target": [0, 0, 0] },
            "to":   { "pos": [0.05, 0.05, 0.35], "target": [0, 0, 0] },
            "easing": "linear",
            "handheld": 0
          },
          "focus": { "target": "pin_3", "fStop": 2.8 },
          "actions": [
            { "part": "pin_3", "do": "rise", "atFrame": 30, "syncWord": "one", "spring": "snappy" }
          ],
          "labels": [],
          "sfx": [ { "name": "pin_click", "atFrame": 32 } ],
          "transitionOut": { "type": "match-cut", "on": "keyway shape" },
          "motivation": "Hook: visual question, extreme detail"
        }
      ]
    }
  ],
  "signatureShot": "S04b",
  "loop": { "lastFrameMatches": "S01a first frame" }
}
```

Field rules: frames are integers at `fps`; every action with a `syncWord` must align with
`02_words.json` (word start frame - 2); `motivation` is required.
