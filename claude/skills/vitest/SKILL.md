---
name: vitest
description: アサーション、スナップショット、フィクスチャに関する Vitest の規約。Vitest テストを書くとき、レビューするとき、直すときに使う。
---

# Vitest テスト

テストを書く価値があるかどうかは `tdd` スキルの判断。このスキルは Vitest テストの形を扱う。各テストは、共有コンテキストへ飛ぶことなく、上から下まで 1 つの振る舞いとして読めるべきである。

## セットアップ

- ランタイムグローバルとその TypeScript 宣言（`vitest/globals`）が設定されている場合に限り、インポートなしで Vitest API を使う。それ以外は、ファイルが使うものをインポートする。https://vitest.dev/config/globals を参照。
- `process.env` を直接書き換えるのではなく、`unstubEnvs: true` の `vi.stubEnv()` か `vi.unstubAllEnvs()` のクリーンアップを使う。動的読み込み自体がテスト対象の振る舞いでない限り、動的 `import()` は避ける。
- サイクルの間は、リポジトリの Vitest コマンドを `--changed` 付きで実行する。修飾子（`it.todo`、`it.fails`、`it.each`、…）は https://vitest.dev/api/test を参照。

## 可読性

- `it` ごとに 1 つの振る舞い。呼び出し側が観察するもので名前を付ける。
- 期待される失敗は、`try`/`catch` ではなく `expect(...).toThrow()` / `.rejects` を使う。
- テスト本体に `if` は書かない: テストを分割するか、ケースが 1 つの振る舞いを共有する場合は `it.each` を使う。
- DRY より KISS: その方が読みやすければ、セットアップを繰り返し、具体的な値をインラインで書く。ヘルパーは本当にうるさいフィクスチャのためのもので、アサーションはテストの中に残す。
- nullable な値は、非 null アサーションではなく `assert` で絞り込む。

```ts
it('returns the first row', () => {
	const firstRow = getRows()[0];
	assert.isDefined(firstRow, 'expected at least one row');

	expect(firstRow.id).toBe('row-1');
});
```

## 出力

構造化された結果には JSON アサーションを好む。スナップショットテスト（`toMatchSnapshot`、`toMatchInlineSnapshot`、`toMatchFileSnapshot`）は書かない: スナップショットの diff は誰もレビューしないので、読まれるのではなく再生成されるようになり、何も捕まえられない。CLI やテーブルの出力については、重要な行を明示的なマッチャーでアサートし、レスポンシブな出力にはターミナル幅を固定する。

例外は、出力自体が製品であるコードジェネレータ: 生成ファイルを実際の拡張子（`.snap` ではなく `Output.swift`）で `toMatchFileSnapshot` とともにコミットし、PR がコードとしてレビューできるようにする。そして対象のツールチェーンで（コンパイルや型チェックで）確認し、ファイルが単に記録されるのではなく検証されるようにする。
