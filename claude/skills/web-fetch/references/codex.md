# codex

Codex セッションからは、`codex exec` を実行する代わりに、検索をネイティブのサブエージェントに委任する。T3 Code の外のそれ以外では、CLI を使う:

```sh
codex exec --skip-git-repo-check --ephemeral --sandbox read-only \
  -m "$("<ask-other-agent skill dir>/scripts/codex-model.nu")" -c service_tier=fast \
  "<search prompt>. Do not use agent-browser; use your native web search."
```

`agent-browser` を使わないよう必ず伝える: ネイティブのウェブ検索で十分であり、検索サブエージェントはブラウザを起動してはならない。他の Codex CLI フラグは `ask-other-agent` スキルが扱う。
