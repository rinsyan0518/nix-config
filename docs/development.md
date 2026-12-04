# このリポジトリで作業するとき

## コミットのメールアドレス

公開するので、このリポジトリでは GitHub の noreply アドレスを使う (検査で止まる)。

```
git config user.email "<ID>+<ユーザー名>@users.noreply.github.com"
```

アドレスは GitHub の Settings → Emails に表示される。

## 開発環境とコミット前の検査

direnv で開発環境に入ると、`dev/git-hooks.nix` の検査が Git のフックとして登録される (初回は `direnv allow`)。

| 検査 | 内容 |
|---|---|
| gitleaks | 秘密らしいもの |
| ホームディレクトリの絶対パスがない | `/Users/<名前>`、`/home/<名前>` |
| メールアドレスが noreply | 作者とコミッター |
| nixfmt | 書式 |

`pre-commit run --all-files` で全ファイルに検査をかけられるが、gitleaks はステージした差分しか見ず、noreply はコミット時にしか動かない。
履歴全体の秘密は `gitleaks git --redact` で調べる。
