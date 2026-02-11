# agent-skill 運用コマンド

## 1. Skills フォーマット検証

`agent-skill/skills` 配下の全スキルを検証し、エラーがあれば全件表示して非0終了します。

```bash
cd agent-skill
uv run validate-skills
```

## 2. 各ツール用ディレクトリにスキルをリンク

`agent-skill/skills` の各スキルを、以下のディレクトリ配下の `skills` へシンボリックリンクします。

- `$HOME/.claude/skills`
- `$HOME/.cline/skills`
- `$HOME/.codex/skills`
- `$HOME/.gemini/skills`

実行コマンド:

```bash
bash agent-skill/scripts/link-skills.sh
```

注意:

- `$HOME/.claude` などのベースディレクトリが存在しない場合は、その対象はスキップします（リンクを作成しません）。
- 存在する対象では `ln -sfn` でリンクを作成/更新します。
