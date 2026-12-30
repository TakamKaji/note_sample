#!/usr/bin/env bash
set -euo pipefail

# 使い方:
#   REPO="TakamKaji/note_sample" bash scripts/seed_issues.sh
REPO="${REPO:-TakamKaji/note_sample}"

gh label create approved --repo "$REPO" --color "0E8A16" --description "人間が承認した着手可能Issue" --force
gh label create needs-approval --repo "$REPO" --color "FBCA04" --description "人間の確認・承認待ち" --force
gh label create control --repo "$REPO" --color "1D76DB" --description "作業キュー管理用" --force

ISSUE1=$(gh issue create --repo "$REPO" --title "feat: 完了率（completion_rate）の計算と0件時の安全なハンドリングを追加" --label approved --body "$(cat << 'EOF'
## 目的
集計結果から進捗率を一目で把握できるよう、`TaskSummary` に完了率プロパティを追加する。

## 対象範囲
- 変更するもの: `src/mdtodo/parser.py`, `tests/test_parser.py`
- 変更しないもの: CLI実装、CI設定、`AGENTS.md`

## 受入条件
- [ ] `TaskSummary.completion_rate` が0.0〜100.0（小数第1位丸め）を返す
- [ ] `total == 0` のときにゼロ除算せず `0.0` を返す
- [ ] 正常系・0件・100%のpytestテストが追加されている
- [ ] 必須CI（ci / test, ci / lint）が成功している

## 依存関係
- 先に完了が必要なIssue: なし

## 人間の判断が必要な点
- なし
EOF
)")

ISSUE2=$(gh issue create --repo "$REPO" --title "feat: 大文字[X]・アスタリスク記法・コードブロック除外のパースに対応" --label approved --body "$(cat << 'EOF'
## 目的
実務のMarkdownファイルでよく使われるチェックリスト記法に対応し、コードブロック内の誤カウントを防ぐ。

## 対象範囲
- 変更するもの: `src/mdtodo/parser.py`, `tests/test_parser.py`
- 変更しないもの: CLI実装、CI設定、`AGENTS.md`

## 受入条件
- [ ] `- [X] `（大文字X）および `* [ ] ` / `* [x] ` を正しく集計できる
- [ ] インデント付きサブタスクを集計できる
- [ ] フェンスドコードブロック（```）内の行を除外できる
- [ ] 境界ケースのpytestテストが追加されている
- [ ] 必須CI（ci / test, ci / lint）が成功している

## 依存関係
- 先に完了が必要なIssue: なし

## 人間の判断が必要な点
- なし
EOF
)")

ISSUE3=$(gh issue create --repo "$REPO" --title "feat: CLIからMarkdownファイルを指定して集計結果を出力する機能を追加" --label approved --body "$(cat << 'EOF'
## 目的
コマンドラインからMarkdownファイルを指定してチェックリスト進捗を確認できるようにする。

## 対象範囲
- 変更するもの: `src/mdtodo/cli.py`, `src/mdtodo/__main__.py`, `tests/test_cli.py`
- 変更しないもの: 外部パッケージ追加、CI設定、`AGENTS.md`

## 受入条件
- [ ] `python -m mdtodo <filepath>` で `Done: X / Total: Y (Z.Z%)` を標準出力に出す
- [ ] 存在しないパス指定時は標準エラーへ出力し終了コード1を返す
- [ ] 標準ライブラリ（`argparse`）のみで実装されている
- [ ] 正常系・異常系のpytestテストが追加されている
- [ ] 必須CI（ci / test, ci / lint）が成功している

## 依存関係
- 先に完了が必要なIssue: #1

## 人間の判断が必要な点
- なし
EOF
)")

ISSUE4=$(gh issue create --repo "$REPO" --title "spec: JSON出力オプション（--json）のスキーマ仕様確認" --label needs-approval --body "$(cat << 'EOF'
## 目的
将来的な `--json` 出力オプション追加に向けて出力スキーマを確定する。

## 対象範囲
- 変更するもの: なし（仕様確定後に別Issueで実装）
- 変更しないもの: 既存コード

## 受入条件
- [ ] 単一ファイル・複数ファイル時のJSONスキーマ方針が人間により承認されている

## 依存関係
- 先に完了が必要なIssue: #3

## 人間の判断が必要な点
- 単一ファイル時も配列で返すか、オブジェクトで返すかの仕様決定が必要
EOF
)")

gh issue create --repo "$REPO" --title "【正本】作業キュー" --label control --body "$(cat << 'EOF'
## 最優先（次に着手）
- #1 feat: 完了率（completion_rate）の計算と0件時の安全なハンドリングを追加

## 着手可能（優先順）
- #2 feat: 大文字[X]・アスタリスク記法・コードブロック除外のパースに対応

## ブロック中
- #3 feat: CLIからMarkdownファイルを指定して集計結果を出力する機能を追加 / 解除条件: #1 マージ完了

## 人間の判断待ち
- #4 spec: JSON出力オプション（--json）のスキーマ仕様確認 / 判断してほしいこと: JSON出力スキーマの方針

最終更新: 2026-12-30 15:00 JST
EOF
)"

echo "Created:"
echo "  $ISSUE1"
echo "  $ISSUE2"
echo "  $ISSUE3"
echo "  $ISSUE4"
