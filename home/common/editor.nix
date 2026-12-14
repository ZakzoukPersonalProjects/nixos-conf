{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    initLua = ''
      	require("config.lazy")
    '';
    extraPackages = with pkgs; [
      tree-sitter
      gcc
      git
      nodejs
      gopls
      nil
      nixfmt
      statix
    ];
    plugins = with pkgs.vimPlugins; [
      LazyVim
      neogit
    ];
  };
}
