# Dock に並べるアプリ (persistent-apps) は手で管理する
{ ... }:
{
  system.defaults.dock = {
    autohide = true;
    tilesize = 64;
    orientation = "left";
    show-recents = false;

    # 操作スペースを使用状況で並べ替えない
    mru-spaces = false;

    # ホットコーナーは4隅とも無効 (1: 無効。0 は型で受け付けない)
    wvous-tl-corner = 1;
    wvous-tr-corner = 1;
    wvous-bl-corner = 1;
    wvous-br-corner = 1;
  };
}
