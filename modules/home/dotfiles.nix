# dotfiles の実ファイルへのリンクを作る道具 (config.lib.dotfiles.link)。リンクは各機能のモジュールが張る。
# 編集がすぐ反映されるよう /nix/store を経由しない。
# 既存のファイルを退避する設定 (backupFileExtension) は使わない。リンク先にファイルがあれば止まる。
# ~/.gitconfig (名前とメールアドレス、gh auth setup-git の書き込み先) は扱わない。
{ config, lib, ... }:
{
  options.dotfiles.dir = lib.mkOption {
    type = lib.types.str;
    description = "dotfiles リポジトリの場所 (ホームディレクトリからの相対パス)";
  };

  config.lib.dotfiles.link =
    path:
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/${config.dotfiles.dir}/${path}";
}
