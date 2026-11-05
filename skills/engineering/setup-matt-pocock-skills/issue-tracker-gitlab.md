# 議題追蹤器：GitLab

此儲存庫的議題與規格以 GitLab 議題的形式存在。所有操作都使用 [`glab`](https://gitlab.com/gitlab-org/cli) CLI。

## 慣例

- **建立議題**：`glab issue create --title "..." --description "..."`。多行描述請使用 heredoc。傳入 `--description -` 可開啟編輯器。
- **讀取議題**：`glab issue view <number> --comments`。使用 `-F json` 取得機器可讀的輸出。
- **列出議題**：`glab issue list -O json`，並搭配適當的 `--label` 篩選。
- **對議題留言**：`glab issue note <number> --message "..."`。GitLab 把留言稱為「note」。
- **套用 / 移除標籤**：`glab issue update <number> --label "..."` / `--unlabel "..."`。多個標籤可用逗號分隔，或重複旗標。
- **關閉**：`glab issue close <number>`。`glab issue close` 不接受結案留言，所以先用 `glab issue note <number> --message "..."` 張貼說明，再關閉。
- **合併請求（Merge requests）**：GitLab 把 PR 稱為「merge request」。使用 `glab mr create`、`glab mr view`、`glab mr note` 等，形式與 `gh pr ...` 相同，只是以 `mr` 取代 `pr`，並以 `note`/`--message` 取代 `comment`/`--body`。

從 `git remote -v` 推斷儲存庫；在複製（clone）的目錄內執行時，`glab` 會自動處理。

## 以合併請求作為分流入口

**以 MR 作為請求入口：否。** _（如果此儲存庫把外部合併請求視為功能請求，請設為 `yes`；`/triage` 會讀取此旗標。）_

設為 `yes` 時，MR 會經過與議題相同的標籤與狀態，並使用對應的 `glab mr` 指令：

- **讀取 MR**：`glab mr view <number> --comments`，以及用於查看 diff 的 `glab mr diff <number>`。
- **列出待分流的外部 MR**：`glab mr list -O json`，然後只保留作者不是專案成員/擁有者的 MR（貢獻者的 MR，而不是維護者進行中的工作）。
- **留言 / 標籤 / 關閉**：`glab mr note`、`glab mr update --label`/`--unlabel`、`glab mr close`。

與 GitHub 不同，GitLab 把議題與 MR 分開編號，所以一旦你知道維護者指的是哪個入口，`#42` 就沒有歧義。

## 當技能說「發布到議題追蹤器」時

建立一個 GitLab 議題。

## 當技能說「擷取相關工單」時

執行 `glab issue view <number> --comments`。

## Wayfinding 操作

由 `/wayfinder` 使用。**地圖（map）**是單一議題，並以**子**議題作為工單。

- **地圖**：單一帶有 `wayfinder:map` 標籤的議題，內含 Notes / Decisions-so-far / Fog 本文。`glab issue create --label wayfinder:map`。（在具備原生 epic 的 GitLab 方案上，也可以由 epic 承載地圖；帶標籤的議題則處處可用。）
- **子工單**：在描述頂端帶有 `Part of #<map>`、連結到地圖的議題（`glab issue create --linked-issues <map> --link-type relates_to`），並帶有標籤 `wayfinder:<type>`（`research`/`prototype`/`grilling`/`task`）。一旦被認領，工單會指派給負責驅動的開發者。
- **阻擋（Blocking）**：GitLab 的**原生阻擋連結**，是標準的、UI 可見的表示方式。以 `/blocked_by #<n>` 快速動作新增，作為 note 張貼（`glab issue note <child> --message "/blocked_by #<blocker>"`）。原生阻擋連結是 Premium/Ultimate 功能；在免費方案（或無法使用時）退而在描述頂端使用 `Blocked by: #<n>, #<n>` 一行。當每個阻擋者都已關閉時，工單即解除阻擋。
- **前沿查詢（Frontier query）**：以 `glab api projects/:id/issues/<map>/links` 列出地圖的子項目，保留帶有 `wayfinder:<type>` 標籤的開啟議題；排除任何有開啟中阻擋者的項目：指向開啟議題的原生 `blocked_by` 連結（`glab api projects/:id/issues/<child-iid>/links`），或 `Blocked by` 行中的開啟議題，或有被指派者的項目；依地圖順序取第一個。
- **認領（Claim）**：`glab issue update <n> --assignee @me`，此工作階段的第一次寫入。
- **解決（Resolve）**：`glab issue note <n> --message "<answer>"`，然後 `glab issue close <n>`，再把脈絡指標（要旨 + 連結）附加到地圖的 Decisions-so-far。
