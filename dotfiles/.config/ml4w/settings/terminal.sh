#!/usr/bin/env bash
# Prefer a non-GL terminal first for VM/GPU compatibility (kitty can crash on broken EGL/vmwgfx).
for t in xfce4-terminal foot alacritty kitty xterm; do
  command -v "$t" >/dev/null 2>&1 && exec "$t" "$@"
done
echo "No supported terminal found (tried xfce4-terminal foot alacritty kitty xterm)" >&2
exit 1