{ config, pkgs, ... }:
{
  imports = [ ./dotfiles.nix ];

  xdg.configFile."git".source = config.lib.dotfiles.link "xdg_config/git";

  home.packages = with pkgs.unstable; [
    git
    gh
    ghq
    delta
    difftastic
    hunk
    subversion
  ];
}
