## Nix

- `--print-build-logs --show-trace` を付けるのは、失敗したビルドや評価をデバッグするときだけ。それ以外では付けない。
- CI では、`nix develop` より `nix profile install --inputs-from . nixpkgs#<tool>`（または `.#<package>`）を好む — 完全な dev shell はセットアップが遅い。
- シンプルな flake は依存なしに保つ: 素の `outputs` にはフレームワークは要らない。per-system のボイラープレートが扱いきれなくなったら、`flake-parts` モジュールに手を伸ばす。`flake-utils` は決して使わない。
