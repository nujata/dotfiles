# T3 Code 内で別のエージェントに聞く

CLI へシェル実行するのではなく、`t3-delegate` スキルに従う。選んだ
プロバイダと、`SKILL.md` のモデルファミリーの好みを使ってライブの
capabilities カタログから解決したモデルを使う。

意見には `interactionMode: "plan"` を使う。編集作業については、親の
capabilities を確認する：モードを省略すると継承され、plan モードの親は
編集を委譲する前に plan モードを離れなければならない。
