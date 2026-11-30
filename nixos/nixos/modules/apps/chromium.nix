{
  flake.modules.homeManager.lorenzo =
    { pkgs, ... }:
    {
      # Chromium/Electron apps. They reach gnome-keyring through GNOME_DESKTOP_SESSION_ID,
      # set in niri/.config/niri/cfg/misc.kdl and mango/.config/mango/cfg/misc.conf.
      home.packages = [
        pkgs.brave
        pkgs.unstable.vscode
        pkgs.helium
        pkgs.discord
        pkgs.whatsapp-electron
        pkgs.obsidian
      ];
    };
}
