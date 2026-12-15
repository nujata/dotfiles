## ツール

grep より `rg`、find より `fd`、cat より `bat`、ls より `eza`、du より `dust`、npx より `bunx`、`python` より `uv run` を優先し、GitHub 上のことはすべて `gh` を使う。JSON には `jq`、スペルには `typos`、構造的なコード検索には `ast-grep` スキルを使う。ディレクトリの一覧は `eza <path>` で出し、`-la` はメタデータが要るときだけ付け、`--tree`、`-R`、`--git` は求められない限り避ける。

コマンドが無いときは `missing-tools` スキルを使う。ツールをグローバルにインストールしない。

### シェル

Fish が環境をブートストラップする。構文シェルとは限らない。

- Claude Code: コマンドを直接実行する。その zsh が PATH と direnv を既に読み込んでいる。ツールが Fish の PATH にしか無く、こちらに無いときだけ `fish -lc '<command>'` を使う。
- Codex: `zsh -lc '<command>'` を使う。direnv が読み込まれる。ツールが Fish の PATH にしか無い場合は `fish -lc 'command -v <tool>'` で解決し、絶対パスで呼ぶ。
- コマンドは既に作業ディレクトリから始まるので、冗長な `cd <path> &&` を付けない。別のディレクトリについては、ハーネスに作業ディレクトリのパラメータがあればそれを使い、無ければコマンド自身のオプション（`git -C`、`pnpm -C`）を使う。設定や direnv を作業ディレクトリから読むツールには、絶対パスだけでは不十分で、これらのいずれかが必要。

### Web、ブラウザ、他のリポジトリ

- Web ページ、検索、X/Twitter、Bluesky、YouTube については `web-fetch` スキルを使う。
- ブラウザ自動化では、まずホスト自身のブラウザ（Codex Desktop の Browser プラグイン）、次に `ardia browse`（ユーザーが実行中の Ardia。そのセッションとタブを持つ）か `agent-browser` スキル（別の Chrome）を使う。タスクがユーザーの Cookie、拡張機能、タブを必要とする場合は、ユーザーの既存の Chrome セッションを使う。JavaScript のレンダリングだけならフォールバックのブラウザでよい。
- 他のリポジトリの数ファイルを読むときは `gh repo read-file` / `gh repo read-dir` を使う。広い検索、履歴、ビルドのためには `ghq get <repository>` でローカルのリファレンスを取得する。既存のクローンは `git fetch` で更新し、関係する取得済み ref を調べ、ローカルの作業を壊さない。読み取り専用のリファレンスとして扱う。
- `gh do` は GitHub の認証情報を環境変数経由で渡す。`gh do --help` を参照。
