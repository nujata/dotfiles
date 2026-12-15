# exa

セマンティック検索と、LLM 向けの抽出。`exa-js` SDK を使った bun + TypeScript を使う — 出回っている REST/cURL のレシピは古い（`livecrawl` と `type: "neural" | "keyword"` はもう存在しない）。

API の表面は記憶ではなくドキュメントから読む。ドキュメントの URL に `.md` を付けるとソースの markdown が得られる。取得したファイルを、必要なオプションで grep する — ここでは正確な名前が重要なので、これらのページを要約型のウェブツール経由にしない:

- https://exa.ai/docs/sdks/typescript-sdk-specification.md — フルリファレンス: すべてのオプションとレスポンスフィールド
- https://exa.ai/docs/sdks/javascript-sdk.md — 実行可能な例付きのクイックスタート
- https://exa.ai/docs/llms.txt — すべてのドキュメントページの索引

キーは 1Password にあるので、エクスポートせず実行時に読む。T3 Code の中では、代わりに `request_secret` から取得する: [inside-t3.md](inside-t3.md#exa-and-tinyfish-keys)。`op read` は毎回承認を求めるので、タスクの検索はすべて、クエリごとにスクリプトを分けるのではなく、1 回の読み取りで 1 つのスクリプトにまとめて実行する:

```ts
const apiKey = (await Bun.$`op read op://keys/EXA_API_KEY/credential`.text()).trim();
const exa = new Exa(apiKey);
```

リファレンスページが明記していない非対称性が 1 つある: `search` では `text` / `highlights` / `summary` オプションは `contents` の内側に入れ子になるが、`getContents` ではトップレベルである。
