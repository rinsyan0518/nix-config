# どの Mac でも使うアプリ。マシンごとのものは hosts/ に書く
{ ... }:
{
  homebrew = {
    # mise のビルドが使う。Nix で入れた部品は Nix の外のビルドから見つけにくいので、Homebrew に置く
    brews = [
      "libyaml"
      "pkg-config"
    ];

    casks = [
      "font-sauce-code-pro-nerd-font"
      "font-source-code-pro"
      "ghostty"
      "deepl"
      "claude"
      "claude-code"
    ];
  };
}
