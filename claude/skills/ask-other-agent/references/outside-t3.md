# T3 Code 外で別のエージェントに聞く

各 CLI の `--help` にフラグが書かれている。以下の plan または読み取り専用の
モードは意見を読み取り専用に保つ；落とすのは、ユーザーがエージェントに
タスクを渡したときだけ。

## Codex

```sh
codex exec --skip-git-repo-check --ephemeral --sandbox read-only \
  -m "$("<skill-dir>/scripts/codex-model.nu")" -c service_tier=fast "<task>"
```

明示的に求められた編集タスクには、`--sandbox workspace-write` を使う。

実測済みで、ヘルプ出力には見えないこと：

- `model_reasoning_effort` は `medium` 以上に保つ；`low` では、"latest release"
  の検索に古い知識から答えた。
- `--disable multi_agent` は決して使わない：ネイティブな Web 検索はそれを
  通して動き、それなしでは検索タスクが止まる。
- シェルコマンドがネットワークに届くのは、`-c sandbox_workspace_write.network_access=true`
  を付けた `--sandbox workspace-write` の下だけ；ネイティブな Web 検索は
  どちらも要らない。
- `exa` はそこでは動けない（その 1Password キーに届くサンドボックスが無い）
  ので、このセッションで実行する。`ax` と `tgrab` は
  `~/.agents/skills/web-fetch/` にある；必要なときはそれを PATH の前に置く。

## Claude Code

```sh
claude -p --model fable --permission-mode plan "<question>"
```

`claude -p` は使うごとに課金される；セカンドオピニオンの価値がある判断の
ために取っておく。`--output-format json` は、解決されたモデルを
`modelUsage` の下に示す。

## Grok

```sh
grok -p "<question>"
```

X の検索には、代わりに `web-fetch` スキルを使う。

## Cursor

```sh
cursor-agent -p --mode plan "<question>"
```
