# nixpkgs の mise は更新が遅れがちなので、公式のビルド済みバイナリを使う
{
  lib,
  stdenvNoCC,
  fetchurl,
  installShellFiles,
}:
let
  # Linux は patchelf がいらない musl 版を使う
  inherit (lib.importJSON ./mise.json) version sources;

  inherit (stdenvNoCC.hostPlatform) system;
  source = sources.${system} or (throw "mise: ${system} には対応していません");
in
stdenvNoCC.mkDerivation {
  pname = "mise";
  inherit version;

  src = fetchurl {
    url = "https://github.com/jdx/mise/releases/download/v${version}/mise-v${version}-${source.platform}.tar.gz";
    inherit (source) sha256;
  };

  nativeBuildInputs = [ installShellFiles ];

  dontConfigure = true;
  dontBuild = true;
  # バイナリを書き換えると macOS の署名が壊れる
  dontStrip = true;

  # share/fish の自動 activate は、nixpkgs の mise に合わせて入れない
  installPhase = ''
    runHook preInstall

    install -Dm755 bin/mise $out/bin/mise
    installManPage man/man1/mise.1
    install -Dm644 /dev/null $out/lib/mise/.disable-self-update

    runHook postInstall
  '';

  # 配布物に補完が入っていない
  postInstall = ''
    export HOME="$(mktemp -d)"
    for shell in bash fish zsh; do
      $out/bin/mise completion $shell > mise.$shell
    done
    installShellCompletion --cmd mise --bash mise.bash --fish mise.fish --zsh mise.zsh
  '';

  meta = {
    description = "Front-end to your dev env";
    homepage = "https://mise.jdx.dev";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = lib.attrNames sources;
    mainProgram = "mise";
  };
}
