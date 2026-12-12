#!/usr/bin/env bash
# Prefer a lightweight non-GL terminal first for VM/GPU compatibility.
# (kitty/alacritty can misbehave on broken EGL/vmwgfx; xfce4-terminal is fallback.)
for t in foot footclient xfce4-terminal xterm uxterm alacritty kitty; do
  command -v "$t" >/dev/null 2>&1 && exec "$t" "$@"
done
echo "No supported terminal found (tried foot footclient xfce4-terminal xterm uxterm alacritty kitty)" >&2
exit 1
