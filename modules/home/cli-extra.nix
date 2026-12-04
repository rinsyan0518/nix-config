# 普段使いのマシンだけで使う CLI ツール (コンテナには入れない)
{ pkgs, ... }:
{
  home.packages = with pkgs.unstable; [
    cloc
    glow
    navi
    pastel
    tealdeer
    vivid
    ffmpeg
    imagemagick
    cfonts
    fastfetch
  ];
}
