---
name: typescript
description: 安全でないアサーションより `satisfies` を好む TypeScript のスタイル規則。TypeScript を書くとき、レビューするときに使う。
---

# TypeScript のスタイル

値の型をアサートするのではなく、コンパイラにチェックさせる。

- オブジェクトリテラル、モック、設定、フィクスチャ、期待する行には、`as` ではなく `satisfies` を使う。`as any` は決して使わない。
- 正確なリテラルや readonly タプルがミス検出に役立つ静的リテラルデータには、`as const satisfies` を使う。
- `as` は `satisfies` で表現できないもの — 型のない外部データ、名目型を要求する API — に残し、局所的に保つ。
- `@ts-ignore` ではなく `@ts-expect-error <reason>` を使い、エラーが消えたら抑制自体が失敗するようにする。

```ts
const config = { port: 3000, host: 'localhost' } satisfies ServerConfig;

const reportCases = [
	{ type: 'daily', period: '2026-05-16' },
	{ type: 'monthly', period: '2026-05' },
] as const satisfies readonly ReportCase[];

// @ts-expect-error Private runtime API has no public type declaration.
import privateApi from 'some-package/private-api';
```
