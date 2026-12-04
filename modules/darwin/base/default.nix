# system.defaults.* に共通の注意:
# - 項目を消しても元の値には戻らない (手で設定し直す)。
# - 反映にはアプリの再起動 (killall Finder など) かログインし直しが必要なことがある (自動で再起動するのは Dock だけ)。
{ ... }:
{
  imports = [
    ./dock.nix
    ./keyboard.nix
    ./trackpad.nix
    ./finder.nix
    ./misc.nix
    ./homebrew.nix
    ./shell.nix
    ./ssh.nix
  ];

  # Nix 本体は Determinate Nix が管理する
  nix.enable = false;
}
