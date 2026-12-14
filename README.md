# Auto Theme

Keeps your Omarchy desktop dark and gives it a new wallpaper every day. It is a
background service: no bar widget and no panel.

Plugin id: `rajshimpi.autotheme`

## What it does

Once a minute, as long as `~/.config/omarchy/autotheme.json` exists:

- **Dark theme only.** If the current theme is light, it switches to the theme
  named in the settings and sends a notification. A dark theme you pick by hand
  stays. A theme counts as dark or light by the luminance of the `background`
  colour in its `colors.toml` (a six or eight digit hex colour). A theme whose
  background cannot be read is neither: it is left alone, and its backgrounds
  are not used.
- **A new wallpaper every day.** Once a day it picks a random background from
  the `backgrounds/` folders of all dark themes (the ones that ship with Omarchy
  and the ones in `~/.config/omarchy/themes`), skipping the one on screen, and
  sets it.

Without the settings file the plugin does nothing. Creating that file is how you
allow it to change your theme and wallpaper.

## Install

```bash
omarchy plugin add https://github.com/RajShimpi/omarchy-autotheme --enable
```

That is the whole install. The service starts, and does nothing yet. To switch
it on, create the settings file with the dark theme you want (`omarchy theme list`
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

## Upgrading from 1.2.2 or older

Up to version 1.2.2 the plugin id was `techspawn.autotheme`. Updating does not rename
an installed copy, so remove the old one and install again with the command
above:

```bash
omarchy plugin remove techspawn.autotheme
```

Key bindings, scripts and `omarchy bar` commands that name the old id need the
new one.

## Settings

| Key | Default | Meaning |
| --- | --- | --- |
| `enabled` | `true` | `false` stops the minute-by-minute checks (theme and wallpaper). |
| `theme` | none | The theme to switch to when the current one is light. Without it the theme is never changed. Choose a dark one. |
| `dailyWallpaper` | `true` | `false` leaves the wallpaper alone. |

A settings file that is not a JSON object, or a theme name that does not exist
or is not made of letters, digits, spaces, `.`, `_` and `-`, is reported by a
notification at most once a day.

## Command line

```bash
cd ~/.config/omarchy/plugins/rajshimpi.autotheme
scripts/autotheme wallpaper   # pick another wallpaper now
scripts/autotheme dark        # switch to the configured theme now
```

Both need the settings file, and work even with `"enabled": false`.

## Remove

```bash
omarchy plugin remove rajshimpi.autotheme
```

The theme and wallpaper stay as they are. To delete the settings and state too:

```bash
rm -f ~/.config/omarchy/autotheme.json
rm -rf ~/.local/state/omarchy/autotheme
```

## Files it reads and writes

| Path | Access |
| --- | --- |
| `~/.config/omarchy/autotheme.json` | Read, up to 64 KiB (a larger file is reported and ignored). Never written; group and other permissions are removed from it, unless it is a symlink, which is left as it is. |
| `~/.local/state/omarchy/autotheme/` | The dates of the last wallpaper change and of the last problem report. Owner-only (folder 0700, files 0600). Follows `XDG_STATE_HOME` if set. Used only when it is a real folder of yours, not a symlink. Each date is written to a new file that is renamed into place, so an existing entry is replaced and never opened: one that is a symlink can't send the write somewhere else. If the folder cannot be used, the wallpaper is left alone and nothing is reported. |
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
