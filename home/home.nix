{ ... }:

{
  imports = [
    <home-manager/nixos>
    ./users/users.nix
  ];
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    sharedModules = [
      ./common/common.nix
    ];
    backupFileExtension = "bak";
  };
}
