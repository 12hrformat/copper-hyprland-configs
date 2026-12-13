hl.on("hyprland.start", function ()
    local HOME = os.getenv("HOME")

    -- Export variables to the session bus. There is no systemd --user on
    -- Copper, so no --systemd: that switch only talks to a missing daemon.
    hl.exec_cmd("dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Load cursor
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")

    -- Start listeners (optional)
    hl.exec_cmd("[ -x ~/.config/ml4w/listeners.sh ] && ~/.config/ml4w/listeners.sh --startall >/dev/null 2>&1 &")

    -- Start waybar
    hl.exec_cmd("[ -x $HOME/.config/waybar/launch.sh ] && $HOME/.config/waybar/launch.sh >/dev/null 2>&1 &")

    -- Wallpaper: hyprpaper is the reliable fallback on minimal Copper images.
    hl.exec_cmd("sh -lc 'command -v hyprpaper >/dev/null 2>&1 || exit 0; pkill -x hyprpaper >/dev/null 2>&1 || true; exec hyprpaper >/tmp/hyprpaper.log 2>&1' &")

    -- The polkit agent is D-Bus activated by the service file the hyprland
    -- payload ships. There is no systemd --user to start it, and starting it
    -- by hand as well would race that activation.

    -- Autostart scripts -- log to a dated file, keeping only the last 10
    -- logs (the 9 newest existing ones plus the one written now)
    hl.exec_cmd(
        "d=\"$HOME/.local/state/ml4w-os-hyprland\"; mkdir -p \"$d\"; " ..
        "ls -1r \"$d\"/ml4w-autostart-*.log 2>/dev/null | tail -n +10 | xargs -r rm -f; " ..
        "~/.config/ml4w/scripts/ml4w-autostart > \"$d/ml4w-autostart-$(date +%Y-%m-%d_%H-%M-%S).log\" 2>&1"
    )

    -- Load GTK settings
    hl.exec_cmd("~/.config/hypr/scripts/gtk.sh")

    -- Start swaync -- skipped where D-Bus activation is already set up
    -- (marker written by post-ubuntu.sh), since an explicit exec-once
    -- there raced with it and lost with "already running!".
    hl.exec_cmd("[ -f ~/.config/ml4w/.swaync-dbus-activated ] || swaync")

    -- Start hypridle
    hl.exec_cmd("hypridle")

    -- Load cliphist history
    hl.exec_cmd("wl-paste --watch cliphist store")

    -- Start autostart cleanup
    hl.exec_cmd("~/.config/hypr/scripts/cleanup.sh")
end)
