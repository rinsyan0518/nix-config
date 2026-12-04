# 修飾キー、キーボードの明るさ、ショートカットは手で設定する (docs/manual-settings.md)
{ ... }:
{
  system.defaults.NSGlobalDomain = {
    KeyRepeat = 2;
    InitialKeyRepeat = 15;
    # 長押しでアクセント記号の候補を出さない
    ApplePressAndHoldEnabled = false;
    # F1〜F12 をファンクションキーとして使う
    "com.apple.keyboard.fnState" = true;

    NSAutomaticSpellingCorrectionEnabled = true;
    NSAutomaticCapitalizationEnabled = true;
    NSAutomaticPeriodSubstitutionEnabled = true;
    NSAutomaticQuoteSubstitutionEnabled = true;
    NSAutomaticDashSubstitutionEnabled = true;
  };

  # ライブ変換をオフ。専用の項目がない。非公開の設定なので macOS の更新で効かなくなることがある
  system.defaults.CustomUserPreferences."com.apple.inputmethod.Kotoeri" = {
    JIMPrefLiveConversionKey = false;
  };
}
