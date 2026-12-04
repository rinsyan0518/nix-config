# リモートログインは使わないので、nix-darwin が既定で作るホスト鍵と設定ファイルを止める
{ ... }:
{
  services.openssh.hostKeys = [ ];

  # 中身が空でも置かれる
  environment.etc."ssh/sshd_config.d/100-nix-darwin.conf".enable = false;
  environment.etc."ssh/ssh_config.d/100-nix-darwin.conf".enable = false;
  environment.etc."ssh/sshd_config.d/101-authorized-keys.conf".enable = false;
}
