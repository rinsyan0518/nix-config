# 新しい Mac で使う

1. [Homebrew](https://brew.sh) と [Determinate Nix](https://docs.determinate.systems/) をインストールする。
2. App Store にサインインする (`masApps` に必要)。
3. dotfiles を、そのマシンの構成の `dotfiles.dir` (ホームディレクトリからの相対パス) に clone する。
   - `~/.gitconfig` は dotfiles の手順で作る。
4. このリポジトリで `make bootstrap HOST=<構成名>` を実行する。
   - リンク先にファイルがあると止まる。リンクなら外してやり直す (末尾に `/` を付けずに `rm`)。
5. [手で設定するもの](manual-settings.md) を設定し、ログインし直す。

2回目からは `make switch HOST=<構成名>` (`personal-mac` なら `HOST` は省略できる)。
