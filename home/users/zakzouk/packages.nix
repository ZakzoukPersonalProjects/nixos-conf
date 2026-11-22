{ pkgs, ... }:

{
  home.packages = with pkgs; [
    git
    brave
    steam
    wireshark
    rmpc
    podman
    podman-compose
    prismlauncher
    openscad
    dusklight
    logseq
    discord
    presenterm
  ];
  #  ++
  #  [
  #    (appimageTools.wrapType2 {
  #      pname = "savage-wind";
  #      version = "0.5.1-alpha.5";
  #
  #      src = fetchurl {
  #        url = "https://github.com/Revivedx/SavageWindRecomp/releases/download/v0.5.1-alpha.5/Savage_Wind-0.5.1-alpha.5-x86_64.AppImage";
  #        hash = "sha256:1079695190ff8d0b9032e130492d1cfaae640a642c794311e362a518a808d6ca";
  #      };
  #
  #      extraPkgs = pkgs: with pkgs; [ SDL2 vulkan-loader ];
  #    })
  #  ];
}
