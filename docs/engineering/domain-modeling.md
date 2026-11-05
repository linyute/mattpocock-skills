## 功能說明

`domain-modeling` 在你設計的同時，建立並磨利專案的**通用語言（ubiquitous language）**。它會質疑與詞彙表衝突的用語，在你使用模糊字眼時要求更精確的詞，並以具體情境測試某個關係，直到邊界明確為止。

它是**主動式**的規範，不是被動式的。任何技能都可以讀取 `GLOSSARY.md` 來借用其詞彙。此技能則用於你正在*變更*模型的時候，這也是它會打斷你的原因。它在你敲定某個用語的當下，也就是對話進行中，就把該用語寫進 `GLOSSARY.md`，而不是在最後才產生一份整齊的詞彙表。在最後才寫的詞彙表只是一個[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)的摘要；內嵌式的版本才是工作階段的產出。

## 何時使用

輸入 `/domain-modeling`，或在任務適合時由代理程式自動使用。實務上，自動叫用是此技能最弱的部分。當 `grill-with-docs` 或 `wayfinder` 指示載入它時，[模型](https://www.aihero.dev/ai-coding-dictionary/model)常常載入 `grilling` 而略過這個。如果一個 [grilling](https://www.aihero.dev/ai-coding-dictionary/grilling) 工作階段跑完，`GLOSSARY.md` 在結束時卻沒有變動，就是發生了這種情況。請連同另一個技能一起，以名稱叫用它。

當問題出在*用詞*時使用：

| 情況 | 做法 |
| --- | --- |
| 兩個人對「cancellation」的理解不同 | `domain-modeling`：挑選標準用語，把另一個列在 `_Avoid_` 之下 |
| 「Account」在三個檔案中擔任三種工作 | `domain-modeling`：把它拆成 Customer 與 User |
| 你剛做了一個難以回復的架構選擇 | `domain-modeling`：若該選擇達到門檻，它會提議建立 ADR |
| 問題出在模組的*形狀*：接縫該放哪、介面有多深 | [codebase-design](https://aihero.dev/skills-codebase-design) |
| 你想在建構之前把整個計畫拷問一遍 | [grill-with-docs](https://aihero.dev/skills-grill-with-docs)，它在底層驅動此技能 |
| 你想查詢某個用語，而不是變更它 | 不需要任何技能。讀取 `GLOSSARY.md`。它只是個檔案。 |

## 先決條件

事前不需要任何東西。技能會寫入兩個地方，並且都是延遲建立：

- 儲存庫根目錄的 **`GLOSSARY.md`**。技能在你敲定第一個用語時建立它。若儲存庫根目錄有 `GLOSSARY-MAP.md`，則用語會改寫入該對應檔所指向的各情境專屬 `GLOSSARY.md`。
- **`docs/adr/`**。技能在第一個達到門檻的 ADR 出現時建立它。

開始之前不需要預先存在任何東西，技能也不會預先建立任何東西。

## 兩種產出物，兩種門檻

詞彙表與 ADR 的門檻不同。此技能的大多數麻煩都來自把兩者混為一談。

| | `GLOSSARY.md` | `docs/adr/NNNN-slug.md` |
| --- | --- | --- |
| 內容 | 用語。一個事物**是**什麼，用一兩句話說明，被拒絕的同義詞列在 `_Avoid_` 之下 | 一項決策，用一到三句話：背景、選擇、理由 |
| 寫入門檻 | 一個模糊的用語變成了標準用語 | **三者皆須**：難以回復、缺乏背景時令人意外、是真正取捨的結果 |
| 寫入時機 | 內嵌式，在用語敲定的當下 | 由技能提議，而非預設寫入 |
| 絕不包含 | 實作細節、[規格](https://www.aihero.dev/ai-coding-dictionary/spec)、草稿區、一般程式設計概念 | 本次工作階段所做每個選擇的日記 |

只要未通過 ADR 三項測試之任一，就不寫 ADR。容易回復的決策直接回復即可；不令人意外的決策沒人會問；沒有真正替代方案的決策，只是記錄你做了顯而易見的事。

`GLOSSARY.md` 的規則最為重要，因為它是實務上最容易被破壞的。**它是詞彙表，僅此而已。** 若不加控管，模型會把「寫入 `GLOSSARY.md`」視為許可，把你給的每個答案都持久化，檔案就變成一份不斷增長的規格。這是此技能最常被回報的問題，在多個模型上都有出現。

## 交叉參照，以及它在哪裡停止

當你陳述某個東西如何運作時，技能會檢查程式碼並指出任何矛盾。*「你的程式碼會取消整張 Order，但你剛才說可以部分取消，哪一個才對？」* 技能會在變更任何一方之前，先大聲讓語言與程式碼達成一致。

它只對**程式碼**以及已提交的 `GLOSSARY.md` 與 ADR 做交叉參照，不涉及其他。它不搜尋你的議題追蹤器。如果你的團隊數月前在一個已關閉的 issue 中爭論並解決了命名衝突，技能仍會把它當成新問題再次提出。目前有[一項公開的請求](https://github.com/mattpocock/skills/issues/717)要修正此事。在那之前，因應方式是把指示寫在你自己的 `docs/agents/domain.md` 中，技能本來就會讀取它。

## 常見問題

**我的 `GLOSSARY.md` 有 500 行。1,000 行。3,000 行。該怎麼辦？**
大小只是症狀。原因是檔案吸收了本來就不屬於詞彙表的實作細節與決策。修正方式是下一個直接的指示：`/grill-with-docs make my GLOSSARY.md more concise and remove any implementation details from it`。對臃腫的檔案執行它，大部分內容都會消失。只有在檔案已精簡、卻仍涵蓋兩個讀者不想同時掌握的領域時，才用 `GLOSSARY-MAP.md` 來拆分。拆分臃腫的檔案只會得到好幾個臃腫的檔案。技能在這方面的指引還不夠強，無法從一開始就防止增長，追蹤此事的 issue 仍未解決。

**為什麼是 `GLOSSARY.md` 而不是 `CONTEXT.md`？**
在 1.3.0 之前它是 `CONTEXT.md`（以及 `CONTEXT-MAP.md`）。該檔案是詞彙表，僅此而已，所以 `GLOSSARY.md` 如實說明，而且如一位讀者所說，「在 AI 代理程式的世界裡，一切都是[脈絡](https://www.aihero.dev/ai-coding-dictionary/context)」。如果你的儲存庫仍有 `CONTEXT.md`，請重新執行 `/setup-matt-pocock-skills`：它會提議以 `git mv` 重新命名該檔案並更新 `docs/agents/domain.md`。這套技能中的每一個都會尋找 `GLOSSARY.md`，所以保留舊名稱意味著得修補全部技能。

**`/ubiquitous-language` 去哪了？**
它被移除了，而不是被棄用。它的工作移到了 `domain-modeling`，後者持續維護整個模型，而不是從一次對話中傾倒出一份詞彙表。詞彙的強制執行現在更重要，而不是更不重要。它在 grilling、分流與繪圖的底層執行，而不是你得記得去做的獨立步驟。

**如何為沒有詞彙表的程式碼庫建立一份？**
明確地要求，而不是等它慢慢累積。`/grill-with-docs help me scaffold my existing repo with a GLOSSARY.md` 是文件記載的路徑。預期會有一場很長的拷問。有一位使用者回報在檔案成形之前被問了超過 50 個問題。在既有（brownfield）儲存庫上，偶然使用建立詞彙表的速度太慢了。

**我可以保留領域模型，並使用自己的 ADR 格式嗎？**
目前無法乾淨地做到。詞彙表的部分與 ADR 的部分隨附於同一個技能，因此已有既定 ADR 慣例（不同的範本、不同的位置、不同的命名）的團隊，會拿到與其內部風格衝突的指示。目前的選項是把技能複製到本機並編輯，或在你儲存庫自己的代理程式文件中覆寫 ADR 慣例。把兩者拆開是[一項公開的請求](https://github.com/mattpocock/skills/issues/557)。

**詞彙表真的值回票價嗎？它是多一個要審查的產出物，而且可能過時。**
有時並不值得。DDD 越接近實作就越沒用。回報在上游，在命名與概念對齊，而不在聚合（aggregate）與分層儀式。同義詞控管在命名邊界很重要：模組名稱、資料表名稱、狀態列舉、issue 標題、CLI 命令。在一般散文中則重要性低得多。另有一種反對意見認為，領域用語壓縮的是已經共享這些用語的*人與人之間*的溝通，而代理程式對白話英文描述的反應是一樣的。依這種讀法，詞彙表的價值在於讓你與審查者與代理程式正在做的事保持一致，而不是讓代理程式變得更好。對於一天就能完成的建構，略過它。而且，未經審查、由代理程式撰寫的詞彙表比沒有更糟：它會充滿自信的主張，後續工作階段卻把它們當成真的。

**它能幫我把模糊的提示詞轉成領域語言嗎？**
不能，也沒有計畫做這樣的技能。你自己都不理解的領域語言，寫下來也毫無意義。此技能在你具備理解之後強制要求精確；它不會發明你沒有的詞彙。相關的陷阱是使用領域詞彙卻沒有做建模。在錯誤的概念上套用正確的名詞，會產生讀起來正確、實際上卻不正確的輸出。

## 如果以下情況出現，代表它有效

- 它會在句子進行到一半時打斷你，問你指的是兩件事中的哪一件，而不是挑一個就繼續。
- `GLOSSARY.md` 在對話**期間**變動，而不是在最後一次爆發。
- 它拒絕為你明天就能撤銷的事寫 ADR，並說出哪一項測試未通過。
- 新條目以一兩句話定義事物*是*什麼，並在 `_Avoid_` 之下指名你要捨棄的詞。
- 當你的程式碼與你的句子不一致時，它會把你的程式碼引述回來給你看。
- `GLOSSARY.md` 變短的頻率與變長一樣多。

## 它在哪個位置

`domain-modeling` 是**由模型叫用的參考**，比起單獨執行，更常在其他技能的*底層*執行。[grill-with-docs](https://aihero.dev/skills-grill-with-docs) 透過 grilling 工作階段驅動它，[wayfinder](https://aihero.dev/skills-wayfinder) 在繪製地圖時載入它，[triage](https://aihero.dev/skills-triage) 用它讓[工單](https://www.aihero.dev/ai-coding-dictionary/ticket)維持在專案自己的用語中，而 [improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) 在決策敲定時呼叫它。與它最接近的同伴是 [codebase-design](https://aihero.dev/skills-codebase-design)。兩者合起來是其他一切之下的詞彙層，這個負責*領域*，那個負責模組的*形狀*。當你想要這套規範，又不想承諾遵循通常會載入它的那個技能的步驟時，也可以直接使用它。當你不確定哪個技能適合時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你導引。
