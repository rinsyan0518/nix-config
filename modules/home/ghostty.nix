# 本体は macOS では Homebrew の cask で入れる (nixpkgs の ghostty は Linux 専用)
{ config, ... }:
{
  imports = [ ./dotfiles.nix ];

  xdg.configFile."ghostty".source = config.lib.dotfiles.link "xdg_config/ghostty";
}
