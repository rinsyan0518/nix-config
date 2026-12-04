{ config, pkgs, ... }:
{
  imports = [ ./dotfiles.nix ];

  xdg.configFile."tmux".source = config.lib.dotfiles.link "xdg_config/tmux";
  home.packages = [ pkgs.unstable.tmux ];
}
