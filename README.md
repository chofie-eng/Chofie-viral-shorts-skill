# Viral Shorts skill for Claude Code

Turns a long video (YouTube link or local file) into as many vertical shorts as the material supports. You get:
- finished 1080×1920 MP4s, with the speaker's face kept in frame, zooms, word-by-word captions and light sound effects
- a ranked shortlist, each clip scored out of 100
- a posting package per short: hooks, titles, description, hashtags and a pinned comment

It combines:
- **OpusClip connector** (optional, needs an OpusClip Pro/Max/Enterprise plan): clips public video links in OpusClip's cloud, then Claude re-scores and fixes its picks, previews them and exports HD files. Without it, the local engine below is used.
- **[Claude-Video-Clipper](https://github.com/Plextrang/Claude-Video-Clipper)** (MIT) as the engine: transcription, face-tracked 9:16 cut, edit
- its moment-picking guide (hook → story → payoff)
- virality signals, long-video windows and dedupe, adapted from [AI-Youtube-Shorts-Generator](https://github.com/Anil-matcha/AI-Youtube-Shorts-Generator) (MIT)
- an editorial standard: weighted scoring, a source-integrity gate, quality checks, packaging

## Install (Mac / Linux / WSL)
Needs Claude Code, Python 3.10+, ffmpeg and git.
```bash
git clone https://github.com/chofie-eng/Chofie-viral-shorts-skill.git
cd Chofie-viral-shorts-skill
./install.sh
```
Windows: clone https://github.com/Plextrang/Claude-Video-Clipper.git to `%USERPROFILE%\Claude-Video-Clipper`, run `python install.py` there, then copy the `viral-shorts` folder into `%USERPROFILE%\.claude\skills\`.

## Use
In Claude Code, say:
> clip this video: https://www.youtube.com/watch?v=...

You can also ask for "only the best 3", "clips under 30 seconds", "no sound effects", "captions lower", or give it a local file path.
If YouTube says "confirm you're not a bot", Claude retries with your browser's cookies (`--cookies-from-browser chrome`).

Only clip videos you own or have permission to use.
