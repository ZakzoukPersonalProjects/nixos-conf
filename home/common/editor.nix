{ pkgs, ... }:

{
  # https://www.lazyvim.org/
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    plugins = with pkgs.vimPlugins; [
      lazygit-nvim
      treesitter-modules-nvim
      blink-cmp
      fzf-lua
    ];
  };
}
