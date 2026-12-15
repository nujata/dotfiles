# T3 Code 外でのレビュー

Claude Code からは Codex を、Codex からは Claude Code を、`SKILL.md` の
ブリーフと台帳を持って、ラウンドごとに 1 回の読み取り専用呼び出しとして
実行する。自分が動いているハーネスの CLI は決して起動しない。各 CLI の
`--help` に残りのことが書かれている。

## Codex

選んだ対象範囲を含め、`SKILL.md` の完全なブリーフを持って `codex exec` を
使う。そうすれば根本原因の基準と報告の要件がレビュアーに届く。
`ask-other-agent` スキルの `scripts/codex-model.nu` が、ファミリーの最新の
スラッグを解決する。コマンドを呼ぶ前に、`SKILL.md` のレビュアー一覧から
利用可能な最初のファミリーを選ぶ；どれも利用できなければ報告する：

```sh
codex exec --sandbox read-only \
  -m "$("<ask-other-agent-dir>/scripts/codex-model.nu" "<selected-family>")" "<brief>"
```

## Claude Code

```sh
claude -p --model opus --permission-mode plan "<brief>"
```
