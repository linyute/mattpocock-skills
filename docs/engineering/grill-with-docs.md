## 功能說明

`grill-with-docs` 會就某個計畫或設計對你進行訪談，直到你與[代理程式](https://www.aihero.dev/ai-coding-dictionary/agent)對它有共同的理解，並在過程中將詞彙與困難的決策寫入你的儲存庫。它與 [grill-me](https://aihero.dev/skills-grill-me) 執行的是同一種訪談（一輪問題，然後等待，再下一輪），只是對準的是程式碼庫。

它是**[有狀態的](https://www.aihero.dev/ai-coding-dictionary/stateful)**。其他每個拷問技能都把[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)留在你的腦中；這個技能則把檔案留在磁碟上。當某個術語確定時，技能會立即將它寫入 `GLOSSARY.md`，而不是在最後批次寫入。當某項決策通過三道關卡時，技能會將它寫成 ADR。這就是全部的差異，也是人們使用此技能時大部分麻煩的成因。成品是真實儲存庫中的真實檔案，所以它們可能在你預期時缺失，而且在多人撰寫時可能會偏離。

## 何時使用

輸入 `/grill-with-docs` 來呼叫，代理程式不會自行啟用它。

在儲存庫中開始一項變更時使用，此時計畫仍然模糊，而且該事物的用詞尚未確定。它是單一工作階段的工具。你需要哪個拷問技能，取決於你面前的狀況：

| 你擁有的 | 該使用 |
| --- | --- |
| 你根本不是在工作目錄中作業 | [grill-me](https://aihero.dev/skills-grill-me) |
| 一個儲存庫，以及一項能在一個工作階段內敲定的變更 | `grill-with-docs` |
| 大到無法在一個工作階段中容納的工作（全新建構、大型功能） | [wayfinder](https://aihero.dev/skills-wayfinder) |
| 完全沒有領域文件的儲存庫，且沒有特定想做的功能 | `grill-with-docs`，對準儲存庫而不是某項變更 |
| 決策被卡在別人腦中的知識上 | [to-questionnaire](https://aihero.dev/skills-to-questionnaire) |

與 wayfinder 的分界歸結於工作階段數量：單一工作階段的規劃用 `/grill-with-docs`，多工作階段的規劃用 `/wayfinder`。

## 先決條件

此技能會寫入你的儲存庫，所以你需要處於可以安全寫入的位置。已確定的術語會寫到根目錄的 `GLOSSARY.md` 詞彙表，或者，如果根目錄的 `GLOSSARY-MAP.md` 將儲存庫標示為多上下文，則寫到相關上下文的 `GLOSSARY.md`。決策寫到 `docs/adr/`。技能只在需要時才建立這兩者。在第一個術語或決策確定之前什麼都不存在，所以你不必事先設定任何東西。

它也需要另外兩個技能存在，因為它自己的 `SKILL.md` 只有一行，委派給它們。[grilling](https://aihero.dev/skills-grilling) 提供訪談，[domain-modeling](https://aihero.dev/skills-domain-modeling) 提供寫入。只安裝 `grill-with-docs` 會得到一個無法運作的技能。

## 文件軌跡

一個工作階段會產出三樣東西，而它們並不對等。

| 已解決的事項 | 最終去向 |
| --- | --- |
| 術語：專案對某事物自己的用詞 | `GLOSSARY.md`，內嵌，在它確定的當下 |
| 難以逆轉、脫離上下文會令人意外、且是真正取捨的決策 | `docs/adr/` 之下的 ADR |
| 你決定的其他所有事項 | 對話，別無他處 |

第三列是最容易讓人措手不及的一列。`GLOSSARY.md` 只是詞彙表。它不包含實作細節、不包含[規格](https://www.aihero.dev/ai-coding-dictionary/spec)，也不包含草稿筆記。ADR 需要同時滿足三個條件，所以大多數決策不符資格，大多數工作階段不會產出任何 ADR。一個產出更清晰的詞彙表而零 ADR 的工作階段，是照設計在運作，但這代表你們所同意的大部分內容，只存在於你們達成共識的那個[上下文視窗](https://www.aihero.dev/ai-coding-dictionary/context-window)中。請將同一段對話交給 [to-spec](https://aihero.dev/skills-to-spec)，而不是[清除](https://www.aihero.dev/ai-coding-dictionary/clearing)它。

詞彙表是主要的產出。此技能建立的是領域語言：專案自己的用詞，一次達成共識，讓你、代理程式與你的同事不必再重新釐清。並非每個人都同意這能提升代理程式的表現。最強烈的反對意見是，術語與其白話展開，會從[模型](https://www.aihero.dev/ai-coding-dictionary/model)得到相同的結果，而詞彙主要是縮短共用它的人類之間的溝通。依這個觀點，詞彙表仍然有價值，但價值歸於人類。

## 常見問題

**我該用這個還是 `/wayfinder`？**
由範圍決定。任何能在一個工作階段內敲定的事項就用這個；當工作大到無法在一個工作階段中容納時，使用 [wayfinder](https://aihero.dev/skills-wayfinder)，它會先將工作繪製成決策[票券](https://www.aihero.dev/ai-coding-dictionary/ticket)的地圖。Wayfinder 更慢也更繁重，對範圍明確的功能使用它是常見的錯誤。它不會取代這個技能，而且它可以針對地圖中適合的部分啟動拷問工作階段。

**它執行了，但沒有出現 `GLOSSARY.md` 也沒有 ADR。**
有兩個已知原因。第一，沒有任何事項符合資格。ADR 需要通過三道關卡，而一個沒有新詞彙的變更工作階段，沒有東西可寫。第二是真實的錯誤。當技能在另一層編排之內執行時（規格驅動開發的包裝層、多代理程式框架、將它當成他人管線中某個步驟來呼叫的規則），使用者回報檔案寫入的那一半會無聲地不發生，而訪談仍然會進行。此錯誤已回報但尚未修正。如果你處於那種設定中，在信任工作階段的輸出之前，請先檢查工作目錄。

**它一次問完所有問題，沒有任何建議，也從未提到 `GLOSSARY.md`。**
那是技能沒能載入它的兩個相依項目。因為 `SKILL.md` 是一行委派，沒有載入 [grilling](https://aihero.dev/skills-grilling) 與 [domain-modeling](https://aihero.dev/skills-domain-modeling) 的代理程式，會去猜測拷問是什麼意思，於是你會得到一次拋出的所有問題，毫無結構。部分載入更令人困惑。`grilling` 載入了，`domain-modeling` 沒有，你就會得到一場很好的訪談，卻沒有文件軌跡。發生的頻率取決於模型與[強度](https://www.aihero.dev/ai-coding-dictionary/effort)等級，這是此技能最常被回報的問題。如果你懷疑是這樣，直接問代理程式它載入了哪些技能。

**我其他所有的決策去哪了？**
只留在對話中。這是對此技能最嚴重的未解決抱怨。詞彙表不是規格，大多數答案不夠格成為 ADR，而且沒有任何記錄將每個已解決的答案連結到規格、票券與測試。後續的步驟會把精確的答案（順序保證、否定式需求、數值預設值）弱化成較弱的文字，結果可能看起來完整，卻缺少你所決定的東西。目前請保留該工作階段，並直接送給 [to-spec](https://aihero.dev/skills-to-spec)。然後對照你自己的答案重新閱讀規格，而不是假設它已涵蓋這些答案。

**我可以把它指向完全沒有文件的既有儲存庫嗎？**
可以。對於沒有 ADR、沒有領域語言、也沒有設計原則的程式碼庫，這是正確的技能：呼叫它並說「help me document my repo」。使用者常將它與 [improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) 搭配，用來建立或修復 `GLOSSARY.md`。預期需要引導它。它會讀取程式碼，並針對它發現的內容詢問你，而你決定程式碼庫中已有的詞彙哪些才是正確的。

**工作階段結束時我該怎麼做？**
技能的結尾訊息往往是開放式的，這是已知的問題。在主要流程中，答案是在同一段對話中使用 [to-spec](https://aihero.dev/skills-to-spec)。如果變更小到可以立即建構，則改為直接進入 [implement](https://aihero.dev/skills-implement)。

**為什麼叫這個名字？**
沒有人滿意這個名稱。有一項公開的建議是將它更名為 `grill-domain-model`，更準確地描述其行為。目前沒有任何進展。如果更名真的落實，文件頁面會隨之搬移，URL 也會改變。

## 運作良好的跡象

- `GLOSSARY.md` 在工作階段*期間*逐個術語地變動，而不是在最後一次性地出現。
- 詞彙表讀起來是純粹的詞彙（你專案的用詞與嚴謹的定義），不含實作細節或類似規格的敘述。
- 程式碼庫能回答的問題，是靠讀取程式碼庫來回答，而不是來問你。
- 你得到很少或沒有 ADR，而得到的那些，是你不願意再爭論一次的決策。
- 它會因為你現有的詞彙表對某個詞有不同的定義，而質疑你所使用的詞。

## 定位

`grill-with-docs` 是主要建構鏈的起點：

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review → retro
```

它排在任何東西被寫成規格之前。它產生共同的理解與確定的詞彙，之後 [to-spec](https://aihero.dev/skills-to-spec) 會據此綜合，而不必再次訪談你。它最近的鄰居是 [grill-me](https://aihero.dev/skills-grill-me)（相同的訪談，但沒有儲存庫也沒有檔案），以及 [domain-modeling](https://aihero.dev/skills-domain-modeling)（它所驅動的詞彙表與 ADR 紀律）；兩者都使用 [grilling](https://aihero.dev/skills-grilling) 基本元件來進行訪談。在它的上游，[wayfinder](https://aihero.dev/skills-wayfinder) 繪製對單一工作階段而言過大的工作，並能將地圖的部分交還給它。當你不確定哪個技能或流程合適時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你導引路線。
