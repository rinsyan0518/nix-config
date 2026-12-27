{
  description = "nix-darwin と home-manager でマシンの環境を管理する設定";

  inputs = {
    # 土台の3つ (nixpkgs、nix-darwin、home-manager) は版をそろえる。違うと nix-darwin が評価で止まる
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # CLI ツール用 (pkgs.unstable)
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    git-hooks.url = "github:cachix/git-hooks.nix";
    git-hooks.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-unstable,
      nix-darwin,
      home-manager,
      git-hooks,
      ...
    }:
    let
      myLib = import ./lib { inherit inputs; };
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
        "aarch64-linux"
      ];
      forEachSystem = nixpkgs.lib.genAttrs systems;
    in
    {
      checks = forEachSystem (
        system:
        {
          pre-commit-check = git-hooks.lib.${system}.run {
            src = ./.;
            hooks = import ./dev/git-hooks.nix { pkgs = nixpkgs.legacyPackages.${system}; };
          };
        }
        // nixpkgs.lib.optionalAttrs (system == "aarch64-darwin") {
          personal-mac = self.darwinConfigurations.personal-mac.system;
        }
        # Linux のマシンを足すまで、mkHome と homeModules が壊れていないかをこの例で確かめる (ひな形と同じ workstation)
        // nixpkgs.lib.optionalAttrs (nixpkgs.lib.hasSuffix "linux" system) {
          home-example =
            (myLib.mkHome {
              inherit system;
              username = "example";
              modules = [
                self.homeModules.workstation
                {
                  home.stateVersion = "26.11";
                  dotfiles.dir = "dotfiles";
                }
              ];
            }).activationPackage;
        }
      );

      devShells = forEachSystem (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          check = self.checks.${system}.pre-commit-check;
        in
        {
          default = pkgs.mkShellNoCC {
            packages = check.enabledPackages;
            # Claude Code のサンドボックスは ~/.cache に書けないので、prek のキャッシュをリポジトリ内に置く。
            # フックの登録 (check.shellHook) より前に設定する
            shellHook = ''
              export PREK_HOME="$(${pkgs.git}/bin/git rev-parse --show-toplevel)/.direnv/prek"
            ''
            + check.shellHook;
          };
        }
      );

      lib = myLib;

      overlays.default = final: prev: {
        unstable = nixpkgs-unstable.legacyPackages.${prev.stdenv.hostPlatform.system};
      };

      # base: macOS の設定と Homebrew の方針、apps: どの Mac でも使うアプリ (homebrew.enable が base にあるので base と一緒に使う)
      darwinModules = {
        base = ./modules/darwin/base;
        apps = ./modules/darwin/apps.nix;
        default.imports = [
          ./modules/darwin/base
          ./modules/darwin/apps.nix
        ];
      };

      # 機能ごとの部品と、その組み合わせ (base: コンテナにも使う最小、workstation: 普段使い)
      homeModules = {
        dotfiles = ./modules/home/dotfiles.nix;
        shell = ./modules/home/shell.nix;
        editor = ./modules/home/editor.nix;
        git = ./modules/home/git.nix;
        tmux = ./modules/home/tmux.nix;
        mise = ./modules/home/mise.nix;
        ghostty = ./modules/home/ghostty.nix;
        herdr = ./modules/home/herdr.nix;
        cli-core = ./modules/home/cli-core.nix;
        cli-extra = ./modules/home/cli-extra.nix;
        base = ./modules/home/profiles/base.nix;
        workstation = ./modules/home/profiles/workstation.nix;
      };

      # 最初の適用用。flake.lock と同じ版の darwin-rebuild / home-manager を使う
      packages = forEachSystem (
        system:
        {
          inherit (home-manager.packages.${system}) home-manager;
          # make update が使う
          update-mise = import ./dev/update-mise.nix { pkgs = nixpkgs.legacyPackages.${system}; };
        }
        // nixpkgs.lib.optionalAttrs (system == "aarch64-darwin") {
          inherit (nix-darwin.packages.${system}) darwin-rebuild;
        }
      );

      templates.private = {
        path = ./templates/private;
        description = "nix-config を使う、公開しないマシンの構成";
      };

      darwinConfigurations.personal-mac = myLib.mkDarwin {
        username = "rinsyan0518";
        rev = self.rev or self.dirtyRev or null;
        modules = [
          self.darwinModules.default
          ./hosts/personal-mac
        ];
        homeModules = [
          self.homeModules.workstation
          ./hosts/personal-mac/home.nix
        ];
      };
    };
}
