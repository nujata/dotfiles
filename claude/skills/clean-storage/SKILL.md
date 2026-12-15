---
name: clean-storage
description: パッケージ、Xcode、ブラウザのキャッシュを消し、終わった git ワークツリーを取り除き、Nix のガベージコレクションを確認して、ディスク容量を空ける。ユーザーがストレージやディスク容量を空けること、キャッシュやワークツリーの掃除を求めたときに使う。
model: haiku
context: fork
---

# ストレージのクリーンアップ

前後に `df -h /` を記録する。以下はすべて確認せずに実行し、インストールされていないツールは飛ばし、空いた容量と、失敗したもの・残したものを報告する。

## キャッシュ

- `uv cache clean`
- `bun pm cache rm`
- `npm cache clean --force`
- 存在する `~/.local/share/pnpm/store` と `~/Library/pnpm/store` のそれぞれに `pnpm store prune --store-dir <dir>`、その後 `~/Library/Caches/pnpm` を削除する
- `brew cleanup --prune=all -s`
- `xcrun simctl delete unavailable`
- 削除する: `~/.cargo/registry/cache`、`~/.cargo/registry/src`、`~/.cargo/git/checkouts`、`~/Library/Caches/go-build`、`~/Library/Developer/Xcode/DerivedData`、`~/Library/Developer/Xcode/iOS DeviceSupport`、`~/Library/Developer/CoreSimulator/Caches`、`~/Library/Caches/com.apple.dt.Xcode`、`~/Library/Caches/ms-playwright`

## ワークツリー

このスキルのディレクトリから `scripts/clean-worktrees.nu` を実行する。スクリプトが残すワークツリーはすべて残す。

## Nix

ガベージコレクションには root が必要なので、`nh-clean` launch デーモンに任せる。`/var/db/nh-clean.stamp` が無いか 2 日より古い場合は、`/var/log/nh-clean.log` の最後のエラーを報告し、`! sudo nh clean all --keep-since 7d --keep 3 --optimise` を提案する。ただし `pgrep -f 'nh clean'` で既に実行中と分かる場合は除く。

## 境界

- 他のものは確認なしに決して削除しない: `~/.cache/.bun`（Bun のキャッシュではなくインストール本体）、シミュレータデバイス、Xcode アーカイブ、ブラウザプロファイル。
- さらに空けるには、`dust` で測って先に確認する。
