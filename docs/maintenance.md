# 更新、元に戻す、容量の片付け

## 更新

```
make update && make build && make switch
```

`make update` は `flake.lock` と mise の更新を、別々にコミットまでする。

- `make build` が失敗したら、原因のほうのコミットを `git revert` で戻し、数日おいてやり直す (多くは unstable 側の一時的な問題)。
- Homebrew のアプリは適用時には更新しない (`brew upgrade` で更新する)。

### mise

`make update` は、公開から3日以上たった版の中で一番新しいものに上げる。急ぎの修正は、版を指定して待たずに上げる。

```
make update-mise VERSION=2026.12.20 && make build && make switch
```

配布元の証明は確かめていない。確かめるなら `gh attestation verify <ダウンロードした .tar.gz> --repo jdx/mise`。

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
