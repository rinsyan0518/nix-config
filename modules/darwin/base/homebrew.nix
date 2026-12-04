# 入れるアプリは ../apps.nix と hosts/ に書く。
# dotfiles の Brewfile は、Nix をやめたときのために残す (アプリを足すときは Brewfile ではなくこちらに書く)。
{ ... }:
{
  homebrew = {
    enable = true;

    # 既定値と同じだが、Homebrew と併用中なので明示する
    onActivation = {
      cleanup = "none";
      autoUpdate = false;
      upgrade = false;
    };
  };
}
