# 公開しないマシンの構成 (別リポジトリ) からも使う。引数を変えると利用側が壊れるので注意
{ inputs }:
let
  inherit (inputs)
    self
    nixpkgs
    nix-darwin
    home-manager
    ;
in
{
  # NixOS 以外の Linux やコンテナ用 (home-manager を単独で使う)
  mkHome =
    {
      username,
      system,
      homeDirectory ? "/home/${username}",
      modules ? [ ],
    }:
    home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ self.overlays.default ];
      };
      modules = [ { home = { inherit username homeDirectory; }; } ] ++ modules;
    };

  mkDarwin =
    {
      username,
      system ? "aarch64-darwin",
      rev ? null,
      modules ? [ ],
      homeModules ? [ ],
    }:
    nix-darwin.lib.darwinSystem {
      modules = [
        home-manager.darwinModules.home-manager
        {
          nixpkgs.hostPlatform = system;
          nixpkgs.overlays = [ self.overlays.default ];
          system.primaryUser = username;
          system.configurationRevision = rev;
          users.users.${username}.home = "/Users/${username}";
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.${username}.imports = homeModules;
          };
        }
      ]
      ++ modules;
    };
}
