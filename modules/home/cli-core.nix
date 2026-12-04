# コンテナを含め、どこでも使う CLI ツール
{ lib, pkgs, ... }:
{
  home.packages =
    with pkgs.unstable;
    [
      bat
      eza
      fd
      fzf
      ripgrep
      zoxide
      tree
      rlwrap
      btop
      jq
      jnv
      yq-go # Homebrew の yq と同じもの。nixpkgs の yq は Python 製の別物
      nkf
    ]
    # g 付きの名前で入れる。coreutils だと macOS の ls などを置き換えてしまう
    ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
      pkgs.unstable.coreutils-prefixed
    ];
}
