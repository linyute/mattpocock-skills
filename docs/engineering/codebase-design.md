## 功能說明

`codebase-design` 固定了你設計模組時使用的詞彙：**module（模組）**、**interface（介面）**、**depth（深度）**、**seam（接縫）**、**adapter（轉接器）**、**leverage（槓桿效益）**、**locality（區域性）**。它精確定義每個詞，禁用鬆散的替代詞（「component」、「service」、「API」、「boundary」），並陳述由這些詞彙推導出的幾項原則。

它是一份參考資料，不是流程。它不執行迴圈、不產生產出物，也從不停下來向你提問。其他所有涉及設計的技能都使用它的詞彙。單獨使用時，它只給你詞彙，然後就停止。叫用之前請先了解這一點。如果你把一個[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)指向一個沒有流程、也沒有停止規則的技能，然後說「開始」，代理程式會自行發明一套流程。下方的問題展示了那會是什麼樣子。

## 何時使用

輸入 `/codebase-design`，或在設計任務適合時由代理程式自動使用。

當你已經知道要重新設計哪段程式碼，並且需要思考它的形狀時使用：接縫該放在哪裡、介面可以縮到多小、抽取出來的部分是否替呼叫端移除了複雜度。也可用它來平息關於某個設計詞彙含義的爭論。

有幾個技能與它相近。依你的問題挑選：

