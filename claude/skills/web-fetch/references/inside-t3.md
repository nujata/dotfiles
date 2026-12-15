# T3 Code の中

`grok -p` や `codex exec` を実行する代わりに、`interactionMode: "plan"` で `t3-delegate` スキルに従う:

- ツイート検索: 既定モデルの `grok` プロバイダ。
- エスカレーションした検索: `codex` プロバイダと最新の luna モデル。`agent-browser` を使わないよう伝える。検索サブエージェントはブラウザを起動してはならない。

## exa と TinyFish のキー

各キーはタスクごとに 1 回、ファイルとして取得し、各コマンドの中でそのパスを読む:

1. 制限付きの読み取りを 1 回で書き出す: `umask 077; timeout 15 op read <ref> > ~/.t3/userdata/secrets/files/<task>-<service>-key`。この場所はキー用に承認されている。他のどこにも書かない。
2. それが失敗するかタイムアウトしたら、`request_secret` で `delivery: "file"` を指定してユーザーに 1 回だけ尋ね、返ってきたパスを使う。

ファイルはタスク全体で再利用し、キーではなくそのパスをサブエージェントやワークフローエージェントに渡す。`op read` は、キーごとにタスクあたり最大 1 回まで。タスク終了時に、`op read` で書いたファイルを削除する。
