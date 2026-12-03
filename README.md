# t7.ddc — DDC/CI brightness & contrast from the keyboard

Headless plugin: **no bar widget, no tray icon, no popup**. It only provides
the `bin/ddc` backend and the `bin/key` dispatcher used by the Hyprland
shortcuts in `~/.config/hypr/bindings.lua`.

## Shortcuts

| Keys | Action |
| --- | --- |
| `XF86MonBrightnessUp` / `Down` | brightness ±5% (0–100, step 5) |
| `Shift + XF86MonBrightnessUp` / `Down` | contrast ±5% (0–100, step 5) |

Every key event is a **5% step**, exactly like the stock internal shortcut.
Press/repeat only **stages** the value and shows the OSD (fake value, no
hardware traffic); on key **release** one absolute `set-*` is sent to the
display, so holding the key does not flood DDC/CI and the value does not jump
(0 and 100 are hard stops).

Internal panels (`eDP`, `LVDS`, `DSI`) are left to the stock Omarchy path:
`bin/key` forwards internal brightness presses to
`omarchy-brightness-display` (so brightness keys behave exactly like stock).
Contrast is DDC-only, so `Shift + brightness` does **nothing** on an internal
panel — and it is only applied to external displays that advertise VCP `0x12`.

## CLI

```sh
bin/ddc list                          # external DDC/CI displays as JSON
bin/ddc get HDMI-A-1
bin/ddc set-brightness HDMI-A-1 50
bin/ddc set-contrast   HDMI-A-1 50
bin/key brightness +1 HDMI-A-1        # stage (press)
bin/key commit                        # apply staged value (release)
bin/key cancel                        # drop staged value
```

Brightness is VCP `0x10`, contrast VCP `0x12`. Writes use `ddcutil` with
`--skip-ddc-checks --noverify`, a cached bus map and a cached hardware max,
serialized with `flock`.
