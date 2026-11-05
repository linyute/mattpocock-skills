# 議題追蹤器：本地 Markdown

此儲存庫的議題與規格以 markdown 檔案的形式存放在 `.scratch/` 中。

## 慣例

- 每個功能一個目錄：`.scratch/<feature-slug>/`
- 規格是 `.scratch/<feature-slug>/spec.md`
- 實作議題是每張工單一個檔案，位於 `.scratch/<feature-slug>/issues/<NN>-<slug>.md`，從 `01` 開始編號，絕不使用單一合併的工單檔案
- 分流狀態以每個議題檔案頂部附近的 `Status:` 行記錄（角色字串請見 `triage-labels.md`）
- 留言與對話歷史附加在檔案底部的 `## Comments` 標題之下

## 當技能說「發佈到議題追蹤器」時

在 `.scratch/<feature-slug>/` 下建立新檔案（必要時建立該目錄）。

## 當技能說「擷取相關工單」時

讀取所參照路徑的檔案。使用者通常會直接傳入路徑或議題編號。

## 尋路作業

供 `/wayfinder` 使用。**地圖（map）**是一個檔案，每張工單對應一個**子（child）**檔案。

- **地圖**：`.scratch/<effort>/map.md`（Notes / Decisions-so-far / Fog 本文）。
- **子工單**：`.scratch/<effort>/issues/NN-<slug>.md`，從 `01` 開始編號，問題寫在本文中。`Type:` 行記錄工單類型（`research`/`prototype`/`grilling`/`task`）；`Status:` 行記錄 `claimed`/`resolved`。
- **阻擋**：靠近頂部的 `Blocked by: NN, NN` 行。當它列出的每個檔案都是 `resolved` 時，該工單即為未被阻擋。
- **前線**：掃描 `.scratch/<effort>/issues/` 中開啟、未被阻擋且未被認領的檔案；編號最小者優先。
- **認領**：在進行任何工作之前，設定 `Status: claimed` 並儲存。
- **解決**：將答案附加在 `## Answer` 標題之下，設定 `Status: resolved`，然後將脈絡指標（要旨加連結）附加到 `map.md` 中地圖的 Decisions-so-far。
