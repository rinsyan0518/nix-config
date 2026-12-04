{ ... }:
{
  homebrew.casks = [
    "1password"
    "1password-cli"
    "visual-studio-code"
    "jetbrains-toolbox"
    "google-chrome"
    # "google-chrome-canary"
    "firefox"
    # "firefox-developer-edition"
    "vlc"
    "discord"
    "raycast"
    "obsidian"
    "nordvpn"
    "logi-options+"
    "balenaetcher"
    "unity-hub"
    "dotnet-sdk"
  ];

  # mas は nix-darwin が用意するので入れなくてよい。一覧から消してもアンインストールされない
  homebrew.masApps = {
    "Slack" = 803453959;
    "Pages" = 409201541;
    "Numbers" = 409203825;
    "Keynote" = 409183694;
    "LINE" = 539883307;
    "Kindle" = 302584613;
    "Sequel Ace" = 1518036000;
  };
}
