# 中身は1行ずつにして、実行するコマンドが見えるようにする
HOST ?= personal-mac

# 引数なしの make で bootstrap (sudo) が動かないようにする
.DEFAULT_GOAL := build

.PHONY: bootstrap build switch update

# darwin-rebuild がまだないとき
bootstrap:
	sudo nix run .#darwin-rebuild -- switch --flake .#$(HOST)

build:
	darwin-rebuild build --flake .#$(HOST)

switch:
	sudo darwin-rebuild switch --flake .#$(HOST)

update:
	nix flake update
