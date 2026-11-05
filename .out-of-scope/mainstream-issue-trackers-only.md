# 議題追蹤器整合：僅限 GitHub、GitLab 與本機 markdown

`setup-matt-pocock-skills` 只對三種議題追蹤器提供一級支援，分別對應 `skills/engineering/setup-matt-pocock-skills/` 中的一個種子範本：

- **GitHub**（`issue-tracker-github.md`，透過 `gh`）
- **GitLab**（`issue-tracker-gitlab.md`，透過 `glab`）
- **本機 markdown**（`issue-tracker-local.md`，位於 `.scratch/` 底下的檔案）

為任何其他追蹤器新增一級後端的請求，都不在範圍內。這包括 Jira、Linear、Azure DevOps、Trello、YouTrack，以及新的以代理程式為重心的追蹤器。

## 為什麼不在範圍內

每個議題追蹤器後端都會將一種 CLI 的形式寫死在技能中（指令、旗標、輸出解析）。每個新後端都是永久的維護面，因為它必須隨著該工具 CLI 的演進而持續運作，而且必須持續針對 `/to-spec`、`/to-tickets`、`/triage` 等技能進行測試。我使用 GitHub，所以那是我真正能持續確保正確的後端。GitLab 的形式夠接近，可以順帶支援，而本機 markdown 根本不需要 CLI。

熱門程度並不會改變這一點。Jira 被廣泛使用，也有官方 CLI（`acli`），但它仍不會得到範本：它是一個我沒在使用的後端，有自己的連結語意、工作流程狀態與 CLI 怪癖需要持續測試。無論該工具是否為主流，成本都落在我身上。

其他所有追蹤器都透過 `/setup-matt-pocock-skills` 中的**其他（Other）**選項處理：你以一段文字描述你的工作流程，技能會將它以文字形式記錄在 `docs/agents/issue-tracker.md` 中。該檔案屬於你。如果你已經精煉出可行的 Jira 或 Linear 工作流程，請將它保留在你自己的儲存庫中或公開發佈，並讓設定指向它。

## 先前的請求

- #99：「Add dex as an issue tracker backend」（提出請求時，dex 已推出約 3 個月、約 300 顆星）
- #258：「Add Jira as first-class issue tracker via Rovo MCP」
- #1137：「Add Jira as a first-class issue tracker, via Atlassian's official CLI (`acli`)」
