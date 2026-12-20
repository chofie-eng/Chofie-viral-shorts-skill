---
name: viral-shorts
description: Turn a long-form video (YouTube link or local file) into as many high-retention vertical shorts as the material supports for YouTube Shorts, Reels and TikTok — rendered MP4s with face-tracked 9:16 framing, zooms, word-by-word captions and sound, plus a scored shortlist, edit plans and posting packages. Use whenever the user wants to clip, cut up, repurpose, or make shorts/reels/TikToks/viral clips/highlights from a long video, even if they only say "clip this".
---

# Viral Shorts (combined skill)

Combines three sources. Use all of them on every clipping job:
- **Engine:** Claude-Video-Clipper (`~/Claude-Video-Clipper` or `/home/user/Claude-Video-Clipper`). Fetch, transcribe, face-reframe, cut, edit.
- **Picking rules:** `<engine>/.claude/skills/clip-video/references/picking-moments.md`. Read it before picking. Hook types, story shape, ending traps, clips.json format.
- **Editorial standard:** the scoring, edit plan, packaging and quality checks below.

"Most viral" means the strongest real moments, packaged for maximum hook and retention. Never promise views, never invent words, timestamps or controversy.

## 0. Setup (once per machine)
If the engine folder is missing: `git clone https://github.com/Plextrang/Claude-Video-Clipper.git ~/Claude-Video-Clipper && cd ~/Claude-Video-Clipper && python3 install.py`.
Run all commands from the engine folder with `python3 run.py ...`. Read errors: the scripts print the fix.

## 1. Source access
- `python3 run.py fetch "<url or file>"` (long video: run in background, tell the user the rough time: ~1/5 of video length).
- YouTube says "confirm you're not a bot": add `--cookies-from-browser chrome|firefox|edge` (on the user's own computer). In a cloud session YouTube usually blocks the server: ask the user to upload the file instead.
- Open the final report with a **source-access statement**: video watched / transcript analysed / user file analysed / inaccessible. Picks come from the transcript; check visuals by grabbing frames (`ffmpeg -ss T -i clip.mp4 -frames:v 1 f.jpg`) of the cut clips. Never claim a visual watch you did not do. If the source is inaccessible, stop and ask for the file; never build a plan from the title alone.

## 2. Map and pick
Read the **whole** `output/<project>/transcript/transcript.txt`. Map topics and their times, strong claims, stories, numbers, humour, and dead zones (intros, sponsors, housekeeping).
Generate more candidates than you need, then score each 1–10 on:

| Criterion | Weight |
|---|---|
| Hook strength (first 1–3 s: curiosity + relevance) | 20% |
| Standalone clarity (a stranger gets it) | 15% |
| Story / payoff inside the clip | 15% |
| Value or emotion | 15% |
| Visual potential in 9:16 | 10% |
| Retention (no dead time) | 10% |
| Share / discussion potential | 10% |
| Source integrity | 5% (**gate**: reject any clip that changes the speaker's meaning) |

Score /100 = Σ(score × weight × 10). **Quantity: every clip scoring ≥ 70**, about 1 per 3–6 min of strong content, best first, varied topics (no two clips making the same point). If the user names a number, follow it. Fewer great clips beat padding.
Length: 20–45 s by default, 15–90 s hard limits. Start on the hook line itself, end on the payoff.
Get exact times with `python3 run.py find <project> "exact phrase"`. Write `output/<project>/clips.json` (format in picking-moments.md; put the /100 score in `score`).

## 3. Cut and edit
```
python3 run.py cut <project> --check   # fix every mid-sentence / length warning with run.py find
python3 run.py cut <project>           # face-tracked 9:16 -> clips/
python3 run.py brand <project> --accent "#RRGGBB"   # only if confident of the creator's colour
python3 run.py edit <project>          # zooms, word-by-word captions, ≤2 whooshes, -14 LUFS -> edited/
```
User tweaks: `--caption-y`, `--size`, `--no-upper`, `--sfx none`, `--no-zoom` (see `references/editing.md`).

## 4. Quality control (every clip, before reporting)
Grab a frame at about 1 s and at the middle of each edited clip and look at them: face in frame, captions readable and not covering the face. Then check that:
- the hook and the payoff are both inside the clip,
- the captions match the speech,
- the clip makes sense without the full video,
- the ending is complete,
- no meaning is changed,
- third-party music or footage is flagged for rights,
- no private information shows.

Recut anything that fails. Label anything you couldn't verify.

## 5. Deliver
A. **Overview**: title, channel, duration, source-access level, main themes, limits of the analysis.
B. **Ranked table**: rank, title, source in–out (HH:MM:SS), length, hook line, score /100, why it works, file path (`output/<project>/edited/`).
C. **Package per short**: 2–3 hooks (the speaker's real words first; label any rewritten on-screen hook as editorial), 3 truthful titles, a description that credits the source with its link, 3–5 hashtags, and a pinned-comment question. Add any internal cuts, a context lead-in, or B-roll ideas (labelled as additions).
D. **Best first upload**: pick one and give the editorial reason. No performance guarantee.
E. **Checklist**: rights/permission, captions checked, 1080×1920 export, upload to Shorts, Reels and TikTok.

## Rules
- Clip only videos the user owns or may use. Never help remove watermarks or dodge copyright detection.
- Never invent dialogue or splice words into a sentence the speaker didn't say. A splice of whole sentences is OK only if it keeps the meaning.
- Don't upload anything anywhere. Files stay local.