| 問題 | 技能 |
|---|---|
| 單一模組的形狀：它的介面、接縫、深度 | `codebase-design` |
| *領域的用詞*：「account」代表三種意思、兩個人對「cancellation」的理解不同 | [domain-modeling](https://aihero.dev/skills-domain-modeling) |
| 你還不知道該重新設計*哪個*模組 | [improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture)（找出候選項目的調查） |
| 你想讓設計被質疑辯論，而不只是被命名 | [grilling](https://aihero.dev/skills-grilling) |
| 有具體的行為要建構，並且想要在重構後仍然有效的測試 | [tdd](https://aihero.dev/skills-tdd) |

## 詞彙

詞彙表就是這個技能本身。技能以其他詞彙來定義每個詞，並為每個詞指出它所取代的用語。

| 詞彙 | 含義 | 不要說 |
|---|---|---|
| **Module（模組）** | 任何具有介面與實作的東西。刻意不限規模：函式、類別、套件、跨越多層的切片。 | unit、component、service |
| **Interface（介面）** | 呼叫端為正確使用它而必須知道的一切：型別簽章，加上不變條件、順序限制、錯誤模式、必要設定、效能特性。 | API、signature |
| **Depth（深度）** | 介面處的槓桿效益：呼叫端或測試每學習一單位介面，能操作多少行為。**深**：小介面背後有大量行為。**淺**：介面幾乎與實作一樣複雜。 | 無 |
| **Seam（接縫）** | Michael Feathers 的用語：一個你可以不在該處編輯就能改變行為的地方。它是介面的*位置*，而放在哪裡是獨立的決定，與其背後放什麼無關。 | boundary |
| **Adapter（轉接器）** | 在接縫處滿足介面的具體事物。它指的是角色，不是事物的種類：記憶體內的假物件與 Postgres 儲存庫都是轉接器。 | 無 |
| **Leverage（槓桿效益）** | 呼叫端從深度得到的：每學習一單位介面，獲得更多能力。 | 無 |
| **Locality（區域性）** | 維護者從深度得到的：變更、錯誤與驗證都集中在同一處，因此一次修正就涵蓋所有呼叫端。 | 無 |

技能*不*把深度定義為實作行數與介面行數的比值，那是 Ousterhout 本人的定義。該指標會獎勵為實作灌水，因此技能改用「深度即槓桿效益」。

## 四項原則

- **深度是介面的屬性，不是實作的屬性。** 深模組內部可以由小而可替換的部分組成，只是呼叫端看不到。模組可以有供自身測試使用的內部接縫，以及位於其介面的一個外部接縫。
- **刪除測試。** 想像刪除該模組。如果複雜度消失，該模組只是個轉傳層。如果複雜度在 N 個呼叫端重新出現，該模組就是在隱藏真正的複雜度。
- **介面即測試表面。** 呼叫端與測試跨越同一個接縫。如果你想測試介面*之後*的部分，代表模組的形狀不對。
- **一個轉接器代表假設性的接縫。兩個轉接器代表真實的接縫。** 在有東西會跨接縫變化之前，不要切出接縫。只有單一轉接器的接縫只是多繞一層。

另有兩個輔助檔案更進一步，技能會視需要讀取，而非一開始就載入。[DEEPENING.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/codebase-design/DEEPENING.md) 將候選項目的相依性分為四類（行程內、可於本機替代、遠端但自有、真正外部），因為類別決定你如何跨其接縫測試加深後的模組。[DESIGN-IT-TWICE.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/codebase-design/DESIGN-IT-TWICE.md) 會啟動平行的[子代理程式](https://www.aihero.dev/ai-coding-dictionary/subagent)，為同一模組產生三種以上截然不同的介面，然後依深度、區域性與接縫位置加以比較。

## 常見問題

**我該如何在 TypeScript 中實際建構深模組？**

這是關於此技能最常被問的問題，而技能並未回答。它定義了深模組*是什麼*；對於如何阻止某個雜散的 import 越過介面，它隻字未提。[Issue #458](https://github.com/mattpocock/skills/issues/458) 說得很直白：「假設我們對介面感到滿意，它隱藏了細節等等。但我們要如何強制執行？我認為沒有 lint 或明確的護欄，人類與 LLM 都會隨著時間把它弄亂。」該討論串中的答案給了三個選項：用類別或 IIFE 包起來並接受類別變得龐大；把它做成 monorepo 中的套件並接受 monorepo 工具鏈；或使用像 [dependency-cruiser](https://github.com/sverweij/dependency-cruiser) 這樣的 linter 來禁止繞過介面的 import。這些機制中，Effect 最好，dependency-cruiser 次之。儲存庫的 `in-progress/` 分類中有一個 `setup-ts-deep-modules` 技能，會建立 `src/packages/<name>/index.ts` 慣例，但它是 beta 通道的技能，沒有文件頁面，也沒有附帶 lint 規則。

**我把工作階段指向它，結果它燒掉了 10 萬個[權杖](https://www.aihero.dev/ai-coding-dictionary/token)，重新設計了我從未要求的東西。**

這是已知問題，登記為 [issue #449](https://github.com/mattpocock/skills/issues/449)。該技能由模型叫用，並自稱是詞彙，但其中沒有任何內容能強制阻止代理程式把它當成可執行的流程。當被告知「在 /codebase-design 中繼續並推動未決的決策」時，代理程式選了技能中最接近流程的部分：`DESIGN-IT-TWICE.md` 中的平行子代理程式。它重新探索了先前工作階段已經繪製過的程式碼，並且工作了很長時間才提出任何問題。此技能沒有驅動型技能所具備的任何護欄（檢查點、一次一個問題、不自動前進），因為它是參考資料。因應方式是叫用驅動型技能（`/grill-with-docs`、`/improve-codebase-architecture` 或 `/tdd`），並把 `codebase-design` 當作它的詞彙。此問題仍未解決。

**`design-an-interface` 去哪了？有 `/interface-design` 技能嗎？**

此技能取代了 `design-an-interface` 並接收了它的內容。沒有任何遺漏。它的「design it twice」技巧（平行子代理程式產生截然不同的設計，出自 Ousterhout）以 `DESIGN-IT-TWICE.md` 的形式隨附於此。另外，有幾個人要求為深模組/薄介面的理念提供專用的 `/interface-design` 技能；此技能已涵蓋該理念，且沒有計畫另做獨立技能。如果你是為了這兩個名稱而來，這就是那一頁。

**這不是一種檔案結構慣例嗎，例如資料夾、barrel 檔案、功能切片？**

不是。人們已多次提出反對，而技能並未改變。[Issue #95](https://github.com/mattpocock/skills/issues/95) 提議把正式化的碎形樹狀檔案結構作為深模組的具體實作；回覆是兩者相互獨立：「深模組關乎介面的設計，以及透過嚴格的介面存取，無論檔案系統長什麼樣子。用這種做法完全可能做出淺模組。」#458 也出現同樣的說法：「我認為你可能把模組的概念與檔案系統綁得太緊了。檔案系統當然可以是模組形狀的有用提示，但建構深模組並不需要用到檔案系統。」詞彙表刻意將 **module** 定義為不限規模。

**`tdd` 真的使用這套詞彙嗎？**

現在會了，但很長一段時間並沒有。v1.0 把 `tdd` 中內嵌的深模組筆記移除，改用這個共用技能，但沒有人加上指標來取代它們，所以 `tdd` 為自己定義了「seam」，卻沒有參照任何東西。現在 `tdd` 中已有該指標，當未解的問題是介面的形狀而不是測試時，代理程式會遵循它。`tdd` 仍擁有「seam」作為你*測試*所在的邊界；此技能則擁有其背後的模組形狀。

**design-it-twice 模式在 Claude Code 之外也能運作嗎？**

不完全能。`DESIGN-IT-TWICE.md` 寫著「使用 Agent 工具平行產生 3 個以上子代理程式」，而「Agent」是 Claude Code [工具](https://www.aihero.dev/ai-coding-dictionary/tool)的名稱。儲存庫為其他[執行框架](https://www.aihero.dev/ai-coding-dictionary/harness)（包括 Codex）附帶了 metadata，而那些框架可能沒有該名稱的工具。因此平行設計階段的可攜性不如技能的 metadata 所暗示的那樣好。[Issue #564](https://github.com/mattpocock/skills/issues/564) 追蹤此事，目前仍未解決。

**我可以在詞彙表中加入自己的概念嗎，例如 connascence、模組秘密、[漸進式揭露](https://www.aihero.dev/ai-coding-dictionary/progressive-disclosure)？**

已有人提議過這些。[Issue #180](https://github.com/mattpocock/skills/issues/180) 加入 Parnas 的模組秘密與 Page-Jones 的 connascence，作為描述*什麼*正在跨接縫洩漏的命名層，並附有可用的 diff；[issue #303](https://github.com/mattpocock/skills/issues/303) 提議在實作內部採用漸進式揭露，使公開介面很深的模組內部也有結構。兩者都未解決也未合併。已發佈的詞彙表刻意保持精簡，而技能本身給出了理由：一致的語言才是重點，沒有人一致使用的詞彙比沒有詞彙更糟。

## 如果以下情況出現，代表它有效

- 設計對話不再出現「component」、「service」和「boundary」這些詞，而開始出現「module」、「interface」和「seam」。
- 有人可以指著一個提議的抽取，明確說出它是否通過刪除測試，而不閃爍其詞。
- 提議的接縫附帶指名了第二個轉接器，而不只是第一個。
- 關於介面的討論涵蓋不變條件、順序與錯誤模式，而不只是型別簽章。
- 叫用它並不會啟動一個工作階段。如果代理程式只憑 `/codebase-design` 就開始讀取檔案並提出重構，代表它把參考資料誤當成驅動型技能。

## 它在哪個位置

`codebase-design` 是**隨時可用的獨立技能**，是工程技能底層的詞彙層，而不是任何鏈中的一個步驟。與它最接近的是 [domain-modeling](https://aihero.dev/skills-domain-modeling)，那是針對*問題領域*用詞的平行參考，而非模組的形狀。兩者通常會一起需要，因為要好好為深模組命名，兩者缺一不可。[improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) 是另一個：它調查程式碼庫中可加深的候選項目，並以這份詞彙表寫下每一項，因此它找出模組，而你以此技能的詞彙來設計它。當你不確定哪個技能或流程適合時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你導引。
