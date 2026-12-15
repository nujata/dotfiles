# ブラウザ

他のツールでは読めないページにだけ使う — JavaScript レンダリング、ログイン、操作。

1. ある場合はホスト自身のブラウザ: Codex と Claude のデスクトップアプリの内蔵ブラウザ。ユーザーの目の前にあるセッションを再利用する。
2. それ以外は `ardia browse` か `agent-browser` スキル。どちらも agent-browser のコマンドを受け付ける。
   - `ardia browse`（`ardia browse --help`）はユーザーの起動中の Ardia を操作し、そのセッションとタブを使う。ページにユーザーのログインが必要な場合に使う。
   - `agent-browser` は別の Chrome を操作し、セッションと保存済み認証情報を自前で扱う。Ardia が起動していない場合や、ページにログインが不要な場合に使う。

agent-browser はヘッドレスに保つ。取得のために `--headed` は絶対に渡さない。
