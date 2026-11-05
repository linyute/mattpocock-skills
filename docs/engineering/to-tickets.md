## 功能說明

`to-tickets` 接收一份計畫、一份[規格（spec）](https://www.aihero.dev/ai-coding-dictionary/spec)，或你目前所在的對話，並將其拆解成議題追蹤器上的一組**[工單（tickets）](https://www.aihero.dev/ai-coding-dictionary/ticket)**。每張工單都會宣告它的**阻擋邊（blocking edges）**：必須先完成才能開始這張工單的其他工單。

每張工單都是一個**曳光彈（tracer bullet）**：一條貫穿變更所有層級（結構描述、API、UI、測試）的狹窄但完整的路徑，一旦合併就能單獨展示。這正是此技能與顯而易見的拆分方式不同之處，後者是一次切一層，最後再整合。它也會把每張工單的大小調整到能放進單一全新的[脈絡視窗（context window）](https://www.aihero.dev/ai-coding-dictionary/context-window)，因為接手工單的[工作階段（session）](https://www.aihero.dev/ai-coding-dictionary/session)從未看過你的規格。

## 何時使用

輸入 `/to-tickets` 即可呼叫。[代理程式（agent）](https://www.aihero.dev/ai-coding-dictionary/agent)不會自行使用它。

| 你的處境 | 該執行什麼 |
| --- | --- |
| 你有一個規格議題，且建構需橫跨多個工作階段 | `/to-tickets`，或 `/to-tickets #<spec_issue>` |
| 計畫只存在於對話中，從未寫成文件 | `/to-tickets` 直接讀取對話串，不需要規格 |
| 整個變更能放進一個脈絡視窗 | [implement](https://aihero.dev/skills-implement)，跳過工單 |
| 什麼都還沒決定 | [grill-with-docs](https://aihero.dev/skills-grill-with-docs)，然後 [to-spec](https://aihero.dev/skills-to-spec) |
| 一張 [wayfinder](https://aihero.dev/skills-wayfinder) 地圖已清空 | 先用 [to-spec](https://aihero.dev/skills-to-spec) 收合地圖，再 `/to-tickets` |

`to-tickets` 產生的工單依其建構方式就已可交給代理程式。不要對它們執行 [triage](https://aihero.dev/skills-triage)。Triage 是用於他人傳入的工作。

## 先決條件

`to-tickets` 會發佈到追蹤器，因此 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 必須已為此儲存庫設定好追蹤器，以及分流標籤詞彙。兩種都可以：像 GitHub 或 Linear 這樣的真實追蹤器，或是 `.scratch/` 下的本地 markdown 檔案（不需要額外設定）。

## 曳光彈，而非分層

**水平（horizontal）**切片只交付變更的一層。在每一層都合併之前什麼都無法運作，而且每張工單的驗收條件都必須觸及由另一張工單負責的工作。**垂直（vertical）**切片（曳光彈）一次交付貫穿所有層級的一條薄路徑，因此可獨立驗證，並擁有它所評分的一切。

這是人們最常違反的規則。有一個團隊執行了一疊依層級切分（語料、生產者、聚合器、選擇器）的 26 張工單，結果每關閉一張工單大約要執行二十次代理程式，其中約四分之三是重工。他們自己的事後檢討把每一類失敗都追溯到水平切分，而不是實作本身。

在發佈任何內容之前會發生兩件事。`to-tickets` 會尋找前置重構（prefactoring，即「先讓變更變容易，再做容易的變更」原則），並將該工作排在最前面。然後它以編號清單呈現拆解結果，並就此向你提問：粒度是否恰當、阻擋邊是否真實、是否有任何應合併或拆分之處。在你核准之前，沒有任何內容會進入追蹤器，而那個提問環節正是你提出異議的地方。

## 阻擋邊

邊才是此產出物的重點。依追蹤器不同，它們以兩種方式運作：

| 追蹤器 | 邊存放的位置 | 你如何處理 |
| --- | --- | --- |
| 本地 markdown | 每張工單一個檔案內的文字，位於 `.scratch/<feature>/issues/<NN>-<slug>.md`，依阻擋者優先編號 | 由上而下，手動處理 |
| 真實追蹤器（GitHub、Linear） | 原生阻擋連結，或追蹤器支援時的子議題 | 任何阻擋者皆已完成的工單都位於**前線（frontier）**，可以被領取 |

無論哪種方式，邊都存在於工單中。追蹤器只決定是否有任何東西能平行地依據它們行動。`to-tickets` 產生產出物；執行它（一次一個工作階段，或一整群）是你的工作，不是此技能的工作。

## 大範圍重構的例外

有一種形態會打破曳光彈規則。**大範圍重構（wide refactor）**是單一機械式變更（重新命名欄位、為共用符號重新指定型別），其**影響範圍（blast radius）**涵蓋整個程式碼庫。一次編輯就會弄壞數千個呼叫位置，因此沒有任何垂直切片能在綠燈狀態下合併。

`to-tickets` 改以**擴張—收縮（expand–contract）**方式排序：

- **擴張（Expand）**：在舊形式旁新增新形式，讓一切都不會壞。
- **遷移（Migrate）**：依影響範圍（每個套件、每個目錄）分批移動呼叫位置，每批一張工單，每張都被擴張工單阻擋。CI 保持綠燈，因為舊形式仍然存在。
- **收縮（Contract）**：一旦不再有呼叫者，就刪除舊形式，該工單被每一個遷移批次阻擋。

若連批次本身也無法單獨維持綠燈，它們會共用一個整合分支，並全部阻擋最後一張整合並驗證工單。CI 只需要在該工單時是綠燈。

## 常見問題

**一個三行的變更，它產生了十二張工單。**
過度拆解是此技能最常被回報的問題，許多使用者都遇到。[模型（model）](https://www.aihero.dev/ai-coding-dictionary/model)預設使用原子單位，並失去了能讓它們有意義的分組。提問環節就是修正此問題的地方。要求它合併工單，它就會合併。同時也有下限。如果整個變更能放進一個脈絡視窗，你根本不需要此技能。直接使用 [implement](https://aihero.dev/skills-implement)。

**工單變成一層一張：所有結構描述在一張，所有 API 在另一張。**
這正是垂直切片規則所要對抗的失敗，而此技能有時仍會產生這種結果。在提問環節對每張工單問一個問題就能抓到：完成後我能展示什麼？答不出來的工單就是水平切片。有些人因此在每張工單加上一行「展示路徑（demo path）」，並回報這能讓模型傾向垂直切片。

**在 GitHub 上，工單沒有被建立為規格議題的子議題。**
這在十幾次執行與多個模型中都被回報過，[最完整的是議題 #554](https://github.com/mattpocock/skills/issues/554)。已修正：`to-tickets` 現在會讓每張工單成為其來源議題的子議題，且 GitHub 追蹤器範本提供了指令（`gh issue create --parent <n>`，需要 `gh` 2.94+）。請重新執行 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 以更新較舊的 `docs/agents/issue-tracker.md`。

**「Blocked by」被寫進議題本文，而不是真正的阻擋連結。**
這是同一類問題，[在議題 #513 中回報](https://github.com/mattpocock/skills/issues/513)，其中代理程式甚至聲稱 GitHub 根本沒有原生的阻擋關係。其實有：`gh issue create --blocked-by 12,15`。因為此技能會先發佈阻擋者，所以建立時它們的編號一定可用。本文文字應該是沒有原生邊的追蹤器的後備方案，而不是預設。當邊是原生的時，工單範本現在會省略 `## Blocked by`。

**本地工單放在哪裡？v1.1 的說明寫的是根層級的 `tickets.md`。**
確實是那樣，而且那是個錯誤。單一共用檔案也會在平行代理程式寫入時造成競爭條件。本地模式現在為每張工單寫一個檔案，位於 `.scratch/<feature-slug>/issues/<NN>-<slug>.md`，依相依順序排列，符合本地追蹤器範本原本就描述的版面配置。`NN` 前綴是真正的工單 ID，所以 `/implement 03` 可以運作，而不必重新輸入很長的標題。

**它在嘗試讀取我的規格時一直被截斷。**
非常大的規格可能超出追蹤器議題能乾淨回傳的量。由於沒有本地副本可以退而求其次，代理程式會花費[工具呼叫（tool calls）](https://www.aihero.dev/ai-coding-dictionary/tool-call)反覆擷取區塊，卻始終讀不到結尾。不要在 `/to-spec` 與 `/to-tickets` 之間[清除（clear）](https://www.aihero.dev/ai-coding-dictionary/clearing)或[壓縮（compact）](https://www.aihero.dev/ai-coding-dictionary/compaction)。在同一個脈絡視窗中執行兩者，代理程式就永遠不必把規格再取回來。

**驗收條件什麼也評不了：有些在任何工作完成之前就通過了。**
範本要求寫出條件，卻沒說它們是否可能失敗，所以才會發生這種事。有三種形態反覆出現：在基準提交就已成立的條件、只有另一張工單的工作才能滿足的條件，以及只是重述請求而非由產出物推導而來的條件。垂直切分能預防大部分情況，因為交付新行為的切片依其構成，在基準提交時必然失敗。手動檢查仍然值得做。對每項條件，說出能證明它為假的觀察，並確認它在實作者起始的提交上確實失敗。

**工單已發佈。我要怎麼實際執行它們？**
此技能止於產出物，且沒有自動派送模式。派送是手動的：查看看板，數出沒有未結阻擋者的工單，然後開啟同樣數量的代理程式工作階段。給每張工單一個全新的脈絡，並在它們之間清除。[implement](https://aihero.dev/skills-implement) 在完成時，無論在 GitHub 或本地 markdown，都無法可靠地關閉或勾選工單，所以你要自己更新工單的狀態。

## 運作正常的跡象

- 每張工單都有「完成後我能展示什麼？」的答案，且答案是行為，而不是某一層。
- 在發佈任何內容之前，清單以編號形式回到你手上，且每項都附有「Blocked by」一行。
- 位於最上方的工單沒有阻擋者，可以立即開始。
- 工單本文中沒有任何檔案路徑或行號，除非是原型所產生的程式碼片段。
- 每張工單讀起來，都像是全新的工作階段在你不在場的情況下也能完成的東西。
- 前置重構（若有找到）排在順序的最前面，而不是混在功能工單中。

## 在流程中的位置

`to-tickets` 是主要建構鏈中的一個步驟：

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review → retro
```

上游是 [to-spec](https://aihero.dev/skills-to-spec)，它交給此技能一份已確定的規格來切分。請將兩者保持在同一個脈絡視窗中，兩者之間不要清除。下游是 [implement](https://aihero.dev/skills-implement)，它每個全新工作階段建構一張工單，驅動 [tdd](https://aihero.dev/skills-tdd) 進行測試，並以 [code-review](https://aihero.dev/skills-code-review) 收尾。[implement-spec](https://aihero.dev/skills-implement-spec) 是另一條往下的路。它將相同的阻擋邊當作任務圖來讀取，並在單一整合分支上平行建構每張就緒的工單。當你不確定哪個技能或流程適合時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你指路。
