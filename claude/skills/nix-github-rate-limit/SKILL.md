---
name: nix-github-rate-limit
description: Nix での GitHub レート制限を避け、回復する。Nix や comma のコマンドが GitHub から取得するとき、レート制限に当たったときに使う。
---

コマンドの前に `gh-nix` を付ける。認証済みの `gh` からトークンを読み、コマンドの中にトークンを入れない:

```sh
gh-nix nix flake update
gh-nix nix run .#switch
gh-nix nix run nixpkgs#<package> -- <args>
gh-nix , <command>
```

`command -v gh-nix` で何も見つからない場合は、実行時に既存のソースからトークンを渡す:

```sh
NIX_CONFIG="access-tokens = github.com=$(gh auth token)" nix <command>
```

`$GITHUB_TOKEN` と `$(ghtkn get)` も同じように使える。`gh auth login` を求めるのは、選んだソースが `gh` の認証を必要とし、それが不足している場合だけ。
