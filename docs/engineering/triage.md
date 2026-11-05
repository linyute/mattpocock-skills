## 功能說明

`triage` 負責處理專案議題追蹤器（issue tracker）上的議題。它讓每個議題依循一個由**分流角色（triage roles）**（類別角色與狀態角色）組成的小型狀態機流轉。每個議題最終會成為一份可交給代理程式的簡報、一個給回報者的具體問題，或是一個附有記錄原因的已關閉議題。

它只適用於**不是你建立**的議題。也就是原始的錯誤回報、外部傳入的功能請求，或是不請自來的外部 pull request：這些都是從外部進入追蹤器、維持回報者留下原樣的工作。由 [to-tickets](https://aihero.dev/skills-to-tickets) 產生的[工單（Ticket）](https://www.aihero.dev/ai-coding-dictionary/ticket)本來就已經可交給代理程式，若對它們執行 `triage`，只是白費功夫。規則很簡單：`/triage` 只用於外部傳入的議題，不用於你自己建立的議題。

它與手動加標籤的差別還在於：它先提出建議，然後等待。它會給出類別與狀態的判斷及其理由，以及它在程式碼庫中找到的內容，在你下達指示之前不會套用任何變更。

## 何時使用

輸入 `/triage`，然後用平常的語言描述你想做的事即可呼叫。[代理程式（agent）](https://www.aihero.dev/ai-coding-dictionary/agent)不會自行使用它。範例：「Show me anything that needs my attention」、「let's look at #42」、「move #42 to ready-for-agent」。

| 你手上有什麼 | 該用什麼 |
| --- | --- |
| 追蹤器裡滿是他人提出的原始回報 | `/triage` |
| 一個自己的粗略想法，尚未寫下任何內容 | [grill-with-docs](https://aihero.dev/skills-grill-with-docs) |
| 一段已確定的對話，要轉成[規格（spec）](https://www.aihero.dev/ai-coding-dictionary/spec) | [to-spec](https://aihero.dev/skills-to-spec) |
| 一份規格，要拆成可交給代理程式的工單 | [to-tickets](https://aihero.dev/skills-to-tickets) |
| 一個已確認的錯誤，需要找出根本原因而非貼標籤 | [diagnosing-bugs](https://aihero.dev/skills-diagnosing-bugs) |

## 先決條件

`triage` 會讀取並寫入你的議題追蹤器，因此必須先由 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 設定該追蹤器及其標籤詞彙。下列角色名稱是**標準名稱**。你的追蹤器中的標籤字串可能不同，由設定提供對應。如果你的追蹤器已經完全使用標準名稱，就不需要對應，也不需要任何設定。

追蹤器設定也決定外部 pull request 是否算作請求來源，以及誰算是外部人員。該旗標預設為關閉，設定流程也不再詢問。若要將 PR 納入範圍，請在 `docs/agents/issue-tracker.md` 中開啟它。

## 狀態機

每個經過分流的項目最終都只會有一個類別角色與一個狀態角色。類別有兩種：`bug`（有東西壞了）與 `enhancement`（新功能或改進）。狀態有五種：

| 狀態 | 意義 |
| --- | --- |
| `needs-triage` | 需要由你評估。未加標籤的議題通常先落在這裡。 |
| `needs-info` | 等待回報者回覆。他們回覆後會回到 `needs-triage`。 |
| `ready-for-agent` | 已完整規格化，並附有代理程式簡報。[AFK](https://www.aihero.dev/ai-coding-dictionary/afk) 代理程式可以接手。 |
| `ready-for-human` | 同樣的簡報，再加上代理程式無法處理的原因：需要判斷、外部存取權限、手動測試。 |
| `wontfix` | 已關閉，並記錄原因。 |

這就是全部的詞彙。每個項目只能有一個狀態角色的規則，讓查詢保持簡單。這些狀態也是此[技能（skill）](https://www.aihero.dev/ai-coding-dictionary/skill)被要求最多的部分。使用者曾要求為「已規格化但被另一個議題阻擋」的工作增加狀態、為等待未來觸發條件的工作增加 `deferred` 狀態，以及終端的 `implemented` 狀態。這些都尚未推出。請見下方的問題。

`wontfix` 有三種情況。差異很重要，因為其中只有一種會寫入知識庫：

| 關閉原因 | 會發生什麼 |
| --- | --- |
| 已經實作 | 留下一則留言，指向該功能所在之處。不會有任何內容進入 `.out-of-scope/`，因為這是已建構的功能，而非被拒絕的功能，在那裡放檔案會破壞去重檢查。 |
| 被拒絕的錯誤 | 禮貌地說明，然後關閉。 |
| 被拒絕的增強功能 | 在 `.out-of-scope/` 中建立一個檔案，並從關閉留言連結到它，然後關閉。 |

`.out-of-scope/` 為每個被拒絕的**概念**保存一個 markdown 檔案，而不是每個議題一個。每個檔案是一份簡短的設計文件，而不是資料庫中的一列。它說明什麼被拒絕、為什麼，並列出所有提出該請求的議題。`triage` 在評估任何內容之前，會先讀取整個目錄。它依概念而非關鍵字比對，因此「night theme」會對應到 `dark-mode.md`。找到相符項目時，它會向你顯示當初的決定，並詢問你是否仍然同意，而不是從頭再爭論一次該請求。

## 先驗證，再寫簡報

在任何[盤問（grilling）](https://www.aihero.dev/ai-coding-dictionary/grilling)之前，`triage` 會先檢查該主張是否成立。對於錯誤，它會依回報者的步驟重現。對於 PR，它會簽出分支並執行相關測試。然後它回報三種結果之一：

- 已確認，並附上程式碼路徑。
- 無法重現。
- 細節不足，無法嘗試。這是最強烈的 `needs-info` 訊號。

在同一輪中，它會針對程式碼庫再執行兩項檢查。**冗餘（redundancy）**檢查詢問該功能是否已經實作，並依領域概念而非回報者的用詞進行搜尋。**先前拒絕（prior rejection）**檢查詢問 `.out-of-scope/` 是否已經說過不行。兩項檢查成本都很低，任一項命中都會產生 `wontfix`。

所有這些工作都是為了讓一個產出物變得優良：**代理程式簡報（agent brief）**。這是議題移到 `ready-for-agent` 時 `triage` 張貼的結構化留言。`triage` 張貼之後，簡報就是合約，原始回報只是背景。簡報是**持久的**而非精確的，因為議題可能在程式碼持續變動的情況下，在 `ready-for-agent` 停留數週。所以簡報會指出型別、簽章與行為合約，絕不寫檔案路徑或行號。經確認的重現比猜測能產生強得多的簡報。

## PR 就是附帶程式碼的議題

如果追蹤器將外部 pull request 視為請求來源，它們會走同一套狀態機，使用相同的類別、狀態與轉換。狀態套用於差異內容（diff）。`ready-for-agent` 表示已附上簡報，代理程式應對程式碼採取下一步。`ready-for-human` 表示人員可以合併它。PR 上的簡報描述的是對現有差異還剩下什麼要做，而不是如何從零開始建構。

探索（discovery）只會顯示*外部* PR，因為協作者進行中的分支不是分流工作。該篩選只套用於探索。如果你明確指定某個 PR，無論作者是誰，`triage` 都會處理。

## 常見問題

**我執行了 `/to-spec` 和 `/to-tickets`，現在那些工單躺在那裡未經分流。要對它們執行 `/triage` 嗎？**
不用。它們已經可交給代理程式。`to-tickets` 在發佈時會套用 `ready-for-agent` 標籤，因此 AFK 執行器不需要再經過一輪就能接手。遇到這個問題的使用者執行了規格流程，卻在輸出上看到 `needs-triage`，結果他們的 AFK 執行器忽略了所有工單。`triage` 是外部傳入工作的入口匝道。規格流程是你自己發起工作的車道。兩者在 `ready-for-agent` 交會，而不是更早。

**既然有了 `to-spec` → `to-tickets` → `implement` 流程，`triage` 還有用嗎？**
只有在你有外部傳入的工作時才有用。`triage` 比該流程更早出現，且負責不同的工作：它處理別人提出的回報。如果追蹤器中的一切都來自你自己的規劃，你很少會用到它。如果你維護任何公開專案，或你的團隊會向你回報錯誤，這裡就是那些工作的起點。主要用途是接受外部貢獻者議題的開源儲存庫。

**代理程式嘗試套用 `ready-for-agent`，但 `gh` 說該標籤不存在。**
這是一個已知的未解決錯誤（[#616](https://github.com/mattpocock/skills/issues/616)）。`setup-matt-pocock-skills` 會把標籤詞彙寫入 `docs/agents/triage-labels.md`，但不會在你的追蹤器中建立這些標籤。請自行用 `gh label create` 或追蹤器的介面，一次性建立五個狀態標籤與兩個類別標籤，錯誤就會消失。該議題連結到一個社群提供、尚未合併的修正分支。

**五個狀態不夠用。那 blocked、deferred 或 implemented 呢？**
這是此技能被提出最多次的缺口。它有三種形式：

- 一個已完整規格化、但等待另一個議題關閉的議題（[#139](https://github.com/mattpocock/skills/issues/139)）。回報者表示，在那種情況下 `ready-for-agent`「技術上是對的」但具誤導性，因此代理程式接手後會卡住。
- 已規劃但等待某個觸發條件的未來工作，因此目前尚無法執行（[#297](https://github.com/mattpocock/skills/issues/297)）。
- 一個用於「已實作，等待驗證」的終端狀態。沒有它，AFK 執行器可能會再次將已完成的工單排入佇列。

阻擋（blocked）的情況已被認定為真實需求，但名稱尚未決定（`blocked` 或 `paused`）。這些都尚未推出。作為替代做法，人們會在類別旁邊新增儲存庫本地的額外標籤。這樣狀態欄位就能保有準確的值，但技能並不知道這個額外標籤。有一個社群分叉（fork）更進一步，新增了 `needs-slicing`、`tracking` 與工作量標籤。那樣可行，但它屬於該分叉，而不是此技能。

**這和 `/diagnosing-bugs` 有什麼不同？**
這裡的驗證步驟刻意保持淺層。它回答的是「這是真的嗎，大致在哪裡」，並不尋找根本原因。如果錯誤在幾分鐘內無法依回報者的步驟重現，請使用 `needs-info`，或者如果你想立刻調查，請使用 [diagnosing-bugs](https://aihero.dev/skills-diagnosing-bugs)。兩個技能的文字目前都沒有提到對方。有使用者回報了這個缺口，目前仍未解決。

**我可以把它指向整個待辦清單，然後讓它自己跑嗎？**
你可以這樣要求，但要留意它讀取了什麼。「顯示需要關注的項目」這一輪是用於*挑選*的低成本列表。你挑選一個議題，然後 `triage` 才會為該議題收集完整的[脈絡（context）](https://www.aihero.dev/ai-coding-dictionary/context)。如果你一次對二十個議題執行，代理程式可能會在不告知你的情況下，把那份低成本列表當作唯一證據。該列表會回傳議題本文，但不包含留言。有一位使用者正好遇到這個情況。三個議題原本已經有一則寫著「already fixed, recommend closing」的留言，結果三個都得到了新的代理程式簡報。進行批次處理時，請明確說明它必須讀取每個議題的留言。

**它能搭配 Linear，或 GitHub Issues 以外的工具嗎？**
可以。追蹤器是設定，而非寫死的假設。人們用它搭配 Linear（透過 `linear` CLI）、GitLab，以及 `.scratch/` 下的純 markdown 檔案。常見的分工是用 Linear 管理議題與規劃，用 GitHub 管理程式碼與 PR。如此一來，寫著「issue tracker」的技能會對應到 Linear，寫著「PR」的技能則對應到 GitHub。本地 markdown 追蹤器有一個尚未解決的範本錯誤：產生的檔案可能包含兩次驗收條件，一次在最上層，一次在代理程式簡報內（[#200](https://github.com/mattpocock/skills/issues/200)）。

## 運作正常的跡象

- 它處理的每個項目最終都只有一個類別角色與一個狀態角色，不會是零個，也不會有兩個互相衝突的狀態。
- 它給你一份附有理由的建議，然後停下來。它不會重新標記議題就繼續往下走。
- 在任何項目進入 `ready-for-agent` 之前，它已重現該錯誤，或已簽出並執行該 PR。
- 它撰寫的簡報指出型別與行為，不含檔案路徑與行號。
- 當你六個月前拒絕的請求再次出現時，它會告訴你並引用當初的理由，而不是再分流一次。
- 它張貼的每則留言都以 `> *This was generated by AI during triage.*` 開頭。

## 在流程中的位置

`triage` 是一條**入口匝道**，不是主鏈中的一個步驟。主流程從你自己的想法出發（grill、spec、tickets、implement、review）。`triage` 是處理他人而來工作的平行車道。兩條車道終點相同：一個標記為 `ready-for-agent` 並附有簡報的議題。[implement](https://aihero.dev/skills-implement) 接手它的方式，與接手 [to-tickets](https://aihero.dev/skills-to-tickets) 產生的工單相同。當某個請求在 `triage` 能為它寫簡報之前需要更多細節時，`triage` 會同時執行 [grilling](https://aihero.dev/skills-grilling) 與 [domain-modeling](https://aihero.dev/skills-domain-modeling)，一次一輪問題，讓它在你做出決定的同時，把決定記錄在 `GLOSSARY.md` 與 ADR 中。當你不確定自己在哪條車道時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你指路。
