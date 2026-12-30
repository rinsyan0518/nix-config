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
    "sheldon".source = link "xdg_config/sheldon";
    "starship.toml".source = link "xdg_config/starship.toml";
  };

  programs.direnv = {
    enable = true;
    package = pkgs.unstable.direnv;
    nix-direnv.package = pkgs.unstable.nix-direnv;
    config.global.hide_env_diff = true;
  };

  home.packages = with pkgs.unstable; [
    sheldon
    starship
  ];
}
