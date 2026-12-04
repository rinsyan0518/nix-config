{ config, pkgs, ... }:
let
  inherit (config.lib.dotfiles) link;
in
{
  imports = [ ./dotfiles.nix ];

  home.file = {
    ".zshenv".source = link "dots/zshenv";
    ".direnvrc".source = link "dots/direnvrc";
  };

  xdg.configFile = {
    "zsh".source = link "xdg_config/zsh";
    "sheldon".source = link "xdg_config/sheldon";
    "starship.toml".source = link "xdg_config/starship.toml";
  };

  home.packages = with pkgs.unstable; [
    direnv
    sheldon
    starship
  ];
}
