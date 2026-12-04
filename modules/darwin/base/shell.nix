# /etc/zshrc の既定の処理のうち、dotfiles の zsh 設定と重なるものを止める
{ ... }:
{
  programs.zsh.promptInit = "";
  # dotfiles 側で保存先を指定して compinit を呼んでいる
  programs.zsh.enableGlobalCompInit = false;
  programs.zsh.enableBashCompletion = false;

  # enableCompletion (既定でオン) は残す。Nix のツールの補完を fpath に足す処理を含む
}
