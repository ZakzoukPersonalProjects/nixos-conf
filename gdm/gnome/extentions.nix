{ pkgs, lib, ... }:

let
  extensions = with pkgs.gnomeExtensions; [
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
in
{
  environment.systemPackages =
    with pkgs;
    [
      nautilus
    ]
    ++ extensions;

  # https://github.com/GSConnect/gnome-shell-extension-gsconnect/wiki/Help#firewall-configuration
  # GSConnect: enable ports from range 1716:1764
  networking.firewall = {
    allowedTCPPorts = lib.range 1716 1764;
    allowedUDPPorts = lib.range 1716 1764;
  };
}
