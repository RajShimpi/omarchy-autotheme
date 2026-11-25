# Auto Theme

Keeps your Omarchy desktop dark and gives it a new wallpaper every day. It is a
background service: no bar widget and no panel.

Plugin id: `techspawn.autotheme`

## What it does

Once a minute, as long as `~/.config/omarchy/autotheme.json` exists:

- **Dark theme only.** If the current theme is light, it switches to the theme
  named in the settings and sends a notification. A dark theme you pick by hand
  stays. A theme counts as dark when the `background` colour in its
  `colors.toml` has low luminance; a theme whose colours cannot be read is left
  alone.
- **A new wallpaper every day.** Once a day it picks a random background from
  the `backgrounds/` folders of all dark themes (the ones that ship with Omarchy
  and the ones in `~/.config/omarchy/themes`), skipping the one on screen, and
  sets it.

Without the settings file the plugin does nothing. Creating that file is how you
allow it to change your theme and wallpaper.

## Install

```bash
omarchy plugin add https://github.com/RajShimpi/omarchy-autotheme
omarchy plugin enable techspawn.autotheme
```

Then create the settings file with the dark theme you want (`omarchy theme list`
shows the names):

```bash
mkdir -p ~/.config/omarchy
(umask 077; set -C; cat > ~/.config/omarchy/autotheme.json <<'JSON'
{
  "enabled": true,
  "theme": "Tokyo Night",
  "dailyWallpaper": true
}
JSON
)
```

If that file is already there, the command refuses to replace it: edit it
instead.

## Settings

| Key | Default | Meaning |
| --- | --- | --- |
| `enabled` | `true` | `false` stops the minute-by-minute checks (theme and wallpaper). |
| `theme` | none | The theme to switch to when the current one is light. Without it the theme is never changed. Choose a dark one. |
| `dailyWallpaper` | `true` | `false` leaves the wallpaper alone. |

A settings file that is not a JSON object, or a theme name that does not exist,
is reported by a notification at most once a day.

## Command line

```bash
cd ~/.config/omarchy/plugins/techspawn.autotheme
scripts/autotheme wallpaper   # pick another wallpaper now
scripts/autotheme dark        # switch to the configured theme now
```

Both need the settings file, and work even with `"enabled": false`.

## Remove

```bash
omarchy plugin remove techspawn.autotheme
```

The theme and wallpaper stay as they are. To delete the settings and state too:

```bash
rm -f ~/.config/omarchy/autotheme.json
rm -rf ~/.local/state/omarchy/autotheme
```

## Files it reads and writes

| Path | Access |
| --- | --- |
| `~/.config/omarchy/autotheme.json` | Read. Never written; group and other permissions are removed from it. |
| `~/.local/state/omarchy/autotheme/` | The dates of the last wallpaper change and of the last problem report. Owner-only (folder 0700, files 0600). Follows `XDG_STATE_HOME` if set. |
| `/usr/share/omarchy/themes/`, `~/.config/omarchy/themes/` | Read: theme colours and backgrounds. |
| `~/.local/state/omarchy/current/background` | Read: the wallpaper on screen. |

It changes the theme and wallpaper only through `omarchy theme set` and
`omarchy theme bg set`, which update Omarchy's own files and run whatever
Omarchy runs on a theme change.

## Dependencies

Omarchy 4 (`omarchy`, `omarchy-notification-send`), `bash`, `jq` and the usual
GNU tools, all part of a standard Omarchy install. No network access.

## License

MIT. See [LICENSE](LICENSE).
