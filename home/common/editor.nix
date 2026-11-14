{ pkgs, ... }:

{
  # https://www.lazyvim.org/
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      tree-sitter
      gcc
      git
      nodejs
    ];
    plugins = with pkgs.vimPlugins; [
      LazyVim
    ];
  };
}
