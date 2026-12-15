---
name: nushell
description: イディオマティックな Nushell。ここでは新規スクリプトの既定言語。Nushell を書くとき、レビューするときに使う。
---

# Nushell

Nushell は、たまたまシェルでもある、構造化データに対する関数型言語である。レコードとテーブルの変換のパイプラインを書き、構文だけが違う bash は書かない: データは端から端まで構造化されたままなので、macOS と Linux の両方のために `jq`、`sed`、`awk`、`date` を入れたり二度書いたりする必要がない。

## 書く前と書いた後

1. まずそのトピックのドキュメントを読む。ここから始める。サイドバーからすべての book ページ、`/commands/`、`/cookbook/`、`/lang-guide/` に届く:
   - https://www.nushell.sh/book/thinking_in_nu.html
   - https://www.nushell.sh/book/nushell_map_functional.html
   - https://www.nushell.sh/book/coming_to_nu.html
   - https://www.nushell.sh/book/style_guide.html
2. すべての構成要素を、インストールされているバージョンに対して検証する — Nushell はマイナーリリース間でコマンドの改名や破壊的変更を行うので、記憶では足りない: `nu --version`、`nu -c '<snippet>'`、`nu -c 'help <command>'`、`nu --ide-check 10 <file>`。
3. `nufmt <file>` で整形する（確認は `--dry-run`）。

## スタイル

関数型に書く。レビューでは、次は bash の習慣の兆候である:

- `reduce`、`each`、`where`、`group-by`、`zip`、`generate` で表現できる場所での、アキュムレータとしての `mut` と `for`。
- レコードではなくテキストをステップ間で渡すこと。境界で一度だけシリアライズし、外部の出力は即座にパースする（`from json`）。
- 値の形に対する入れ子の `if` チェーン。`match` の代わりに。
- `^jq`、`^sed`、`^awk`、`^date` へのシェルアウトや、組み込みフィルターの再実装。

スクリプトには `def main` を与え、コマンドのシグネチャに型を付け、時刻は文字列ではなく `datetime` と `duration` のまま保ち、センチネル値ではなく `error make` で失敗させる。外部の境界が UTC を要求する場合は、`date to-timezone UTC` で明示的に変換する。

## このリポジトリでは

- CI ステップは、`hustcer/setup-nu` と明示的にピン留めした `version:` で `shell: nu {0}` を使う。`.github/workflows/_update-flake-reusable.yaml` を参照。
- スタンドアロンのスクリプトは利用側の隣に置く。例: `nix/packages/git-wtpr/git-wtpr.nu`。
- `nu` と `nufmt` は対話用 PATH には無い。`missing-tools` スキルを使う。
