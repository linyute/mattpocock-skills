# 對 `misc/` 技能的變更

`skills/misc/` 底下的技能（`git-guardrails-claude-code`、`migrate-to-shoehorn`、`scaffold-exercises`、`setup-pre-commit`，以及之後放進去的任何東西）已被凍結。針對它們的錯誤回報、功能請求與 PR 都會被關閉。

## 為何不在範圍內

`misc/` 是我保留但很少使用的技能所去的地方。它們不會被推廣：不隨 Claude Code 外掛發行、沒有文件頁面，而且我不會日常使用它們，所以我無法判斷某項修復是否正確，也無法察覺某項修復何時破壞了其他東西。以與推廣技能相同的標準來維護它們，成本會與推廣技能相同，使用量卻只有一小部分。

它們留在儲存庫中，不再維護，因為對某些人來說它們照原樣仍然可用。如果其中某個對你無效，請用 skills.sh 安裝它並修正你的副本：這些檔案可任由你編輯。

如果某個 `misc/` 技能之後被推廣回 `engineering/` 或 `productivity/`，從那時起它就重新回到範圍內。

## 先前的請求

- #14：「setup-pre-commit/SKILL.md 中可能有錯字」
- #301：「`block-dangerous-git.sh` 會被任何 git 全域選項繞過（例如 `git -C <dir> push`）」
- #465：「git-guardrails-claude-code 文件缺少相較於內建 Claude code 拒絕規則的優點說明」
- #898：「git-guardrails-claude-code：缺少 jq 時掛鉤會失效開放，且漏掉常見的 git 寫法」
