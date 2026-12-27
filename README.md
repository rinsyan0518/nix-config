# nix-config

nix-darwin と home-manager でマシンの環境を管理する設定。

個人用の設定です。設定は予告なく変更します。

- 設定ファイルの中身は別の dotfiles リポジトリにあり、ここではリンクを張るだけ。
- CLI ツールは Nix (`nixpkgs-unstable`)、GUI アプリは nix-darwin から Homebrew で入れる。
- macOS のシステム設定も管理する。

```
make switch   # 適用する
make update   # flake.lock と mise を更新してコミットする
```

## ドキュメント

- [docs/architecture.md](docs/architecture.md): 構成と拡張のしかた
- [docs/setup.md](docs/setup.md): 新しい Mac で使う
- [docs/maintenance.md](docs/maintenance.md): 更新、元に戻す、容量の片付け
- [docs/manual-settings.md](docs/manual-settings.md): 手で設定するもの (macOS)
- [docs/development.md](docs/development.md): このリポジトリで作業するとき

## ファイル構成

| 場所 | 中身 |
|---|---|
| `lib/` | 構成を組み立てる関数 (`mkDarwin`、`mkHome`) |
| `modules/darwin/` | `base`: macOS の設定と Homebrew の方針、`apps.nix`: 共通の GUI アプリ |
| `modules/home/` | 機能ごとの部品 (リンクとツール) と、その組み合わせ (`profiles/`) |
| `hosts/<構成名>/` | マシンごとの設定 |
| `templates/private/` | 公開しないマシンの構成のひな形 (`nix flake init -t`) |
| `pkgs/` | 自前のパッケージ定義 |
| `dev/` | コミット前の検査、mise の更新コマンド |
