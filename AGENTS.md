# Notes for agents

## Chromium/Electron keyring: restoring the per-launcher setup

Chromium/Electron apps reach GNOME Keyring through `GNOME_DESKTOP_SESSION_ID`, set in `niri/.config/niri/cfg/misc.kdl` and `mango/.config/mango/cfg/{misc,autostart}.conf`. Before that, every launcher passed `--password-store=gnome-libsecret`. Commit `2396519` is the last commit with that setup. To restore it:

1. Run `git checkout 2396519 -- keyring keyring-deb keyring-flatpak/.local/share/applications nixos/nixos/modules/apps/chromium.nix niri/.config/niri/cfg/keybinds.kdl mango/.config/mango/cfg/keybinds.conf`, then copy the `keyring*/` rows back into `README.md` from that commit.
2. Remove `GNOME_DESKTOP_SESSION_ID` from the niri and mango configs.
3. Stow the launchers: `keyring-flatpak` on Fedora (Element), and `keyring` (snaps) or `keyring-deb` on Ubuntu. Fedora also had untracked copies of the Brave, Discord and Obsidian launchers, with the flag added, in `~/.local/share/applications`.

Keep `flatpak/.local/share/flatpak/overrides/im.riot.Riot`, because Element needs it in both setups. Both setups use the `gnome-libsecret` backend, so saved logins carry over.
