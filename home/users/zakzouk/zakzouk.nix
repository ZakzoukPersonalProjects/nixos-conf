{ ... }:

{
  imports = [
    ./user.nix
  ];

  home-manager.users.zakzouk = {
    imports = [
      ./packages.nix
    ];

    home = {
      username = "zakzouk";
      homeDirectory = "/home/zakzouk";
      stateVersion = "26.11";
    };
  };
}
