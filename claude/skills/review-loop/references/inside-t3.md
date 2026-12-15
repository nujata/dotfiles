# T3 Code 内でのレビュー

CLI へシェル実行するのではなく、`t3-delegate` スキルに従う。各ラウンドを、
`role: "review"` と新しい `clientRequestId` を持つ新しい `delegate_task`
として始め、`SKILL.md` のブリーフと台帳を持ち運ぶ。`taskId` を保持する；
`childThreadId` は次のラウンドの宛先ではない。

Claude スレッドからは Codex プロバイダへ、Codex スレッドからは Claude
プロバイダへ委譲する。他のプロバイダからは、ユーザーのプロバイダ制限と
ライブカタログを尊重して、Codex か Claude を選ぶ。

タスクの完了通知を待つ；ポーリングしたり、2 つ目のレビュアーを始めたり
しない。失敗したら、タスクをキャンセルし、止まったことを確認して、
台帳を持って再開する。
