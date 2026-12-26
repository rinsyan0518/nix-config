# 本体は Homebrew の cask (rex-app) で入れる。
# init.lua から同じフォルダの Lua ファイルを require できるので、フォルダごとリンクする
{ config, ... }:
{
  imports = [ ./dotfiles.nix ];

  xdg.configFile."rex".source = config.lib.dotfiles.link "xdg_config/rex";
}
