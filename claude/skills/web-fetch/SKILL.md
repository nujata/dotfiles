---
name: web-fetch
description: URL を読み、ウェブ、X、Bluesky、YouTube を検索する。ユーザーが URL を渡したとき、ウェブ検索や調べものを求めたときに使う。
---

# ウェブ取得

URL が手元にある場合:

- 静的ページのテキスト: `./ax <url>`; 全ガイドは `./ax agent-context`。
- X/Twitter と Bluesky の投稿: `./tgrab <url>`; `./tgrab --help` を参照。
- YouTube の文字起こし: このスキルディレクトリから `./youtube-transcribe <url> [language]` を実行する。音声をローカルで Whisper large-v3 Q5_0 で文字起こしし、タイムスタンプ付きの字幕を出力する。話されている言語が分かれば渡す。初回実行時にモデル（~1.1 GB）を `${XDG_CACHE_HOME:-~/.cache}/web-fetch` の下にキャッシュする。
  - ざっと目を通す場合や音声抽出に失敗した場合は、YouTube の利用可能な字幕に `./tgrab <url>` を使う。
  - クラウドでの文字起こしや話者ラベルには、ユーザーがクラウド処理を求めたときに、抽出した音声と [ElevenLabs Scribe](https://elevenlabs.io/docs/api-reference/speech-to-text/convert) または [Grok Voice Transcribe](https://docs.x.ai/developers/model-capabilities/audio/speech-to-text) を使う。
  - 名前と引用はソースと照合する。

検索はこの順序で:

1. `exa` — セマンティック検索と抽出を 1 回の呼び出しで。信頼すべき結論ではなく、判断材料となるソースを返す。[references/exa.md](references/exa.md)
2. `grok -p "<prompt>"` — ネイティブの X インデックスによるツイート検索。URL を `./tgrab` に渡して全文を取得する。
3. `codex` — 多段階の掘り下げや統合へのエスカレーション。exa の結果が曖昧なとき、または exa の 1Password キーが使えないときに。[references/codex.md](references/codex.md)

T3 Code の中では、grok と codex の実行と、exa と TinyFish のキーの取得を [references/inside-t3.md](references/inside-t3.md) の記述に従って行う。

サイトが `ax` をブロックする（401、403、ボットチャレンジ）場合は、TinyFish 経由で取得する: [references/tinyfish.md](references/tinyfish.md)。フォーラムやソーシャルの意見、ごく最近の報道については、`exa` と併せてその Search も加える。

`ax` や `tgrab` がそれ以外で失敗した場合は、ホストのウェブ取得/検索ツールか `curl` にフォールバックする。ブラウザは最後の手段で、JavaScript、ログイン、操作が必要なページに使う: [references/browser.md](references/browser.md)。

取得だけでなく読み取りも委任する: タスク全体を自分のサブエージェントに渡して要約を求め、ページ全体がこのコンテキストに入らないようにする。ここに残すものは 2 つ: どの Codex サンドボックスからも 1Password キーに届かない `exa` と TinyFish、そして API ドキュメントのように逐語的に必要なもの。要約では、目当てだった正確な名前が書き換わってしまう。
