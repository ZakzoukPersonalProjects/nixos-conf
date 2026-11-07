{pkgs, lib, ...}:

{
  environment.systemPackages = with pkgs.gnomeExtensions; [
    blur-my-shell
    vitals
    clipboard-indicator
    removable-drive-menu
    coverflow-alt-tab
    burn-my-windows
    tiling-shell
    gnome-wallpaper-engine
    screencast-extra-feature
    ddterm
    gsconnect
    open-bar
    appindicator
  ];

  # https://github.com/GSConnect/gnome-shell-extension-gsconnect/wiki/Help#firewall-configuration
  # gsconnect : enable ports from range 1716:1764
  networking.firewall.allowedTCPPorts = lib.range 1716 1764;
  networking.firewall.allowedUDPPorts = lib.range 1716 1764;
}