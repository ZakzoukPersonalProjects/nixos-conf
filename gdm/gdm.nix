{
  services = {
    xserver.enable = true;
    displayManager = {
      defaultSession = "gnome";
      gdm.enable = true;
      autoLogin.enable = false;
    };
  };

  imports = [
    ./gnome/gnome.nix
    ./hyprland/hyprland.nix
  ];
}
