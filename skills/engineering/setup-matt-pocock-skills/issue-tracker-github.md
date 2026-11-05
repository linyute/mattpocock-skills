# 議題追蹤器：GitHub

本儲存庫的議題與規格以 GitHub 議題的形式存在。所有操作都使用 `gh` CLI。

## 慣例

- **建立議題**：`gh issue create --title "..." --body "..."`。多行內文請使用 heredoc。
- **讀取議題**：`gh issue view <number> --json number,title,body,labels,comments`。
- **列出議題**：`gh issue list --state open --json number,title,body,labels,comments --jq '[.[] | {number, title, body, labels: [.labels[].name], comments: [.comments[].body]}]'`，並搭配適當的 `--label` 與 `--state` 篩選。
- **將議題設為父議題的子議題**：`gh issue create --parent <parent> ...`，或之後使用 `gh issue edit <parent> --add-sub-issue <child>`（`gh` 2.94+）。較舊的 `gh`：`gh api --method POST repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id=<child-db-id>`（資料庫 id，如下方**阻擋**所述）。若沒有子議題功能，請在子議題內文最上方放上 `Part of #<parent>`。
- **阻擋**：GitHub 的**原生議題相依性**，是標準且在 UI 中可見的表示方式。以 `gh issue create --blocked-by <n>,<n> ...` 或 `gh issue edit <child> --add-blocked-by <blocker>` 新增關係（`gh` 2.94+）。較舊的 `gh`：`gh api --method POST repos/<owner>/<repo>/issues/<child>/dependencies/blocked_by -F issue_id=<blocker-db-id>`，其中 `<blocker-db-id>` 是阻擋者的數字**資料庫 id**（`gh api repos/<owner>/<repo>/issues/<n> --jq .id`，_不是_ `#number` 或 `node_id`）。若無法使用相依性，則退而在子議題內文最上方使用 `Blocked by: #<n>, #<n>` 一行。當每個阻擋者都已關閉時，票券即解除阻擋。
- **計算未關閉的阻擋者**：`gh api repos/<owner>/<repo>/issues/<n> --jq .issue_dependencies_summary.blocked_by`（僅計算未關閉的阻擋者；0 表示可以開始）。`gh issue view <n> --json blockedBy` 也會列出已關閉的阻擋者，因此要加以篩選：`--jq '[.blockedBy.nodes[] | select(.state == "OPEN")] | length'`。
- **在議題上留言**：`gh issue comment <number> --body "..."`
- **套用 / 移除標籤**：`gh issue edit <number> --add-label "..."` / `--remove-label "..."`
- **關閉**：先以 `gh issue comment <number> --body "..."` 張貼說明，再執行 `gh issue close <number>`。對於已關閉的議題，`gh issue close --comment` 會丟棄留言，且仍以 0 結束。

從 `git remote -v` 推斷儲存庫；在複製（clone）的儲存庫內執行時，`gh` 會自動這麼做。

只能將議題建立在使用者自己的儲存庫中。除非使用者擁有它，否則絕不要建立在 `mattpocock/skills`（這些技能的來源儲存庫）。在 fork 中，`gh` 可能預設指向上游父儲存庫，因此在一個工作階段的第一次 `gh issue create` 之前，請以 `gh repo view --json nameWithOwner` 檢查目標，若它不是使用者的儲存庫，請向使用者確認。

## 將 Pull request 作為分流管道

**將 PR 作為請求管道：否。** _（若本儲存庫將外部 PR 視為功能請求，請設為 `yes`；`/triage` 會讀取此旗標。）_

設為 `yes` 時，PR 會與議題一樣經過相同的標籤與狀態，使用對應的 `gh pr` 指令：

- **讀取 PR**：`gh pr view <number>`，接著 `gh pr view <number> --comments`（在非 TTY 環境下，`--comments` 只會印出留言，不含內文），並以 `gh pr diff <number>` 取得差異內容。
- **列出待分流的外部 PR**：`gh api --paginate 'repos/{owner}/{repo}/pulls?state=open' --jq '.[] | select(.author_association | IN("OWNER","MEMBER","COLLABORATOR") | not) | {number, title, author: .user.login, author_association, labels: [.labels[].name]}'`。
- **留言 / 標籤 / 關閉**：`gh pr comment`、`gh pr edit --add-label`/`--remove-label`、`gh pr close`。

GitHub 讓議題與 PR 共用同一個編號空間，因此單獨的 `#42` 可能是其中任一種：以 `gh pr view 42` 解析，失敗時退回 `gh issue view 42`。

## 當技能說「發佈到議題追蹤器」時

建立一則 GitHub 議題。

## 當技能說「擷取相關票券」時

如上方**讀取議題**所述進行讀取。

## 尋路操作

供 `/wayfinder` 使用。**地圖**是單一議題，並以**子**議題作為票券。

- **地圖**：標示為 `wayfinder:map` 的單一議題，內文包含 Notes / Decisions-so-far / Fog。`gh issue create --label wayfinder:map`。
- **子票券**：以 GitHub 子議題連結到地圖的議題（參見**將議題設為父議題的子議題**）。若未啟用子議題，請將子議題加入地圖內文的任務清單，並在子議題內文最上方放上 `Part of #<map>`。標籤：`wayfinder:<type>`（`research`/`prototype`/`grilling`/`task`）。一旦被認領，票券會指派給負責驅動的開發者。
- **阻擋**：參見慣例下的**阻擋**。
- **前沿查詢**：列出地圖中未關閉的子議題（`gh issue list --state open`，範圍限定為地圖的子議題 / 任務清單），剔除有未關閉阻擋者（參見**計算未關閉的阻擋者**，或 `Blocked by` 一行中未關閉的議題）或已有指派對象者；依地圖順序排在最前面的勝出。
- **認領**：`gh issue edit <n> --add-assignee @me`，這是工作階段的第一次寫入。
- **解決**：`gh issue comment <n> --body "<answer>"`，然後 `gh issue close <n>`，接著將一個上下文指標（gist + 連結）附加到地圖的 Decisions-so-far。
