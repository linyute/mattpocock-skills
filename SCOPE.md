# 範疇

這個儲存庫是我每天使用的 skills 集合。內容經過策展：歡迎提出想法，每個想法都依下列標準評判。Issue 用於追蹤 skills 的變更。問題與討論請至 [GitHub Discussions](https://github.com/mattpocock/skills/discussions)。

## 標準

一個想法或回饋 issue 必須**同時**通過兩個部分才會保持開啟：

1. **觀察到的失敗。** 描述在真實工作階段中出了什麼問題：你執行了什麼、skill 做了什麼、你期望什麼。假設性的改進（「如果能……會更好」）無法通過這一部分。
2. **符合理念。** 它不符合 [`.out-of-scope/`](./.out-of-scope/) 中的任何項目或過往的拒絕案例，也不是設定選項、特定於某個 harness 的分支，或為了迎合某個人工作流程的調整。這些應放在你自己的 `CLAUDE.md` / `AGENTS.md`，或放在 fork 中（skills.sh 會給你一份可編輯的副本）。

大小無關緊要：一個字的修正與整個重寫面對相同的標準。反應表情與 +1 留言不計入。

## 依分類

- **`engineering/`、`productivity/`、`in-progress/`**：適用上述標準。
- **`misc/`**：已凍結且不再維護。所有 issue 都會關閉。見 [`frozen-misc-skills.md`](./.out-of-scope/frozen-misc-skills.md)。
- **新 skills**：提案與貢獻皆已關閉。如果該行為可由現有 skills 組合而成，就不會新增 skill。見 [`new-skills.md`](./.out-of-scope/new-skills.md)。

## 已決定的事項

[`.out-of-scope/`](./.out-of-scope/) 中的每個檔案記錄一個被拒絕的概念及其原因。提交前請先閱讀：

- [`frozen-misc-skills.md`](./.out-of-scope/frozen-misc-skills.md)
- [`harness-name-collisions.md`](./.out-of-scope/harness-name-collisions.md)
- [`mainstream-issue-trackers-only.md`](./.out-of-scope/mainstream-issue-trackers-only.md)
- [`native-question-tool.md`](./.out-of-scope/native-question-tool.md)
- [`new-skills.md`](./.out-of-scope/new-skills.md)
- [`question-limits.md`](./.out-of-scope/question-limits.md)
- [`setup-skill-verify-mode.md`](./.out-of-scope/setup-skill-verify-mode.md)
- [`subagent-recursion.md`](./.out-of-scope/subagent-recursion.md)

## 不明確的 issue

無法依標準判斷的 issue 會得到一輪提問與 `needs-info` 標籤。若回報者在 14 天內沒有回覆，就會關閉。被拒絕的會以「not planned」關閉。
