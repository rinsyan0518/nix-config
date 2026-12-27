{ config, pkgs, ... }:
{
  imports = [ ./dotfiles.nix ];

  xdg.configFile."mise".source = config.lib.dotfiles.link "xdg_config/mise";
  home.packages = [ (pkgs.callPackage ../../pkgs/mise.nix { }) ];
}
