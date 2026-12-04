{ ... }:
{
  # 異常終了をダイアログではなく通知で知らせる。専用の項目がない。非公開の設定
  system.defaults.CustomUserPreferences."com.apple.CrashReporter" = {
    UseUNC = 1;
  };
}
