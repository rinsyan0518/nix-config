# herdr は ~/.config/herdr にログなどを書くので、フォルダではなくファイルだけをリンクする
{ config, pkgs, ... }:
{
  imports = [ ./dotfiles.nix ];

  xdg.configFile."herdr/config.toml".source = config.lib.dotfiles.link "xdg_config/herdr/config.toml";
  home.packages = [ pkgs.unstable.herdr ];
}
