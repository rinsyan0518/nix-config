# 更新、元に戻す、容量の片付け

## 更新

```
make update && make build && make switch
```

`make update` は `flake.lock` の更新をコミットまでする。

- `make build` が失敗したら `git reset --keep HEAD~1` で戻し、数日おいてやり直す (多くは unstable 側の一時的な問題)。
- Homebrew のアプリは適用時には更新しない (`brew upgrade` で更新する)。

### 土台の版を上げる (5月と11月)

`flake.nix` の `nixpkgs`、`nix-darwin`、`home-manager` の版をそろえて書き換え、上の手順で更新する。`stateVersion` は変えない。

## 元に戻す

```
darwin-rebuild --list-generations
sudo darwin-rebuild --rollback
```

前の世代にない macOS の設定項目と、Homebrew で入れたアプリは戻らない。確実に戻すなら、リポジトリを `git revert` して `make switch` する。

## 容量の片付け

Determinate Nix が自動で GC するので、定期実行は足さない ([公式の推奨](https://docs.determinate.systems/determinate-nix/best-practices/))。
古い世代は GC されないので、ときどき消す。

```
sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations 30d
```
