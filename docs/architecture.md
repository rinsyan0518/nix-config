# 構成と拡張のしかた

## 全体の形

```
flake.nix
├─ lib                 mkDarwin (nix-darwin + home-manager)、mkHome (home-manager 単独)
├─ overlays.default    pkgs.unstable
├─ darwinModules       base (macOS の設定、Homebrew の方針)、apps (共通の GUI アプリ)
├─ homeModules         機能ごとの部品 → profiles (base、workstation)
├─ darwinConfigurations / checks / packages / templates
└─ hosts/<構成名>/     マシンごとの設定

公開しないリポジトリ (templates/private から作る)
└─ nix-config を入力にして、lib・darwinModules・homeModules で自分のマシンを組む
```

- `mkDarwin` は home-manager を nix-darwin のモジュールとして組み込み、`homeModules` 引数で渡した部品をそのユーザーに読み込ませる。
- `mkHome` は NixOS 以外の Linux とコンテナ用。
- overlay、`primaryUser`、ホームの場所はこの2つが設定するので、ホスト側には書かない。

## どこに何を書くか

| 書くもの | 場所 |
|---|---|
| macOS の設定 (`system.defaults` など) | `modules/darwin/base/` |
| どの Mac でも使う GUI アプリ、Homebrew の formula | `modules/darwin/apps.nix` |
| dotfiles へのリンクと、それを使うツール | `modules/home/<機能>.nix` (リンクとツールは同じファイル) |
| 機能を持たない CLI ツール | どこでも使う → `cli-core.nix`、普段使いのマシンだけ → `cli-extra.nix` |
| 機能の組み合わせ | `modules/home/profiles/` (`base` はコンテナにも使う最小、`workstation` は普段使い) |
| マシンだけのもの、`stateVersion`、`dotfiles.dir` | `hosts/<構成名>/` |

- ツールは `pkgs.unstable` から入れる。土台 (nixpkgs、nix-darwin、home-manager) は安定版で、3つの版をそろえる。
- 例外: nixpkgs の更新が遅くて困るものだけ、公式のビルド済みバイナリを `pkgs/<名前>.nix` で入れる。
- `pkgs.unstable` には nixpkgs の設定 (`allowUnfree` など) が効かない。unfree のものが必要になったら overlay を直す。
- home の部品に `nixpkgs.config` / `nixpkgs.overlays` を書かない。`mkDarwin` (`useGlobalPkgs`) では評価が止まる。
- `darwinModules.apps` は `homebrew.enable` を持たないので、`base` と一緒に使う。
- OS で違うものは、部品の中で `pkgs.stdenv.hostPlatform.isDarwin` / `isLinux` で分ける。
- Linux の GUI アプリと GPU に関わるものは、ドライバと版をそろえるため stable の `pkgs` から入れる予定 (未実装)。

## 拡張のしかた

### 機能を足す

1. `modules/home/<機能>.nix` を作る。リンクを張るなら `imports = [ ./dotfiles.nix ];` を書き、`config.lib.dotfiles.link "<dotfiles 内のパス>"` で張る (部品を単体でも使えるように)。
2. `flake.nix` の `homeModules` に足す。
3. 使う組み合わせ (`profiles/`) に入れる。

### Mac を足す

- 公開してよいマシン: `hosts/<構成名>/default.nix` (`system.stateVersion`) と `home.nix` (`home.stateVersion`、`dotfiles.dir`) を作り、`flake.nix` に `mkDarwin` で足す。`checks` にも足す。
- 公開しないマシン: 非公開のリポジトリに同じ形で書く。

### Linux を足す (未実装)

`hosts/<構成名>.nix` を作り、`flake.nix` の `homeConfigurations` に `mkHome` で足す。構成名には実際のホスト名を使わない。
最初の1台を足すときに、GPU (`targets.genericLinux`)、フォント、home-manager が生成するファイルの扱いを決める。

### コンテナで使う (未実装)

`mkHome` に `homeModules.base` を渡す。`homeDirectory` はイメージに合わせて指定する。

### 公開しないリポジトリを作る

```
nix flake init -t github:rinsyan0518/nix-config#private
```

更新は `nix flake update nix-config` だけで、nixpkgs などの版は nix-config の `flake.lock` にそろう。

## 公開している約束ごと

公開しないリポジトリが使うので、変えるとそちらが壊れる。

- `lib.mkDarwin` の引数: `username`、`system` (既定 `aarch64-darwin`)、`rev`、`modules`、`homeModules`
- `lib.mkHome` の引数: `username`、`system`、`homeDirectory`、`modules`
- `darwinModules` と `homeModules` の名前
- `overlays.default` が `pkgs.unstable` を足すこと
- `packages.<system>.darwin-rebuild` と `home-manager`
- home の設定項目 `dotfiles.dir` と `config.lib.dotfiles.link`
- `templates.private`

`checks` の `personal-mac` (Mac) と `home-example` (Linux、`workstation`) で、壊れていないかを確かめる。
Mac での `nix flake check` は Mac の検査しか見ないので、Linux 側は次のコマンドで評価だけ確かめる (ビルドは Linux か CI で)。

```
nix eval .#checks.x86_64-linux.home-example.drvPath
nix eval .#checks.aarch64-linux.home-example.drvPath
```

## 決めたこと、決めていないこと

- 素の flake と関数にした。flake-parts と dendritic パターンは、部品の種類が darwin と home の2つしかない今は利点が小さいので見送った。NixOS を足すなどで種類が3つ以上になり、機能をまたぐ部品が増えたら再検討する。
- ユーザーごとの層 (`users/`) は作らない。Nix 側に個人の属性がなく、ユーザー名と `dotfiles.dir` はホストが渡す。
- 未定: Linux の GPU、フォント、home-manager が生成するファイルの扱い。macOS のフォントは Homebrew のままにする (home-manager で入れると `~/Library/Fonts` にコピーされるため)。
