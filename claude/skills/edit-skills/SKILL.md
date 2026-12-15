---
name: edit-skills
description: このリポジトリにおけるエージェント指示とスキルの規約。ユーザーがスキルやエージェント指示の追加、編集、監査を求めたときに使う。
---

# エージェント指示

グローバル指示と、すべてのスキルの name と description は、すべてのセッションに読み込まれる。スキルの本文は選ばれたときにだけ読み込まれる。すべての行がそのコストに見合わなければならない。

## 原則

- 規則の列挙ではなく、意図と判断を書く。狭いミクロな規則は字面どおり守られて端で破られる。述べられた目的は一般化する。悪い結果が 1 回あったからと規則を足す前に、その原因を探す: 文脈の不足、誤解を招く指示、ツールの不足。
- 散文よりツールを優先する。lint、hook、formatter、スクリプトで強制できる規則はそちらに置き、その文は消す。
- 事実の置き場は 1 か所だけ。他のスキルはコピーせず名前でリンクし、グローバル指示をスキルに再掲しない。
- 真実の情報源（ドキュメントの URL、`<tool> --help`、`node_modules/<package>/README.md`、パスの指定されたリポジトリ内ファイル）を指し、転記しない。コピーは腐る。
- モデルが既に知っていることは書かない。

## スキル

- `name`（とディレクトリ）は、ユーザーが使う言葉そのものにする: `helper` ではなく `commit`、`web-fetch`、`fix-ci`。小文字とハイフンで、最大 64 文字。
- `description` には、そのスキルが何をするかを書き、次にユーザーが打つ言葉で使用場面を書く。エージェントが頼まれなくても取る行動（コミット、PR を開く、コメントを投稿する）については、依頼文ではなく行動自体を名指す: `Creates atomic Conventional Commits. Use before any commit, whether the user asks to commit or the task calls for one.` キーワードトリガーについては `Trigger this if the user says '<keyword>'.` と書く。エージェントは name と description だけで依頼と照合するので、抽象的な状況の記述では当たらない。
- `SKILL.md` は短いワークフローに保つ。一部の実行でしか要らない詳細は `references/<topic>.md` へ移し、読む条件を添えて `SKILL.md` から直接リンクする。
- 決定的、壊れやすい、反復する操作は `scripts/` に置き、「`scripts/<name>` を実行する」と書く。コストがかかるのはその出力だけ。
- `` !`command` `` は、スキルの読み込み時にライブの状態（現在のブランチ、PR のチェック等）を注入する: https://code.claude.com/docs/en/skills#inject-dynamic-context
- スキルを足すのは、専門的な手順やローカルな事実が要る反復作業だけ。それ以外は既存のものを広げる。トリガーに見合わなくなったスキルは消す。

背景: https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices

## このリポジトリでは

- `agents/skills/<name>/` のローカルスキルは、`nix/modules/home/agent-skills.nix` により自動で有効化され、`~/.agents/skills/` と各 Claude プロファイルの `skills/` に配布される。スキルを一部の対象に絞るには、frontmatter に `metadata:` として 1 行の `  agents: [claude]` を足す（対象名はそのモジュール内の `targets` のキー）。パッケージや変換が要る場合は、`web-fetch` のように `skills.explicit.<name>` の下に足す。
- スキルの改名は、すべての参照の更新を意味する: `rg -n '<old-name>' --hidden -g '!.git'`。他のスキルや `agents/` のほか、`nix/modules/home/agent-skills.nix` は tstack のスキル参照を名前で `create-pr` と `review-loop` に書き換える。
- `agents/shared/` の新しい断片には、`agents/AGENTS.md` への `@` import と、`nix/modules/home/programs/codex/default.nix` の `sharedFragments` への項目追加の両方が必要。
- 配置は、変更したパスをステージしてから `nix run .#switch`。

### 外部スキル

外部スキルのリポジトリは、flake の input としてではなく `registry/sources/` にピン留めする。

1. ピンのマニフェストを足す。例 `registry/sources/my-skill.nix`:

   ```nix
   {
     pin = {
       type = "github";
       owner = "owner";
       repo = "repo";
       branch = "main";
     };

     subdir = "path/to/skills";
     idPrefix = "my-skill";
     filter.maxDepth = 1;
   }
   ```

2. 新しいマニフェストを正確なパスでステージして Nix から見えるようにし、`nix run .#skills-sources-lock` で解決する。再生成されたロックの無いマニフェストは評価に失敗するので、常にこの 2 つをセットで実行する。ピンの更新も同じ組。
3. `agent-skills.nix` でスキルを選ぶ: `packages` や `transform` が要る場合は `skills.explicit.<id>`、そうでなければ接頭辞付きのカタログ ID を `skills.enable` に。
4. 変更したマニフェスト、`registry/sources.lock.json`、`nix/modules/home/agent-skills.nix` だけを確認してステージし、`nix run .#switch` を実行する。

## コレクションの監査

1. リポジトリのルートから `agents/skills/edit-skills/scripts/audit.nu` を実行し、SKILL.md の長さと frontmatter の制限を確認する。
2. すべての name と description を並べて読む — `rg -N '^(name|description):' agents/skills/*/SKILL.md` — トリガーの重なり（統合するか、名前で相互リンクする）、スキルが何をするかやユーザーが打つ言葉を欠いた description、ユーザーが使う言葉でない名前を探す。
3. 各本文を、古いパスやコマンド、転記されたドキュメント、重複したグローバル規則、ツールで強制できるミクロな規則について読む。
4. 発見ごとに 1 行（スキル、問題、修正）で報告し、直す。

エージェントから、スキルの description がコンテキスト予算に収まるよう切り詰められたと報告されたら、まず description を短くし、次に未使用のスキルを無効化する。
