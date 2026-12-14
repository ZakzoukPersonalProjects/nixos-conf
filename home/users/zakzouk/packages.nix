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
    opencode

    (appimageTools.wrapType2 {
      pname = "pear-desktop";
      version = "3.12.1";

      src = fetchurl {
        url = "https://github.com/pear-devs/pear-desktop/releases/download/v3.12.1/YouTube-Music-3.12.1.AppImage";
        hash = "sha256:d3e09561bde57cc847d5c4adda5b44c65398439f1530fe5fc08229ad126d275e";
      };
    })
  ];
}
