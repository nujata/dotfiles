---
name: missing-tools
description: コマンドが見つからないとき、またはツールをグローバルにインストールせずに実行しなければならないときに。
---

この順序で試す:

1. `, <command>`（comma）。複数のパッケージがそのコマンドを提供する場合、その後に名前が挙げられたものを実行し、その旨を stderr に出す。それが間違っていたら、`, -p <command>` で一覧し、手順 3 を使う。
2. プロジェクト環境には `direnv exec . <command>`。
3. `nix run nixpkgs#<package> -- <args>`、またはシェルが必要な場合は `nix shell nixpkgs#<package> --command <command>`。

インタプリタが不足しているスクリプト: shebang を読み、`nix shell nixpkgs#<package> --command ./<script>` を実行する。

GitHub からの Nix 取得には `nix-github-rate-limit` スキルを使う。ツールをグローバルにインストールすることは決してしない。
