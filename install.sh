#!/usr/bin/env bash
# Installs the viral-shorts skill for Claude Code, plus the Claude-Video-Clipper engine it drives.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ENGINE="$HOME/Claude-Video-Clipper"
[ -d "$ENGINE" ] || git clone https://github.com/Plextrang/Claude-Video-Clipper.git "$ENGINE"
(cd "$ENGINE" && python3 install.py)
mkdir -p "$HOME/.claude/skills"
cp -r "$HERE/viral-shorts" "$HOME/.claude/skills/"
echo "Done. In Claude Code, say: clip this video: <youtube link or file path>"
