---
name: react-server-components
description: React Server/Client Component の境界をチェックする。RSC コードや `'use client'` の配置を書くとき、レビューするときに使う。
---

<!--
Example prompts:
  /react-server-components scope=src/app/
  /react-server-components fix=false
-->

引数: `scope`（既定: 現在の変更。例: "diff to main"、"PR #123"、"src/app/"）と `fix`（既定 `true`。`false` は変更の提案のみ）。

1. https://react.dev/reference/rsc/server-components と https://nextjs.org/docs/app/building-your-application/rendering/composition-patterns を読む
2. スコープ内で、境界の置き間違いをレビューする: インタラクティブさに必要な位置より高い `'use client'`、クライアントコンポーネントに引き込まれたサーバー専用の作業、境界を越えて React がシリアライズできない props。`use server` と印された Server Functions は、無効な関数 props ではなく、サポートされた参照である: https://react.dev/reference/rsc/use-server
3. 修正を適用する。`fix=false` のときは提案する。
