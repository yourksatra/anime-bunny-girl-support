# Anime Bunny Girl Support

Optional Hyprland customizations for [Anime Bunny Girl](https://github.com/yourksatra/anime-bunny-girl-theme).

![Floating titlebars with four colored buttons aligned right](preview.webp)

- **Floating titlebars** use 14 px colored buttons for minimize, maximize, tile and close. These apply to windows decorated by Omarchy's titlebar plugin.
- **Desktop startup cover** uses the theme-colored shutdown icon while Hyprland loads the desktop. Plymouth and the login password screen use their standard configurations.

Both customizations activate when the selected theme is `anime-bunny-girl`. Tested against the Omarchy 4.6.3 and Hyprland 0.57.2 configuration layout.

## Install

Install or select Anime Bunny Girl in Omarchy first. Clone this repository and run these commands from its root:

```bash
cover_dir="$HOME/.config/hypr/personal-startup-cover"
mkdir -p "$cover_dir" &&
python3 prepare-startup-cover.py "$cover_dir/startup-cover.qml" &&
install -m 0644 hypr/*.lua "$HOME/.config/hypr/" &&
install -m 0755 launch "$cover_dir/launch" &&
ln -sfn "${OMARCHY_PATH:-/usr/share/omarchy}/shell/Commons" "$cover_dir/Commons"
```

In `~/.config/hypr/hyprland.lua`, add the first line directly above the existing Omarchy defaults:

```lua
require("hypr.anime-bunny-girl-support")
require("default.hypr.omarchy")
```

If you already added personal `hypr.floating-buttons` or `hypr.startup-cover` require lines manually, replace those lines and their theme-selection block with the single support require. Then run `hyprctl reload` and check `hyprctl configerrors`. Test the cover the next time the desktop session starts.

To restore stock behavior, remove the support require and reload. After an Omarchy update, run the installation commands again to regenerate the cover from the installed version.
