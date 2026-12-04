{ config, pkgs, ... }:
let
  inherit (config.lib.dotfiles) link;
in
{
  imports = [ ./dotfiles.nix ];

  home.file = {
    ".zshenv".source = link "dots/zshenv";
  };

  xdg.configFile = {
    "zsh".source = link "xdg_config/zsh";
    "direnv".source = link "xdg_config/direnv";
    "sheldon".source = link "xdg_config/sheldon";
    "starship.toml".source = link "xdg_config/starship.toml";
  };

  home.packages = with pkgs.unstable; [
    direnv
    sheldon
    starship
  ];
}
