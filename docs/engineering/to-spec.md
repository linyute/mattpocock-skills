## 它做什麼

`to-spec` 將你剛進行的對話轉成一份**[規格](https://www.aihero.dev/ai-coding-dictionary/spec)**，並以單一議題的形式發布到你的議題追蹤器。

它不會訪談你。當你使用它時，決策已經完成。所以它綜合已知的內容（來自對話串、程式碼庫、你的 `GLOSSARY.md` 與 ADR），而不開始新一輪的提問。規格記錄你已經做出的決策。它不是做新決策的地方。

## 何時使用

你輸入 `/to-spec` 來呼叫它；[代理程式](https://www.aihero.dev/ai-coding-dictionary/agent)不會自行取用。

當建構規模大到單一代理程式[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)容納不下，必須拆分到多個工作階段時使用。這就是全部的觸發條件：

| 你所處的位置 | 該執行什麼 |
| --- | --- |
| 你還沒決定任何事 | 先用 [grill-with-docs](https://aihero.dev/skills-grill-with-docs) |
| 已決定，且工作能放進一個[上下文視窗](https://www.aihero.dev/ai-coding-dictionary/context-window) | [implement](https://aihero.dev/skills-implement)：跳過規格 |
| 已決定，且工作橫跨數個工作階段 | `/to-spec`，然後 [to-tickets](https://aihero.dev/skills-to-tickets) |
| [wayfinder](https://aihero.dev/skills-wayfinder) 地圖已清晰 | `/to-spec #<map_issue>` |

## 先決條件

`to-spec` 將規格發布為議題，因此 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 必須先為此儲存庫設定追蹤器與分流標籤詞彙。兩種追蹤器都可以：像 GitHub 這樣的真實追蹤器，或位於 `.scratch/` 下的本機 markdown 檔案，後者無需額外設定即可運作。

## 規格是決策記錄

規格存在是因為上下文視窗會結束。你在[grilling](https://www.aihero.dev/ai-coding-dictionary/grilling) 期間確定了許多事：解決方案的形態、你爭論過的選擇，以及你刻意拒絕的事項。這一切都在你即將清除的一場對話中。規格保留了它。

所以規格不驗證也不決定任何事。它以你專案自己的詞彙記錄你決定了什麼，讓全新的工作階段不必你再次解釋就能接手工作。如果規格陳述了你從未說過的事，那就是缺陷。

## 先接縫，後文字

在寫任何東西之前，`to-spec` 會先勾勒功能將被測試的**接縫**，並與你確認。它偏好既有的接縫而非新的，並挑選它能挑到的最高接縫。一項變更理想的接縫數量是一個。

其他技能之後會使用這些談妥的接縫。[tdd](https://aihero.dev/skills-tdd) 只在你事先談妥的接縫上運作。[code-review](https://aihero.dev/skills-code-review) 依規格審查 diff，因此沒人同意過的接縫會成為審查發現。這兩個連結都透過這份文件。這就是為什麼你應該在這裡認真看待接縫的對話，而不是留到實作時。

## 常見問題

**`/to-prd` 去哪了？**
就是此技能，在 v1.1 重新命名。「Spec」現在是全程使用的唯一術語，舊的 `to-prd` slug 已不再運作，所以請以新名稱重新安裝。舊的詞彙被 *spec* 與 *tickets* 這一對取代。規格是目的地以及決定它的決策。[票證](https://www.aihero.dev/ai-coding-dictionary/ticket)是抵達那裡的步驟。如果你改變方向，刪除未完成的票證並保留規格。

**為什麼規格會得到 `ready-for-agent` 標籤？我不想讓代理程式依它實作。**
該標籤的意思是「不需要進一步分流」：文件已完整到足以讓代理程式依它工作。它標記的是輸入，不是工作指令。但輪詢 `ready-for-agent` 的 [AFK](https://www.aihero.dev/ai-coding-dictionary/afk) 代理程式看不出這個差別。它們會嘗試在一次執行中建構整份規格，而不是接手票證切片。這是此技能最常被回報的問題。在它改變之前，請在你的 AFK 代理程式提示中明確排除父規格，或在 `/to-tickets` 執行之後移除該標籤。

**為什麼不直接從 grilling 跳到 `/to-tickets`，略過規格？**
通常你應該這樣做。規格只在跨多個工作階段的工作上才值得多這一步。它的價值在於票證是用過即丟的，而規格不是。每張票證的大小以一個全新的上下文視窗為準，然後被刪除或關閉，而規格留下來，作為記錄其背後推理的唯一地方。在單一工作階段的變更上，這沒給你任何好處，還讓你為多出來的綜合步驟付出代價，而[模型](https://www.aihero.dev/ai-coding-dictionary/model)可能在其中偏離。從 grilling 直接去 `/implement`。

**我剛完成一張 wayfinder 地圖。要餵給它什麼？**
給它主地圖議題，`/to-spec #<map_issue>`，而不是個別的決策票證。[wayfinder](https://aihero.dev/skills-wayfinder) 產出的是散佈在地圖上的決策，不是交付物。`to-spec` 把它們收攏成一份可據以建構的文件。如果你把地圖直接丟進 `/implement`，就會失去這一步。

**規格是給我審查的，還是只給代理程式用的？**
主要是給代理程式，讀起來也是如此：完整、緊密且滿是參照。請讀接縫與範圍之外的部分。在這兩個地方，錯誤的決策現在抓出來最便宜，之後才發現代價最高。人們的確抱怨要讀完整份，而且沒有摘要模式。但如果規格讓你感到意外，那是 grilling 太淺；不是規格太長。

**票證開始後我要把規格凍結，還是讓代理程式改寫它？**
沒有任何機制讓它保持同步。實務上它是你當時所知內容的快照，而在實作教會你某些事的第一次，它就過時了。在工作發布之後，把它視為用過即丟。你的 `GLOSSARY.md` 與 ADR 才是設計來長久保存的檔案。如果你在實作期間學到應該長久保留的東西，放在那裡，而不是放在被編輯過的規格中。

**我的工作是重構或模組邊界，不是功能。範本適合嗎？**
比較不適合，這是已知的限制。範本大量依賴使用者故事，而這不適用於架構性的工作。你最終會圍繞著真正關於介面與不變條件的決策，寫出沒人要求的故事。請改用實作決策與測試決策的區段。透過 [grill-with-docs](https://aihero.dev/skills-grill-with-docs) 將持久的架構決策記錄為 ADR，而不是放在規格中。

**它會檢查追蹤器中的相關工作，或引用它所遵循的 ADR 嗎？**
兩者皆否。它會讀取並遵循所觸及區域的 ADR，但不會連結它們。它在寫入之前也不會在追蹤器中搜尋重疊的議題，因此規格可能重複別人已經提交的工作，且沒有任何東西警告你。如果該區域很繁忙，請先自己搜尋追蹤器。

**`/to-tickets` 讀不到我的規格：它一直截斷。**
追蹤器議題可能無法完整傳回非常大的規格，且沒有本機副本可用。要解決這點，不要在 `/to-spec` 與 `/to-tickets` 之間[清除](https://www.aihero.dev/ai-coding-dictionary/clearing)或[壓縮](https://www.aihero.dev/ai-coding-dictionary/compaction)。在同一個視窗中執行它們，`/to-tickets` 就永遠不必再次取得規格。

## 運作正常的跡象

- 它開始寫作，而不是問你新一輪的問題。
- 它在寫作前向你展示接縫，並盡可能提出最少的接縫。
- 它使用你專案的名詞，而不是通用的產品管理套話。
- 你記得做過其中的每一項決策。它沒有為了填滿某個區段而捏造任何東西。
- 範本中範圍之外的區段列出的是真實的事物。你拒絕的事項通常是頁面上最有用的幾行。

## 它的定位

`to-spec` 是主要建構鏈中的一步，但只在其多工作階段分支上：

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review → retro
```

在上游，[grill-with-docs](https://aihero.dev/skills-grill-with-docs) 做出此技能僅負責記錄的決策，而完成的 [wayfinder](https://aihero.dev/skills-wayfinder) 地圖在這裡加入鏈中。在下游，[to-tickets](https://aihero.dev/skills-to-tickets) 把規格切成曳光彈票證，供 [implement](https://aihero.dev/skills-implement) 建構。當你不確定哪個技能或流程適合時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你導引。
