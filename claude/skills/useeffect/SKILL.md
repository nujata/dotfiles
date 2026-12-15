---
name: useeffect
description: react.dev に照らして不要な `useEffect` を見つける。`useEffect` を含む React コードを書くとき、レビューするときに使う。
---

<!--
Example prompts:
  /useeffect scope=diff to main
  /useeffect fix=false
-->

引数: `scope`（既定: 現在の変更。例: "diff to main"、"PR #123"、"src/components/"）と `fix`（既定 `true`。`false` は変更の提案のみ）。

1. https://react.dev/learn/you-might-not-need-an-effect を読む
2. スコープ内で、状態を導出したり、イベントに応答したり、更新を連鎖させたり、親と同期したりするエフェクトをレビューし、ガイドが勧めるもので置き換える。
3. 修正を適用する。`fix=false` のときは提案する。

`useEffect` は外部システムと同期するためのエスケープハッチである。同期が必要なときは残す。コメントするのは、その理由が自明でなく、残さなければ将来の読者が取り除いてしまうかもしれない場合だけ。
