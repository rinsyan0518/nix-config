{ pkgs }:
let
  checkEmail = pkgs.writeShellScript "check-noreply-email" ''
    set -eu
    status=0
    for ident in GIT_AUTHOR_IDENT GIT_COMMITTER_IDENT; do
      email="$(git var "$ident" | sed -E 's/.*<([^>]*)>.*/\1/')"
      case "$email" in
        *@users.noreply.github.com) ;;
        *)
          echo "$ident のメールアドレスが GitHub の noreply アドレスではありません。" >&2
          echo "git config user.email で noreply アドレスを設定してください。" >&2
          status=1
          ;;
      esac
    done
    exit "$status"
  '';

  checkHomePath = pkgs.writeShellScript "check-home-path" ''
    set -u
    # "/Users/''${username}" のような組み立て、"/Users/<名前>" のような説明、modules/home/ のような相対パスは対象外
    if ${pkgs.gnugrep}/bin/grep -nHE '(^|[^A-Za-z0-9._-])/(Users|home)/[A-Za-z0-9._-]+' -- "$@"; then
      echo "ホームディレクトリの絶対パスが含まれています。" >&2
      exit 1
    fi
    exit 0
  '';
in
{
  gitleaks.enable = true;

  no-home-path = {
    enable = true;
    name = "ホームディレクトリの絶対パスがない";
    entry = "${checkHomePath}";
    types = [ "text" ];
  };

  # nix flake check は pre-commit の段階を仮のアドレスで動かすので、commit-msg の段階で確かめる
  noreply-email = {
    enable = true;
    name = "メールアドレスが noreply";
    entry = "${checkEmail}";
    pass_filenames = false;
    always_run = true;
    stages = [ "commit-msg" ];
  };

  nixfmt.enable = true;
}
