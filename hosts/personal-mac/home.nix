{ pkgs, ... }:
{
  home.stateVersion = "26.11";
  dotfiles.dir = "src/github.com/rinsyan0518/dotfiles";

  home.packages = with pkgs.unstable; [
    d2
    exiftool
    gitleaks
    herdr
    pandoc
    python3Packages.weasyprint
  ];
}
