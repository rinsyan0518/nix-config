{ config, pkgs, ... }:
let
  inherit (config.lib.dotfiles) link;
in
{
  imports = [ ./dotfiles.nix ];

  home.file.".vimrc".source = link "dots/vimrc";
  xdg.configFile."nvim".source = link "xdg_config/nvim";

  home.packages = with pkgs.unstable; [
    vim
    neovim
  ];
}
