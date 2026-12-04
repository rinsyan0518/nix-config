{ pkgs, ... }:
{
  home.stateVersion = "26.11";
  dotfiles.dir = "CHANGE_ME";

  home.packages = with pkgs.unstable; [ ];
}
