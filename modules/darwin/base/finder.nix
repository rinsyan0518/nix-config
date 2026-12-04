{ ... }:
{
  system.defaults.finder = {
    AppleShowAllFiles = false;
    ShowPathbar = false;
    ShowStatusBar = false;
    _FXShowPosixPathInTitle = false;
    _FXSortFoldersFirst = true;
    FXEnableExtensionChangeWarning = false;
    FXRemoveOldTrashItems = false;
    # リスト表示
    FXPreferredViewStyle = "Nlsv";
    NewWindowTarget = "Home";
    # 検索の対象を「このMac」にする
    FXDefaultSearchScope = "SCev";

    ShowExternalHardDrivesOnDesktop = true;
    ShowRemovableMediaOnDesktop = true;
    ShowHardDrivesOnDesktop = false;
    ShowMountedServersOnDesktop = false;
  };

  # Finder の設定画面の「すべての拡張子を表示」は NSGlobalDomain に保存される
  system.defaults.NSGlobalDomain.AppleShowAllExtensions = true;

  system.defaults.desktopservices = {
    DSDontWriteNetworkStores = true;
    DSDontWriteUSBStores = true;
  };
}
