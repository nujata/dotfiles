# dotfiles

home-manager 構成。複数 PC で同じ CLI ツールと設定を再現するためのもの。
土台は ryoppippi/dotfiles から Mac アプリと自作アプリを除いた構成（2026-12-15 開始）。

## 新しい PC での再現手順

1. Nix を導入する（Determinate Systems インストーラ）
   ```
   curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
   ```
2. このリポジトリを clone する
3. hosts/ にその PC 用のファイルを追加し、flake.nix の homeConfigurations に登録する
4. 適用する（ユーザー名を環境変数から取るため --impure が必要）
   ```
   nix run home-manager/master -- switch --impure --flake .#wsl
   ```

## 管理範囲

- Nix 管理: 安定した CLI ツール群（home/common.nix）
- mise 管理: claude / agy / omp（更新が速い AI ツール）
- apt 管理: nicomesh ビルド系（Qt / CMake / Ninja / コンパイラ）
- 管理外: LazyVim 設定、Windows 側

## 更新

```
nix flake update
home-manager switch --impure --flake .#wsl
```

## ライセンス・出典

claude/skills/ の大半と agents/shared/ のフラグメントは [ryoppippi/dotfiles](https://github.com/ryoppippi/dotfiles)（MIT License, Copyright (c) 2022 Ryotaro "Justin" Kimura）由来です。
