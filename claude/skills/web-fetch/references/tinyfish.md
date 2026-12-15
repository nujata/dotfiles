# TinyFish

[TinyFish](https://docs.tinyfish.ai/) は Fetch と Search を自前のクローラーで実行し、個人アカウントでは無料（Fetch は 150 URL/分 かつ 1,000/日、Search は 30/分）。

- **Fetch** は、サイトがプレーンなクライアントをブロックして `ax` で読めないページのフォールバック: 401 や 403、コンテンツの代わりのボットチャレンジ（Reuters、npm）。クライアント側のリストはレンダリングしない。それらには依然としてブラウザが要る。
- **Search** は、フォーラムやソーシャルの投稿（Reddit、X、YouTube）に寄った、ライブの SERP 風の結果を返す。意見やごく最近の報道には `exa` と併せて使う。`exa` は公式ドキュメントを高くランク付けし、既定のままである。

リクエストのフィールドは記憶ではなくドキュメントから読む。ドキュメントの URL に `.md` を付けると、そのソースが得られる:

- https://docs.tinyfish.ai/fetch-api/reference.md
- https://docs.tinyfish.ai/search-api/reference.md

キーは 1Password にある。T3 Code の中では、代わりに `request_secret` から取得する: [inside-t3.md](inside-t3.md#exa-and-tinyfish-keys)。`op read` は毎回承認を求めるので、コマンドごとに 1 回読み取り、その同じコマンドですべてのリクエストを実行する。リクエストごとに `op read` はしない:

```sh
key=$(op read op://Employee/TINYFISH_API_KEY/credential)

curl -s https://api.fetch.tinyfish.ai \
  -H "X-API-Key: $key" \
  -H 'content-type: application/json' \
  -d '{"urls": ["https://example.com"], "ttl": 0}' | jq -r '.results[0].text, .errors'

curl -s -G https://api.search.tinyfish.ai \
  -H "X-API-Key: $key" \
  --data-urlencode 'query=react compiler remove useMemo' | jq '.results[] | {title, url, snippet}'
```

Fetch には常に `"ttl": 0` を送る: これがないと、Fetch はどれだけ古いキャッシュコピーでも受け入れてしまい、古いページを返すことがある。
