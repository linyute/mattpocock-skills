# 工單追蹤器

> 調查時間為 2026-10，不保證是最新的。請以它作為入門，然後自行研究目前的選項：產品、價格、限制與 beta 版本變動很快。

工單追蹤器是工廠（factory）的人機介面。下列每種類型都是一個起點：閱讀它是什麼、工廠何時會選用它，然後依據[進一步研究](#進一步研究)中的問題檢查各範例。

## 類型

### 1. Git 主機追蹤器

內建於 git 主機的追蹤器，讓工單、分支與 PR 共用同一個產品、同一套權限模型與同一個身分。當工廠規模小、團隊本就生活在 git 主機上，或儲存庫是公開的時，會選用它。這是「全部放在 GitHub」的設計：git 主機的 CI 在無需黏合程式碼的情況下填入協調器（orchestrator）的位置。標籤是可靠的路由依據，因為狀態存在於另外的看板上。外部開發者在程式碼所在之處提交；非開發者需要帳號，所以意見回饋按鈕會透過 API 提交。自行代管的 git 主機自帶其追蹤器。

- [GitHub Issues](https://docs.github.com/en/copilot/concepts/agents/about-third-party-agents)：預設選項；可指派給 Copilot、Claude 與 Codex 代理程式。
- [GitLab Issues](https://about.gitlab.com/blog/how-to-use-a-work-item-created-trigger/)：由工作項目觸發的 Duo Agent Platform 流程。
- [Forgejo](https://forgejo.org/2026-10-release-v17-0/)：自行代管，相容 Actions。

待查證：哪些指派給代理程式的功能仍在預覽階段，以及哪些方案包含它們；原生代理程式會讀取之後的留言，還是只讀取指派當下的工單（截至 2026-10，Copilot 只在指派當下讀取）。

### 2. 代理程式原生開發追蹤器

獨立的 SaaS 追蹤器，供軟體團隊使用，把代理程式視為一等公民的被指派者，具備代理程式 API 與自己的程式設計代理程式。當產品、支援或設計人員排定工作、團隊本就生活在其中，或想要精緻的分流與規劃檢視時，工廠會選用它。即「Linear 工單」設計。狀態與工作流程是一等公民，所以「移到 Ready」是乾淨的觸發條件。代理程式以應用程式使用者的身分出現，由人員委派，且執行過程可以把進度串流回工單。這裡的原生代理程式是所有類型中最深入的，因此其中一個也可以部分填入協調器與執行器（runner）的位置。

- [Linear](https://linear.app/developers/agents)：最具代理程式形態的追蹤器。
- [Jira](https://support.atlassian.com/jira-software-cloud/docs/collaborate-on-work-items-with-ai-agents/)：由狀態觸發的代理程式；適合已在使用 Atlassian 的組織。
- [Shortcut](https://www.shortcut.com/help/integrations/using-ai-agents)：指派故事或在留言中提及代理程式。
- [YouTrack](https://www.jetbrains.com/youtrack/)：以程式碼表示的工作流程；可自行代管。

待查證：代理程式 API 的狀態（截至 2026-10，Linear 的為開發者預覽）；原生代理程式執行如何計量與定價；代理程式席位成本；代理程式 webhook 的確認期限；哪個方案解鎖面向客戶的表單；自行代管版本的終止支援日期。

### 3. 開源開發追蹤器

類似 Linear 的追蹤器，你可以在自己的基礎架構上執行，旁邊還有雲端版本。當資料必須留在內部（隔離網路、受管制）或使用者想在購買的同時閱讀並修補追蹤器原始碼時，工廠會選用它。依狀態、標籤與自訂屬性進行路由，運作方式與第 2 類大致相同；原生代理程式則較年輕。

- [Plane](https://developers.plane.so/dev-tools/agents/overview)：類似 Linear；每個應用程式有機器人使用者；代理程式在留言中回覆。
- [Huly](https://github.com/hcengineering/huly-selfhost)：整合式工作區，具備雙向 GitHub 同步；營運的堆疊很重。
- [OpenProject](https://www.openproject.org/)：成熟的傳統專案管理。

待查證：代理程式功能的狀態（截至 2026-10，Plane 的為 beta）；哪個版本包含訪客角色與接收表單；授權條款；自行代管堆疊的營運成本。

### 4. 通用工作工具

一種工作管理或文件工具，其資料庫或任務清單兼作追蹤器。當它服務於本就生活在其中的非工程團隊，或工單多半是內容、營運或研究而非程式碼時，工廠會選用它。表單是強項：任何拿到連結的人都能提交工單。路由依賴靈活的資料庫屬性，所以每個工廠都會發明自己的結構描述。開發者脈絡（diff、PR）在 git 主機上點一下即可到達。僅有 SaaS。

- [Notion](https://www.notion.com/help/custom-agents)：以資料庫作為追蹤器；代理程式在資料庫變更時觸發。
- [Asana](https://asana.com/product/ai/ai-teammates)：AI Teammates 接手被指派的任務。
- [ClickUp](https://clickup.com/brain/cloud-agents)：Cloud Agents 在任務討論串中回傳 PR。
- [Trello](https://developer.atlassian.com/cloud/trello/guides/rest-api/webhooks/)：看板與清單；webhook 加上 Butler 自動化。

待查證：webhook 的延遲與粒度（截至 2026-10，Notion 會批次處理內容更新，延遲一兩分鐘送達）；哪個方案包含代理程式。

### 5. 儲存庫原生追蹤器

工單以檔案形式（JSONL、Markdown）儲存在儲存庫中，由代理程式透過 CLI 或 MCP 伺服器編輯，並像程式碼一樣合併。當一位開發者在本機驅動代理程式並希望計畫放在 git 中，或作為一次執行在真正追蹤器旁的工作記憶體時，工廠會選用它。推送到 git 主機是唯一的觸發，所以協調器要比對檔案差異來找出變更了什麼。身分沿用 git 主機的。外部提交是一次提交或 PR，是所有類型中最弱的，因此一旦有其他人提交工單，工廠就會升級到 git 主機追蹤器。

- [Beads](https://github.com/steveyegge/beads)：帶有相依性追蹤的 JSONL，讓一次執行挑選下一張未被阻擋的工單。
- [Backlog.md](https://github.com/MrLesk/Backlog.md)：帶有 Kanban 檢視與 MCP 伺服器的 Markdown 任務。

### 6. 自行建構

工廠自己的應用程式把工單放在自己的資料庫中，通常與協調器放在一起。即「自有追蹤器」設計。當追蹤器*本身就是*產品（內部平台、面向客戶的支援工廠），或沒有現成模型適用時，工廠會選用它。觸發變成函式呼叫；下列問題中的每項特性都變成要撰寫並維護的程式碼，這就是此技能偏好購買的原因。帶有 webhook 的 [Airtable](https://airtable.com/developers/web/api/webhooks-overview) base 是半成品的中間地帶。

## 進一步研究

依據這些問題檢查每個候選項目。它們決定位置：

- **觸發（Triggers）**：哪些工單變更（建立、加標籤、狀態移動、指派、留言、提及）會發出協調器能轉為一次執行的 webhook 或事件？多快、粒度多細？
- **路由（Routing）**：一次執行可以讀取哪些標籤、狀態或欄位來得知它的種類（探索、實作、重工）？
- **討論串（Thread）**：人能在留言中回答代理程式嗎？該回覆會觸發下一次執行嗎？
- **身分（Identity）**：是否有 API 加上機器人身分，讓執行以自己的名義行事，且人能分辨代理程式與同事？機器人會佔用一個席位嗎？
- **原生代理程式（Native agents）**：工單能直接指派給代理程式嗎？是哪些代理程式、哪個方案、如何計量？它讀取什麼：指派當下的工單，還是整個討論串？
- **外部提交（Outside filing）**：工單來源或客戶如何建立工單：表單、電子郵件、聊天、API？哪個方案解鎖它？
- **代管（Hosting）**：僅有 SaaS，還是可自行代管，以及採用哪種授權？

答案存在於第一手資料中：API 與 webhook 參考文件（事件清單、承載內容、傳遞與重試規則）、代理程式或應用程式開發者文件、定價頁面與方案比較表，以及變更記錄或發行說明。優先採用這些，而不是部落格文章與比較網站。

最容易過時的優先：代理程式功能及其預覽或 beta 狀態、代理程式計量與點數價格、代理程式與表單的方案限制、速率限制，以及自行代管版本的併購、停止營運與終止支援日期。Webhook 事件清單與路由模型的變化較慢。

## 持久的陷阱

在依賴每一項之前，先確認它是否仍然成立：

- **GitHub 的 `GITHUB_TOKEN` 陷阱**：以預設 `GITHUB_TOKEN` 所做的變更不會觸發新的工作流程執行。透過對工單加標籤或留言來觸發下一次執行的那次執行，必須透過 GitHub App 權杖行事。
- **指派當下的脈絡**：某些原生代理程式只在被指派時讀取工單，所以之後的脈絡要放在 PR 上。
- **代理程式 webhook 期望快速確認**：協調器立即確認，事後才啟動執行。
- **通用工作工具中的批次 webhook** 會延遲送達；需要即時執行的工廠，應以屬性變更觸發，或改選其他類型。
