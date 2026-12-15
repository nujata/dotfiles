---
name: create-pr
description: ブランチを作り、コミットし、push して、プルリクエスト（単体またはスタック）を開く。ユーザーが求めた場合も、タスクが必要とする場合も、PR を開く前に必ず使う。
---

# PR を作る

PR はレビュー可能な 1 つの責務で、コミットは複数入ってよい。独立した作業は別々の PR に分け、依存する作業だけをスタックにする。

## ワークフロー

1. `git status --short`、`git branch --show-current`、`git diff --stat` を読み、このブランチの PR が既にあるか確認する（`gh pr view`）。ユーザーが指定したブランチで作業し、必要に応じて作成・切り替えする。指定が無く `main` にいる場合は `feature/`、`fix/`、`chore/` のブランチを作る。
2. 無関係な変更、一時ファイル、シークレット、デバッグ用の編集は除き、`commit` スキルでコミットする。
3. タイトル: リポジトリの慣習に従う（最近マージされた PR を確認する。既定は Conventional Commit の type）。変更の仕組みではなく、なぜその変更が重要かを述べる:
   - ❌ `perf(server): negotiate permessage-deflate on the websocket`
   - ✅ `perf(server): cut websocket frame size by 70%+ with gzipping`
4. 本文は、`leaving-pr-comments` スキルの帰属注記 `🤖 **<model> opened this on behalf of <user>**` で始める。そちらのスキルの「PR の説明文は除外」という扱いはここでは適用しない。ユーザーが本文をそのまま渡した場合だけ省略する。
   続けて、変更の規模に応じて: ユーザーから見た問題、次に根本原因とこの修正が効く理由を書く。編集内容の列挙から始めない。テストのセクションは、実際に実行したテストについてだけ付ける。複数行の本文は `--body-file -` で渡す。
5. 見た目に関わる変更では、`gh pr create --attach` で実際のスクリーンショットや短い動画を添付する（`gh pr create --help` を参照）。メディアを捏造しない。
6. 公開する:
   - 通常の PR: `git push -u origin <branch>` し、`gh pr create --base <target-branch>` で、指定されたターゲット、無ければリポジトリの既定を base にする。レビューボットが動くよう、ドラフトではなくレビュー可能な状態で開く。GraphQL のレート制限に当たったら、`gh api repos/<owner>/<repo>/pulls -f title=... -f head=... -f base=... -F body=@<file>` を使う。
   - スタック PR（求められた場合、またはブランチが既にスタックになっている場合）: `gh-stack` スキルを使い、親子の祖先関係を確認して、すべての PR の URL を下から上の順に報告する。
7. PR の URL を報告する。チェックとレビュー結果を確認するまでは「準備完了」と言わない。それらを見守るには `babysit-pr` スキルを使う。
