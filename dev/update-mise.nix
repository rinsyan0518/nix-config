# 引数で版を指定すると、min_days を待たない
{ pkgs }:
let
  filter = pkgs.writeText "update-mise.jq" ''
    def parts: ltrimstr("v") | split(".") | map(tonumber);

    $current[0] as $old
    | [.] | flatten
    # 同じリポジトリで出している部品のリリースを除く
    | map(select(.tag_name | test("^v[0-9]+\\.[0-9]+\\.[0-9]+$")))
    | if $want == "" then
        map(select(
          (.draft or .prerelease | not)
          and (.published_at | fromdateiso8601) < now - ($min_days * 86400)
          and (.tag_name | parts) > ($old.version | parts)
        ))
      else . end
    | max_by(.tag_name | parts)
    | if . == null then $old
      else . as $release
        | $old
        | .version = ($release.tag_name | ltrimstr("v"))
        | .sources |= map_values(
            "mise-\($release.tag_name)-\(.platform).tar.gz" as $name
            | .sha256 = (
                first($release.assets[] | select(.name == $name) | .digest // "" | select(test("^sha256:[0-9a-f]{64}$")))
                // error("\($name) のハッシュが見つかりません")
                | ltrimstr("sha256:")
              )
          )
      end
  '';
in
pkgs.writeShellApplication {
  name = "update-mise";
  runtimeInputs = [
    pkgs.curl
    pkgs.git
    pkgs.jq
  ];
  text = ''
    cd "$(git rev-parse --show-toplevel)"

    file=pkgs/mise.json
    want="''${1:-}"
    # 出たばかりの版は避ける
    min_days=3

    url="https://api.github.com/repos/jdx/mise/releases"
    if [ -n "$want" ]; then
      url="$url/tags/v$want"
    else
      url="$url?per_page=50"
    fi

    old="$(jq -r .version "$file")"
    json="$(curl -fsSL "$url" | jq --arg want "$want" --argjson min_days "$min_days" --slurpfile current "$file" -f ${filter})"
    printf '%s\n' "$json" >"$file"
    new="$(jq -r .version "$file")"

    if git diff --quiet HEAD -- "$file"; then
      echo "mise: $old のまま"
    else
      git commit -m "mise: $old -> $new" -- "$file"
    fi
  '';
}
