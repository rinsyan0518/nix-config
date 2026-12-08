{ config, pkgs, ... }:
let
  inherit (config.lib.dotfiles) link;
in
{
  imports = [ ./dotfiles.nix ];

  xdg.configFile."vim".source = link "xdg_config/vim";
  xdg.configFile."nvim".source = link "xdg_config/nvim";

  home.packages = with pkgs.unstable; [
    vim
    neovim
    tree-sitter
    ast-grep
  ];
}
