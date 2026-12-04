# nix-config を使う、公開しないマシンの構成。
# 使い方: nix flake init -t github:rinsyan0518/nix-config#private
#   適用: sudo nix run .#darwin-rebuild -- switch --flake .#<構成名>  (Mac)
#         nix run .#home-manager -- switch --flake .#<構成名>         (Linux)
#   更新: nix flake update nix-config
#   Git リポジトリの中では、新しいファイルは git add してから評価する
{
  inputs.nix-config.url = "github:rinsyan0518/nix-config";

  outputs =
    { self, nix-config, ... }:
    let
      inherit (nix-config.lib) mkDarwin mkHome;

      # 書き換えるのはここだけ。マシンごとに違うなら、各構成で直接書く
      username = "CHANGE_ME";
      dotfilesDir = "CHANGE_ME"; # ホームディレクトリからの相対パス

      common = {
        dotfiles.dir = dotfilesDir;
      };
    in
    {
      inherit (nix-config) packages;

      darwinConfigurations.my-mac = mkDarwin {
        inherit username;
        rev = self.rev or self.dirtyRev or null;
        # 共通のアプリが要らなければ darwinModules.base だけにする
        modules = [
          nix-config.darwinModules.default
          ./hosts/my-mac/default.nix
        ];
        homeModules = [
          nix-config.homeModules.workstation
          common
          ./hosts/my-mac/home.nix
        ];
      };

      homeConfigurations.my-linux = mkHome {
        inherit username;
        system = "x86_64-linux";
        modules = [
          nix-config.homeModules.workstation
          common
          ./hosts/my-linux.nix
        ];
      };
    };
}
