## 功能說明

`retro` 回顧一次程式設計[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)，並建議如何改進 agent 的**[環境](https://www.aihero.dev/ai-coding-dictionary/environment)**，讓下一次執行更順利。它會讀取工作階段自身的紀錄（預設為目前的工作階段，或你在工作階段日誌中指定的某一個）。它找出 agent 遇到困難的時刻，並給你一份候選修正清單，依嚴重程度由高至低排列。

它改變的是環境，而不是程式碼。以 agent 出貨的那個錯誤、它花了二十次[工具呼叫](https://www.aihero.dev/ai-coding-dictionary/tool-call)才找到的檔案，或審查者漏掉的規則為例。`retro` 不會直接修正其中任何一個。它會問儲存庫中是什麼讓這些事發生，並提出能在下次防止它們的檢查、指標或標準。它也只提出建議。在你選定候選項目之前，什麼都不會改變。

## 何時使用

你需要輸入 `/retro` 來呼叫它，agent 不會自行取用。

在比預期更困難的工作階段結束時使用它。例如，agent 找某樣東西找太久、犯了工具本可抓到的錯誤，或需要它無法取得的資訊。順利的工作階段能教的東西很少，發現都來自困難的那些。如果你想對該工作階段所產出的程式碼下判斷，請改用 [code-review](https://aihero.dev/skills-code-review)。

## 發現會落在哪裡

每個候選項目都屬於一個類別，而類別決定修正放在哪裡：

| 工作階段中出了什麼問題 | 用什麼修正 |
| --- | --- |
| Agent 花了很長時間才找到某個檔案或事實 | 從它已經會讀的檔案出發的**導覽指標** |
| 它犯了工具本可抓到的錯誤 | **[自動化檢查](https://www.aihero.dev/ai-coding-dictionary/automated-check)**：lint 規則、型別、測試、pre-commit hook、CI 工作 |
| 審查者漏掉了一個判斷性的錯誤 | 在 `CODING_STANDARDS.md` 中為審查者 agent 加一條規則 |
| `AGENTS.md` 或 `CLAUDE.md` 很龐大 | 把其中的引導內容移出，放到標準或檢查中 |
| 某次工具呼叫相對於它回傳的內容太昂貴 | 精簡該工具，或換掉它 |
| 引導檔案充斥著不會改變任何事的行 | 刪除這些**無效行（no-ops）** |
| Agent 需要它無法取得的資訊 | 擴大它的存取權：把開發伺服器日誌導出到檔案、提供對某項服務的唯讀存取 |

主導的概念是，標準屬於**審查者**，而不是實作者。實作的 agent 承受最大的情境壓力，因為它要探索、寫程式碼並對失敗進行除錯。審查的 agent 只拿到一份差異，沒有其他。所以新規則要放在有餘裕套用它的地方，也就是審查。它絕不會放進 [AGENTS.md](https://www.aihero.dev/ai-coding-dictionary/agents-md)，因為那會載入每個工作階段的[情境視窗](https://www.aihero.dev/ai-coding-dictionary/context-window)，無論是否相關。

在 `retro` 寫下任何規則之前，它會先對違規進行分類。**機械性**違規（被禁止的 API、匯入形式、檔案位置規則）會得到確定性的檢查，因為檢查可以失敗，而標準檔案中的一句話不行。只有真正的判斷性問題（沒有任何 linter 能強制執行的）才會成為文字。如果儲存庫完全沒有防護（沒有 pre-commit hook，也沒有執行 lint、型別檢查與測試的 CI 工作），`retro` 會將其本身回報為一項發現。

## 常見問題

**它會自己寫 lint 規則，還是等我同意？我可以讓它在每次工作階段後都執行嗎？**

它會等待。`retro` 只提出建議。在你選定候選項目之前什麼都不會改變，所以它不會手動編輯任何東西，也不會自動安裝任何 hook。這是刻意的。有位使用者在「被會阻擋好變更的自動 hook 燒過」之後，正是要求了這一點。決定什麼值得永久檢查需要判斷力，所以這個 skill 保持[人在迴圈中](https://www.aihero.dev/ai-coding-dictionary/human-in-the-loop)，並由使用者呼叫。有些使用者確實在每次實作執行後執行它。但順利的工作階段能教的東西很少，所以每次工作階段後都執行，大多只會產出沒人需要的規則。沒有試執行（dry-run）模式。被提出的檢查就跟任何其他程式碼一樣，所以在讓它阻擋合併之前，請先對儲存庫試跑看看。

**這樣不會永遠堆積 lint 規則嗎？它會建議移除其中一條嗎？**

部分會，而這是它最弱的地方。它可以移除文字：引導檔案中的無效行，以及 `AGENTS.md` 或 `CLAUDE.md` 中本應放在標準或檢查的引導內容。當檔案很龐大時，它會標記這些以供刪除。它是依據它所讀的那一個工作階段來判斷，所以請把每一項都視為刪除測試的候選，而不是定論。它不會稽核它上個月提出的 lint 規則、hook 或 CI 工作。它只看到一個工作階段，所以無法告訴你某條規則現在觸發得太頻繁，或背後的錯誤已經消失。你仍然必須自己修剪檢查。一條對好程式碼不斷觸發的規則，就是該移除它的徵兆。

**它不會為了填滿類別而編造通用的建議嗎？**

這是對它最強烈的批評。有位使用者發現「工作一完成，AI 往往會忘記工作階段中段的掙扎，並為了滿足 retro 的類別而編造通用的建議。」每個候選項目都必須來自工作階段自身的紀錄，所以建議是針對該工作階段的。這有成本也有好處。它很少編造不相關的東西，但可能過度看重這一個工作階段所圍繞的主題。請捨棄任何你無法追溯到特定時刻的候選項目。也請把嚴重程度的排序視為初稿，因為安靜卻昂貴的錯誤，排名可能低於吵鬧卻便宜的錯誤。

**我的工作階段很長。現在就執行，還是重新開始？**

預設會審查目前的工作階段。這是最佳情況，因為掙扎仍在情境視窗中。如果工作階段已離開[智慧區](https://www.aihero.dev/ai-coding-dictionary/smart-zone)，請[清除](https://www.aihero.dev/ai-coding-dictionary/clearing)它，並讓全新的 `/retro` 指向工作階段日誌中的前一個工作階段。

**Agent 一直犯同樣的錯誤。我應該在 `CLAUDE.md` 加一行嗎？**

通常不要，而且 `retro` 對這點的反對比任何其他事都強烈。`CLAUDE.md` 中的一行會載入每個工作階段，讓檔案中其他所有內容的份量變輕，並隨著程式碼變化而過時。如果錯誤是機械性的，修正就是會失敗的檢查。如果是判斷性的，就放進審查者會讀的程式碼標準。`AGENTS.md` 與 `CLAUDE.md` 是用來放導覽指標的，除此之外很少有別的。基於同樣的理由，`retro` 不是[記憶系統](https://www.aihero.dev/ai-coding-dictionary/memory-system)。它不儲存發生了什麼。它改變環境，讓錯誤不會再次發生。

**我的設定提到 `CODING_STANDARDS.md`，但我沒有這個檔案。它從哪來？**

沒有任何 skill 附帶這個檔案。第一次有工作階段發現給審查者的判斷性規則時，`retro` 會提議建立它。在你接受之後，[code-review](https://aihero.dev/skills-code-review) 會讀取它。你已有的任何其他標準文件，例如 `CONTRIBUTING.md`，運作方式也相同。

**它與 `improve-codebase-architecture` 有何不同？**

輸入不同。[improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) 只需要程式碼，並尋找對它的結構性改進。`retro` 需要工作階段歷史，並改進 agent 工作所在的環境，而不是程式碼。兩者都會用到；彼此無法取代。

## 運作正常的跡象

- 每個候選項目都指回工作階段中的特定時刻，而不是通用的最佳實務。
- 重複的錯誤變成會失敗的檢查，而你的 `AGENTS.md` 隨時間變得更短，而不是更長。
- 如果某項檢查本來就存在但沒有連接，發現會是把它接上，而不是提議建立新的。
- 同類任務的下一個工作階段能更快找到所需的東西。

## 定位

`retro` 是主要鏈的最後一步，在這裡你檢視整條鏈進行得如何：

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review → retro
```

在值得學習的建構之後執行它，可在同一個工作階段中，或指向該工作階段的日誌。順利的建構之後可以跳過它。

- [code-review](https://aihero.dev/skills-code-review) 是 `retro` 最常調整的審查者 agent。新的程式碼標準會放在它的標準軸讀取的地方。
- [writing-for-agents](https://aihero.dev/skills-writing-for-agents) 為 `retro` 提出的每個引導檔案與 skill 設定寫作風格，而 `retro` 會在開始之前載入它。

當你不確定情況需要哪個 skill 時，[ask-matt](https://aihero.dev/skills-ask-matt) 會在整組 skills 之間為你導路。
