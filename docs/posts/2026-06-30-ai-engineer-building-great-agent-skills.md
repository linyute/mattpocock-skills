# 打造優秀的 Agent 技能：缺失的使用手冊

Matt Pocock

AI Engineer World's Fair 2026

[演講頁面](https://ai.engineer/talks/UNzCG3lw6O0-building-great-agent-skills) · [影片](https://www.youtube.com/watch?v=UNzCG3lw6O0)

## 打造優秀的 Agent 技能：脫離技能地獄的實用框架

Matt Pocock 說明如何透過四個設計面向來評估與改進 agent 技能：呼叫方式、內部結構、行為引導，以及有紀律的修剪。

### 為什麼更多技能不一定能帶來更好的 Agent

[0:00](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=0s)

Agent 技能的核心問題不在於稀缺。開發者可以下載、貢獻並組合許多不同的技能，但仍然難以理解這些零件如何協同運作，也難以分辨有效與無效的技能。Pocock 將這種狀況稱為**技能地獄（skill hell）**：一堆看似具備的能力不斷累積，卻無法可靠地產生承諾的結果。 [0:00](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=0s) [0:51](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=51s)

這個問題不只存在於個別開發者。組織可能有希望 agent 執行的作業程序，但若不清楚如何把這些程序轉化為有效的技能，技能的可用性並不會自動變成營運價值。Pocock 認為，所缺少的關鍵要素是一套共同的評量標準，用來判斷技能為何有效。 [0:51](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=51s) [1:50](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=110s)

他提出的評量標準有四個部分：**觸發（trigger）**，決定技能如何被呼叫；**結構（structure）**，規範其指示與支援材料如何組織；**引導（steering）**，塑造 agent 的行為；以及**修剪（pruning）**，在技能運作後移除不必要的內容。這四類將技能品質轉化為一組具體的設計決策，而不是對某個提示詞是否有用的模糊判斷。 [1:50](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=110s) [2:35](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=155s) [19:03](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1143s)

![《Building Great Agent Skills: The Missing Manual》第 154 秒的簡報畫面精選](https://ai.engineer/api/talk-essay-media/f1f3dc08b616f3d57a08feea783b609cd8b3cd1f708280f906c5d3508c78d5dd)

為什麼更多技能不一定能帶來更好的 Agent

- 當大量技能無法被評估、無法有效組合，或無法轉化為可靠結果時，就會產生技能地獄。
- 組織需要一種務實的方法，將作業程序轉化為有效的 agent 技能。
- 從四個面向評估技能：觸發、結構、引導與修剪。

### 選擇由誰承擔呼叫技能的負擔

[3:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=208s)

技能可以由使用者明確呼叫，也可以開放給模型自行選擇。對於**由模型呼叫的技能（model-invoked skills）**，技能描述會進入 agent 的上下文，並扮演**上下文指標（context pointer）**的角色：agent 可以依據該描述決定是否讀取對應的 skill.md 檔案。技能也可以不提供這個模型可見的指標，使其只有在使用者刻意呼叫時才可用。 [3:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=208s) [4:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=263s)

由模型呼叫能提升便利性，但這種便利性有一項持續存在的代價。每個模型可見的技能都會在上下文中增加一段描述，既消耗每次請求的權杖，也讓 agent 多一個需要考量的選項。Pocock 將這種負擔稱為**上下文負載（context load）**。若環境中有 100 個由模型呼叫的技能，agent 就必須攜帶 100 段對應的描述。 [5:17](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=317s)

由使用者呼叫則把這份負擔從 agent 轉移到操作它的人身上。agent 接收到的環境上下文較少，但使用者必須記得有哪些技能存在，並判斷何時該呼叫它們。Pocock 將這種相反的代價稱為**認知負載（cognitive load）**，並將 Superpowers 以模型呼叫為主的取向，與他自己偏好直接控制技能何時執行的方式做了對比。 [5:17](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=317s) [6:16](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=376s)

這裡還有一項可靠性上的取捨：即使相關技能看起來非常適合任務，模型仍可能不遵循上下文指標。Pocock 偏好明確呼叫，因為它消除了這項不確定性，也避免必須評估模型是否會在預期的時機選擇技能。不過，他並不認為任何一種呼叫方式絕對優於另一種；兩者只是各自轉移了成本與責任。 [6:16](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=376s) [7:22](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=442s)

![《Building Great Agent Skills: The Missing Manual》第 294 秒的簡報畫面精選](https://ai.engineer/api/talk-essay-media/d396f7533d3acedea0f0110cced6994bbb286c6845cd079da5864a58689617e3)

選擇由誰承擔呼叫技能的負擔

- 由模型呼叫的技能會暴露一段描述，引導 agent 找到對應的 skill.md 檔案。
- 每個模型可見的技能都會透過額外權杖，以及另一個可供考量的選項，增加上下文負載。
- 由使用者呼叫的技能能減少環境上下文，但會增加認知負載，因為使用者必須知道何時呼叫它們。
- 明確呼叫可以避免「模型是否會遵循相關上下文指標」的不確定性。

呼叫方式如何轉移負擔
由模型呼叫會增加上下文負載與選擇上的不確定性；由使用者呼叫則把責任轉給使用者。
- 由模型呼叫 — Agent 會看到技能描述。
- 上下文負載 — 描述會消耗權杖與注意力。
- 選擇上的不確定性 — Agent 可能忽略相關的指標。
- 由使用者呼叫 — 使用者明確選擇技能。
- 認知負載 — 使用者必須記住可用的技能與適當時機。
- 由模型呼叫 → 上下文負載（增加）
- 由模型呼叫 → 選擇上的不確定性（引入）
- 由使用者呼叫 → 認知負載（增加）

### 將程序步驟與支援參考資料分開

[7:22](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=442s)

Pocock 將大多數技能拆分為兩個基本單位：**步驟（steps）**與**參考資料（reference）**。步驟描述 agent 應遵循的程序，參考資料則提供執行該程序所需的資訊。技能可以完全由其中一類組成，但辨識這項區別，有助於判斷什麼屬於工作流程，什麼只是輔助。 [7:22](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=442s)

他的 2PRD 技能就是這個模式的範例。它的程序會找出相關上下文、與使用者確認測試接縫（test seams），然後撰寫產品需求文件（PRD）。確認步驟在測試相關決策周圍建立了一個人工檢查點。支撐這些步驟的是兩份參考資料：一份說明什麼是測試接縫，另一份是產品需求文件範本。 [7:22](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=442s) [8:24](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=504s)

主要的 skill.md 檔案應盡可能保持精簡，因為較短的技能更容易維護、稽核，也更容易載入上下文。關鍵的結構問題在於：每次都需要這份參考資料嗎？在 2PRD 中，PRD 範本與測試接縫說明都對應同一個反覆出現的工作流程，因此 Pocock 認為兩者都可以合理地留在主檔案中。 [8:24](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=504s) [9:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=568s)

具有分支的工作流程則需要不同的安排。Pocock 的領域建模範例可能會更新名為 context.md 的本地詞彙表、建立架構決策紀錄，或兩者都不做。由於相關範本並非每次都需要，它們可以放在與技能一同打包的獨立檔案中。接著，主要的 skill.md 會使用條件式上下文指標，只在對應分支相關時才載入各個**外部參考資料（external reference）**。 [9:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=568s) [10:30](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=630s) [11:29](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=689s)

![《Building Great Agent Skills: The Missing Manual》第 477 秒的簡報畫面精選](https://ai.engineer/api/talk-essay-media/bf93e913909bcf4ad9b56783a03cae519924c4d23c12c5ec10cb72a88f13986e)

將程序步驟與支援參考資料分開

- 將程序步驟與協助 agent 完成這些步驟的參考資料分開。
- 2PRD 工作流程會找出相關上下文、與使用者確認測試接縫，然後撰寫產品需求文件。
- 若通用必要的參考資料支援同一個反覆出現的工作流程，就應保留在 skill.md 中。
- 將分支專屬的範本移至外部參考資料，並且只透過相關的條件式上下文指標載入。

### 以引導詞與聚焦階段引導行為

[11:29](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=689s)

技能可以清楚說明預期成果，卻仍然無法產生想要的行為。Pocock 的主要引導技巧是使用**引導詞（leading words）**：精簡的詞彙或片語，承載大量意義，並可在技能中反覆出現。他提出的機制是：agent 會在推理與輸出中重複這些詞彙，進而在工作過程中強化預期的做法。 [11:29](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=689s) [12:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=743s)

他的範例是一個橫向實作軟體的 agent，會把資料庫、綱要、API 端點與前端分成獨立的層次依序完成。與其只依賴冗長的警告，技能可以持續強調**垂直切片（vertical slice）**。這個詞會把注意力導向先讓一個小型的端到端實作運作起來，再逐步擴充；而它是否出現在推理紀錄中，也是確認 agent 是否採用預期框架的實用訊號。 [12:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=743s) [13:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=795s)

引導詞的價值取決於一致性，而非把整個技能濃縮成一句口號。Pocock 建議在指示中反覆使用簡潔且有意義的術語；當行為仍不符合預期時，則嘗試更有力的替代詞。Agent 也能協助產生候選片語，但真正的檢驗標準是：這些術語是否實際出現在 agent 的工作中，並改變最終的計畫。 [13:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=795s) [14:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=855s)

當 agent 因為已經看見最終目標而匆忙通過中間階段時，會出現另一個引導問題。Pocock 在計畫模式（plan mode）中觀察到這點：agent 會提出幾個釐清問題，然後很快產出計畫。他的替代做法是把釐清階段拆成名為 grill with docs 的獨立技能，之後再接上 2PRD，讓 agent 一次只看見目前的階段。隱藏後續步驟，可以在需要深入探索的地方增加**探索功夫（leg work）**，不過他也明確表示，並非每個技能都需要拆成個別階段。 [14:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=855s) [15:12](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=912s) [16:18](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=978s)

![《Building Great Agent Skills: The Missing Manual》第 794 秒的簡報畫面精選](https://ai.engineer/api/talk-essay-media/c9821b0f76d3069f194c56650ff6aeb9ceb5f40e4ef1e3228a4a94844db32b6f)

以引導詞與聚焦階段引導行為

- 在整個技能中反覆使用有意義的引導詞，讓 agent 能將預期的框架帶入推理與輸出。
- 使用垂直切片，引導實作朝向一個小型可運作的增量，而不是完成彼此隔離的技術層。
- 檢查推理紀錄中是否出現所選的術語；當行為仍不符合預期時，調整引導詞。
- 當隱藏後續目標有助於 agent 在釐清階段投入更多心力時，將 grill with docs 與 2PRD 分開。

引導詞如何引導實作
重複出現的片語會從技能指示進入 agent 的推理，再進一步塑造實作計畫。
- 引導詞 — 在技能中重複使用「vertical slice」。
- 推理紀錄 — Agent 會重複預期的框架。
- 實作計畫 — 規劃一個精簡的垂直切片。
- 可運作的增量 — 先讓小型功能運作，再逐步擴展。
- 引導詞 → 推理紀錄（重新出現於）
- 推理紀錄 → 實作計畫（影響）
- 實作計畫 → 可運作的增量（優先處理）

### 修剪重複、沉積與無作用指令

[16:18](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=978s)

技能運作後，其剩餘的篇幅就會成為檢視的對象。Pocock 把過大的技能視為其他設計缺陷可能存在的徵兆，而不是一種值得追求的特性。第一個修正方式是**單一真實來源（single source of truth）**：程序指示、範本與定義不應在各步驟或支援參考資料之間重複。 [16:18](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=978s) [17:07](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1027s)

另一種失敗模式是**沉積（sediment）**，也就是多位貢獻者不斷把內容加入同一份共用的 Markdown 檔案，卻未移除或重新整理先前的內容所逐漸堆積的結果。補救工作應從結構開始：判斷每項新增內容是否適用於所有分支，將分支專屬的資訊移至相應的外部參考資料，並移除不相關或過時的內容。 [17:07](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1027s) [18:05](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1085s)

最終目標是**無作用指令（no-op）**：一條看似有用、實際上卻不會實質改變 agent 原本行為的指示。Pocock 舉例說，有一段指示要求撰寫詳細而冗長的 commit 訊息，但 agent 即使沒有這段文字，也可能寫出足夠好的訊息。一項實用的刪除測試會問：如果移除這條指示，會有什麼改變？若行為實質上沒有變化，這段文字可能就不值得它所佔用的上下文成本。 [18:05](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1085s)

完整的檢視會回到同樣的四個問題：觸發是否平衡了上下文負載與認知負載；結構是否將步驟與分支專屬的參考資料分開；引導詞與階段邊界是否產生預期的行為；以及修剪是否移除了重複、沉積與無作用指令。Pocock 將此呈現為一套可重複使用的框架，既可用來改進既有技能，也可在依賴社群撰寫的技能前先加以評估。 [19:03](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1143s) [19:55](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1195s)

![《Building Great Agent Skills: The Missing Manual》第 1060 秒的簡報畫面精選](https://ai.engineer/api/talk-essay-media/8c4aa655230e19dbbd0c26590f07079c6524539e9f3284c4983d2ca6d4e6fc2c)

修剪重複、沉積與無作用指令

- 讓每條指示、定義與範本在步驟與參考資料之間都只保有單一真實來源。
- 將分支專屬的內容搬移出去，並刪除不相關或過時的內容，以移除沉積。
- 套用刪除測試，找出那些會消耗上下文、卻不會實質改變 agent 行為的無作用指令。
- 最後檢視觸發成本、結構分支、引導詞、階段聚焦與剩餘的無作用指令。

## 重點摘要

- 透過四個明確面向評估技能：**觸發**、**結構**、**引導**與**修剪**。 [1:50](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=110s) [2:35](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=155s) [19:03](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1143s)
- 謹慎選擇呼叫方式：由模型呼叫的技能會增加**上下文負載**與選擇上的不確定性，而由使用者呼叫的技能則會增加操作者的**認知負載**。 [4:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=263s) [5:17](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=317s) [6:16](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=376s)
- 將技能組織為**步驟**與**參考資料**，並把分支專屬的範本放在上下文指標之後，而不是在每次呼叫時都載入。 [7:22](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=442s) [8:24](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=504s) [9:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=568s) [10:30](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=630s)
- 使用一致的**引導詞**（例如**垂直切片**）精簡表達預期的工作風格，並檢查推理紀錄，確認 agent 是否已採用。 [12:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=743s) [13:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=795s) [14:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=855s)
- 當 agent 倉促通過重要的中間階段時，可考慮將該階段拆分為獨立技能，避免後續目標過早分散其注意力。 [15:12](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=912s) [16:18](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=978s)
- 透過移除重複內容、累積的**沉積**、過時的參考資料，以及刪除測試顯示不會改變行為的**無作用指令**，讓技能保持精簡。 [16:18](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=978s) [17:07](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1027s) [18:05](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1085s) [19:03](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1143s)

## 投影片

### 《缺失的使用手冊》

Matt Pocock 介紹他撰寫技能指南的用意，並主張分辨優良與不良技能正變得越來越重要。

[0:16](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=16s) 
![標題投影片：《缺失的使用手冊：如何撰寫優秀的技能》，作者 Matt Pocock。講者位於右側。](https://assets.ai.engineer/sites/aiecode2025/sha256/e35bf7f464e1d4ecef22d60410084d95598a1b17452fb336981e95611e11f5d1.webp)

缺失的使用手冊
如何撰寫優秀的技能

### 再多一個技能就好，老兄

Pocock 拿「再多加一個技能」開玩笑，此時組織正努力把作業程序轉化為 agent 能執行的事項。

[1:31](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=91s) 
![投影片文字為「再多一個技能就好，老兄」，講者位於右側。](https://assets.ai.engineer/sites/aiecode2025/sha256/07a7164817dfcfb6ca1b909d5e1c96bef0d56465add037624f24822916fbe423.webp)

再多一個技能就好，老兄

### Matt Pocock 的技能儲存庫

作為熱門技能儲存庫的建立者，Pocock 對此感到一些愧疚，並希望協助其使用者脫離「技能地獄」。

[1:38](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=98s) 
![投影片顯示 mattpocock/skills，講者位於右側。](https://assets.ai.engineer/sites/aiecode2025/sha256/2185a026e9c2d9d9909bb35466a1f00225b935247568884aea31ec953f7429dd.webp)

mattpocock/skills

### 缺少了什麼？

Pocock 認為，人們缺乏一套共同的標準來判斷與改進技能。他承諾會提供一份檢查清單來填補這個缺口。

[1:51](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=111s) 
![投影片以「What's missing?」提問，講者位於右側。](https://assets.ai.engineer/sites/aiecode2025/sha256/ad248d5d4e464e9e46e1913df7f2b74258b795d11354bd9f3c312a32369f85f1.webp)

缺少了什麼？

### 什麼樣的技能才算優秀？

講者認為技能缺乏共同的標準，並介紹一份用來評估與改進技能的檢查清單。

[1:57](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=117s) 
![投影片以「What makes a skill great?」提問，講者位於右側。](https://assets.ai.engineer/sites/aiecode2025/sha256/f36a6a74846dc4bf34af5fc66851bfe605e27bd92d571efe0dda1337ec08edfe.webp)

什麼樣的技能才算優秀？

### 技能檢查清單

講者介紹一份檢查清單，用來評估技能是否做到它所宣稱的事，並找出改進方式。

[2:14](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=134s) 
![投影片標題為「A Skill Checklist」，講者位於右側。](https://assets.ai.engineer/sites/aiecode2025/sha256/061de2f2d4a0df7f22d227a3ac46e097f17d8984864ba2e16b1a4cf40e3a35bf.webp)

技能檢查清單

### 檢查清單項目

此清單檢視技能如何被呼叫與建構、如何引導 agent，以及技能運作後如何修剪不相關的內容。

[2:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=143s) 
![編號清單：觸發、結構、引導與修剪。](https://assets.ai.engineer/sites/aiecode2025/sha256/7095a5ed7492c9b54f536420317340e625476692a4f9e06bf48c29a0ea7b715d.webp)

1. 觸發
2. 結構
3. 引導
4. 修剪

### 技能比較

Pocock 偏好自行呼叫他的技能；Superpowers 則以模型呼叫為主。他的做法能減少 agent 的上下文負載，但會增加他自己的認知負載。

[3:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=203s) 
![mattpocock/skills 與 obra/superpowers 的比較。](https://assets.ai.engineer/sites/aiecode2025/sha256/5674b9f6e127cb6e103f6e5da546f99769aec2ef01034e7915c8266fb3931ed7.webp)

mattpocock/skills

對比

obra/superpowers

### 描述與技能檔案

對於可由模型呼叫的技能，agent 會利用上下文中的描述判斷是否呼叫，然後再閱讀 SKILL.md 取得完整指示。

[4:00](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=240s) 
![描述，後接箭頭指向 SKILL.md。](https://assets.ai.engineer/sites/aiecode2025/sha256/aca7dcf4cbf5f11c8ae658f6855da6ff99f7b2216f669281595059a7942284f1.webp)

描述 -> SKILL.md

### 選用的上下文指標

技能的描述可以作為指向其檔案的上下文指標。此指標是選用的；有些技能省略它，因此只能由使用者呼叫。

[4:47](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=287s) 
![文字「Context Pointer」與「optional」。](https://assets.ai.engineer/sites/aiecode2025/sha256/cd7a4ec94cf94871320b6bf702028de4afafdefe809851244f557924a597d7c5.webp)

上下文指標（選用）

### codebase-design 技能的描述

codebase-design 技能可由模型呼叫：其醒目標示的描述會進入 agent 的上下文視窗，並說明何時使用它的深層模組詞彙。

[4:54](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=294s) 
![編輯器顯示某個 codebase design 技能的醒目描述與開頭文字。](https://assets.ai.engineer/sites/aiecode2025/sha256/78709edab0fb5a01096bf024ac371febb784770b20dc96be16c72644121f259c.webp)

```markdown
---
name: codebase-design
description: 用於設計深層模組的共用詞彙。當使用者想設計或改進模組的介面、尋找可加深的機會、決定接縫應放在何處、讓程式碼更容易測試或更適合 AI 導覽，或其他技能需要深層模組詞彙時使用。
---

程式碼庫設計

設計深層模組：在簡潔的介面背後提供大量行為，放置於乾淨的接縫，並能透過該介面進行測試。在任何設計或重構程式碼的情境中，都請使用這套語言與原則。目標是為呼叫端帶來槓桿效應（leverage）、為維護者帶來區域性（locality），並讓所有人都能測試。

詞彙表

請精確使用這些詞彙，不要替換成「component」、「service」、「API」或「boundary」。一致的用語正是重點所在。

模組（Module）— 任何同時具有介面與實作的事物。刻意不限定規模：可以是函式、類別、套件，或 
```

### 使用者呼叫的技能範例

Grill Me 設定了 disable-model-invocation: true，使其描述對使用者可見，但不會進入 agent 的上下文。

[4:59](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=299s) 
![編輯器顯示 Grill Me 技能，並將 disable-model-invocation 設為 true。](https://assets.ai.engineer/sites/aiecode2025/sha256/b298a0137403ec4672ff46d6ec4264947bbd023e2a5af71144398820fc605003.webp)

```markdown
---
name: grill-me
description: 一場不留情的訪談，用來磨練計畫或設計。
disable-model-invocation: true
---

執行一次 `/grilling` 會話。
```

### 選擇技能的呼叫方式

由模型呼叫的技能會讓 agent 多一個選項，但每段描述都會增加上下文負載。由使用者呼叫的技能則把選擇權交給使用者。

[5:10](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=310s) 
![提示 1：決定技能是由使用者呼叫還是由模型呼叫。](https://assets.ai.engineer/sites/aiecode2025/sha256/4ccf4db6536a2bc5287727d90255607c8c02f4b128065461dae14afb6d8fe909.webp)

提示 #1
決定你的技能是由使用者呼叫還是由模型呼叫

### 模型呼叫與上下文負載

每個由模型呼叫的技能都會在 agent 的上下文中加入一段描述，每次請求都會消耗權杖，並讓 agent 多一件需要考量的事情。

[5:21](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=321s) 
![「由模型呼叫」指向上下文負載。](https://assets.ai.engineer/sites/aiecode2025/sha256/e13520bbc83a593822db6deed692c52b2e0823b57d4dd0ff4e1499f6ad2d08b6.webp)

由模型呼叫 -> 上下文負載

### 比較技能集合

Superpowers 主要使用由模型呼叫的技能。Pocock 偏好自行呼叫他的技能，讓 agent 的上下文保持較小，但需要承擔較多的認知負載。

[5:51](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=351s) 
![Matt Pocock 的技能與 Superpowers 的比較。](https://assets.ai.engineer/sites/aiecode2025/sha256/dfad058e8a1378f8a4b4172a1392bbb296f07c3be922cbfc814a2f8b94d2a54d.webp)

mattpocock/skills

對比

obra/superpowers

### 偏好由使用者呼叫

講者偏好由使用者呼叫的技能，以便掌控執行；模型可能會略過相關技能。其取捨是使用者承擔更多認知負載，必須深入理解這些技能。

[6:31](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=391s) 
![我為什麼偏好由使用者呼叫？](https://assets.ai.engineer/sites/aiecode2025/sha256/04207a12c0601ac434f912bba811baae1015be76f525bc018d3a366f5201301f.webp)

我為什麼偏好由使用者呼叫？

### 上下文指標與不可預測性

模型可能不會遵循上下文指標，也可能不呼叫相關技能。講者偏好由使用者呼叫，以避免這種不確定性，代價是使用者需要承擔更多認知負載。

[6:38](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=398s) 
![上下文指標指向不可預測性。](https://assets.ai.engineer/sites/aiecode2025/sha256/c3b76b444b9a5dd3abf84f9fb4e5fe5f51198814c2cf258f247205917a353521.webp)

上下文指標 -> 不可預測性

### 步驟與參考資料

技能可以包含定義其程序的步驟、支援這些步驟的參考資料，或只包含其中之一。

[7:37](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=457s) 
![步驟是逐步的程序；參考資料是輔助資訊。](https://assets.ai.engineer/sites/aiecode2025/sha256/b8a288fa972433e484d9af040447f48eeea0b1f92018d4da849baf4666a4dd2c.webp)

- 步驟
  逐步的程序

- 參考資料
  輔助資訊

### 撰寫 PRD 的步驟

To PRD 技能會先找出相關上下文，與使用者確認測試接縫作為人工檢查點，然後撰寫產品需求文件。

[8:09](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=489s) 
![三個步驟：找出相關上下文、確認測試接縫，然後撰寫 PRD。](https://assets.ai.engineer/sites/aiecode2025/sha256/8458c98f98326a3e0ff72638d3a02c9fee74a79a0cbd67af5559dc0d526914a4.webp)

1. 找出相關上下文
2. 確認測試接縫
3. 撰寫 PRD

### PRD 參考資料

PRD 撰寫技能使用兩份參考資料：一份說明測試接縫，另一份是用來撰寫 PRD 的 Markdown 範本。

[8:27](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=507s) 
![兩項參考資料：什麼是測試接縫，以及 PRD 範本。](https://assets.ai.engineer/sites/aiecode2025/sha256/9c96bc5ffc57465c25a8834c550b192fca41d3efd0b3f921352f3927dd9fa66d.webp)

- 什麼是測試接縫？
- PRD 範本

### 讓 SKILL.md 盡可能精簡

將分支專屬的參考資料移出主要的 SKILL.md。講者表示，較小的技能更容易維護與稽核，也能降低權杖成本。

[8:57](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=537s) 
![提示 3：讓 SKILL.md 盡可能精簡。](https://assets.ai.engineer/sites/aiecode2025/sha256/50283006f9565125ff25b1e67b153a7c2afe85da875592fc6f88609bce5e1ed5.webp)

提示 #3

讓 SKILL.md 盡可能精簡

### 分支

技能可以有不同的使用分支。只在單一分支中使用的參考資料，可以考慮從主要 SKILL.md 中移除。

[9:35](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=575s) 
![分支：技能的不同使用方式。](https://assets.ai.engineer/sites/aiecode2025/sha256/e68e421fc495cafe180df2f3b3ebd9c919bd172806fb1a403aa210db23089f33.webp)

分支
技能的不同使用方式

### 領域建模範本

domain-modeling 技能可能會更新本地詞彙表、建立架構決策紀錄，或兩者都不做。因此其範本不一定需要納入主要技能中。

[10:16](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=616s) 
![投影片列出 /domain-modeling 下的 CONTEXT.md 與 ADR 範本。](https://assets.ai.engineer/sites/aiecode2025/sha256/c1940e652a7d1abaffe787b8c1b06e47bd4551a1bba5fd7214e8654a6b911383.webp)

/domain-modeling
- CONTEXT.md 範本
- ADR 範本

### SKILL.md 參考資料

SKILL.md 中的上下文指標會在需要時引導 agent 前往獨立且隨附的參考檔案。這讓分支專屬的參考資料不必留在主要技能檔案中。

[10:49](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=649s) 
![投影片列出 SKILL.md 下的上下文指標與外部參考資料。](https://assets.ai.engineer/sites/aiecode2025/sha256/562e93a00b63ab25e52bdef50748ef5e3e2f510938a944924a8f0b3131c2195c.webp)

SKILL.md
- -> 上下文指標
- -> 外部參考資料

## 完整逐字稿

[0:00](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=0s) 大家好。我原本非常希望能參加 AI Engineer World's Fair，但家裡有些事情無法脫身，所以不能到場。不過，我不會讓大家空手而回。

[0:09](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=9s) 我要給大家的，就是我原本會在舊金山發表的那場演講。這場演講名為《缺失的使用手冊：如何撰寫優秀的技能》，我認為分辨優良與不良技能的能力只會變得越來越重要。

[0:22](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=22s) 身為開發者，我們似乎很擅長為自己找到各種不同形式的地獄。大約幾年前，我們有教學地獄：你會去看一堆教學想學會某樣東西，卻無法把它們拼湊起來，只能陷入一種循環之中，

[0:38](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=38s) 怎麼樣都走不出來。我們還有框架地獄，每隔十分鐘就有新的 JavaScript 框架發表，你總得不斷學習新的熱門技術。

[0:48](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=48s) 而現在，我認為我們又有了另一種地獄，那就是技能地獄。技能地獄是指你有大量可以免費取得的技能，能下載、能貢獻，也能自己摸索研究。

[0:59](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=59s) 但你其實不太清楚這些零件如何協同運作，也分不出好技能與壞技能。這表示人們試圖把這些框架拼湊起來，想一次嘗試所有現有的技能，結果卻做不到，或者說，他們得不到技能本身所承諾的結果。

[1:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=75s) 這在個人層面成立，在組織層面也一樣。組織不知道如何建構好的技能，也不知道如何把自己的作業程序轉化為 agent 能執行的事項。

[1:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=88s) 如果做不到這一點，就很難拿到技能所能帶來的好處。「再多一個技能就好，老兄」，聽起來很像我們現在的狀態。

[1:37](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=97s) 我在這方面也有一點愧疚，因為我的技能儲存庫 Matt Pocock Skills 是目前最受歡迎的工程技能集之一。

[1:45](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=105s) 所以我想幫助使用我技能的人脫離技能地獄。那要怎麼做呢？我們要如何走出這個困境？

[1:51](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=111s) 那麼，真正缺少的是什麼？我認為缺的是：我們不知道什麼樣的技能才算優秀。我們還無法看著一個技能就說：「好，這個技能做了這些好事，也做了那些壞事。」

[2:04](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=124s) 目前沒有共同的評量標準，也沒有一套框架能讓人審視技能並加以改進。所以這場演講我要提供的，就是一份技能檢查清單，列出你可以在技能內部檢視的事項，確保它做的確實是它聲稱要做的事，並說明你可以如何改進

[2:19](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=139s) 它，以及你可以如何撰寫技能。這份清單大致如下。我們先從技能的觸發開始，也就是技能如何被呼叫，以及你需要在這裡設計哪些決策。

[2:29](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=149s) 接著是技能的內部結構，也就是技能實際上如何組成，以及內部如何安排。第三項則是：你究竟要如何透過技能來引導？如何讓技能告訴 agent 該做什麼？

[2:42](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=162s) 第四項則是：如何讓技能盡可能精簡？因為一旦技能能正常運作，我們接著就需要把它精簡到最低限度，修剪掉所有不相關的內容，以及所有無作用的指令。

[2:53](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=173s) 我不在現場其實有個好處，就是你可以馬上去試用。因為我已經把這一切編碼進我儲存庫中的一個新技能，名為 Writing Great Skills。

[3:03](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=183s) 所以如果你正好有這方面的使用需求，就直接去我的技能儲存庫。關掉這個瀏覽器、離開這裡，然後去使用這個技能，來改進你現有的技能，或撰寫優秀的新技能。

[3:14](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=194s) 那我們就開始逐項看這份清單吧。第一項是觸發，也就是技能被呼叫的方式。為了談這件事，我要先做一點比較：我的技能常被拿來和另一套非常受歡迎的工程技能集 Superpowers 相比。

[3:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=208s) 我常被問到：「你的技能和 Superpowers 相比如何？它們有什麼差別？」要理解這點，我們必須先理解由使用者呼叫與由模型呼叫的技能之間的差異。

[3:39](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=219s) 任何技能都可以手動呼叫。技能就放在你的檔案系統中，agent 可以把它叫出來，理解裡面的內容。

[3:49](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=229s) 你隨時都可以透過告訴 agent 來做到這點。依照執行框架的不同，它不一定長得像這樣的斜線指令，但你永遠都能由使用者呼叫你的技能。

[3:58](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=238s) 技能還有另一種呼叫方式，是由 agent 自己發起。這類稱為可由模型呼叫的技能，或由模型呼叫的技能。技能的描述一定會進入 agent 的上下文，agent 可以查看它，然後判斷：「好，根據這段描述，我要呼叫這個技能」，然後我

[4:17](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=257s) 最後把 SKILL.md 檔案讀進我的上下文視窗，那裡才是技能的核心內容。這就是呼叫技能的方式，也是技能被呼叫時發生的事。

[4:26](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=266s) 因此，這段描述扮演一種上下文指標的角色。它位於 agent 的上下文中，指向另一個檔案，agent 若需要更多上下文就可以前往該處。

[4:35](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=275s) 對於這種上下文指標，你不一定要把它放進 agent 的上下文。它完全可以對 agent 隱藏，而這就是我們所說的由使用者呼叫的技能。

[4:45](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=285s) 因此，有些技能只能由使用者呼叫，因為它們沒有這個上下文指標，這是選用的。例如，我們在這裡的 codebase design 中可以看到，這是一個可由模型呼叫的技能。

[4:55](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=295s) 它有一段描述會進入 agent 的上下文視窗。但如果改看我的 Grill Me 技能，可以看到它設定了 disable-model-invocation: true。

[5:04](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=304s) 這表示這段描述只會顯示給使用者，agent 看不到。所以這就是第一個提示：決定你的技能是由使用者呼叫，還是由模型呼叫。

[5:14](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=314s) 你可能會覺得由模型呼叫的技能比較好，對吧？因為模型可以自己呼叫，使用者也能呼叫，彈性較高。但每當你在 agent 的環境中加入一個由模型呼叫的技能，就會增加我所說的、該 agent 的上下文負載。

[5:31](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=331s) 它會新增一段描述，每次請求都要花費權杖，也會讓 agent 多一件需要思考的事情。因此，如果你有 100 個由模型呼叫的技能，agent 的上下文中就會有 100 段描述。

[5:45](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=345s) 所以看起來合理的做法是，要嘛減少由模型呼叫的技能數量，要嘛全部改用由使用者呼叫的技能。但由使用者呼叫的技能有另一種負擔：你擁有的由使用者呼叫技能越多，使用者的認知負載就越高。

[6:00](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=360s) 換句話說，使用者需要記在腦中的事情越多，對駕駛者的技巧要求就越高。因此，若把 Matt Pocock 的技能與 Superpowers 相比，Superpowers 主要是由模型呼叫的技能。

[6:13](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=373s) 它賦予 agent 超能力。而我的技能，我更偏好完全掌控。這表示我能讓 agent 的上下文負載盡可能小，但這對我而言則會帶來更多認知負載。

[6:27](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=387s) 因此我必須非常深入地理解這些技能，才能充分發揮它們的價值。那我為什麼要這樣做？為什麼我偏好由使用者呼叫的技能？因為每當你有一個由模型呼叫的技能，基本上就會付出不可預測性的代價。

[6:42](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=402s) 因為每當有一個上下文指標從一項資源指向另一項資源，模型就可能選擇不去跟隨它。即使某個技能完全符合任務需求，模型也可能選擇不呼叫它。

[6:55](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=415s) 我更喜歡消除這種不可預測性，讓使用者承擔一點額外的認知負載，而你得到的就是

[7:03](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=423s) 你是在讓一整類問題根本不會出現。因為這種不可預測性會逼得人們必須不斷評估自己的技能，確認它們在正確的時機被呼叫，而這真的很麻煩，是我偏好避開的問題。

[7:16](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=436s) 但我希望在這裡向大家展示的是：由模型呼叫的技能與由使用者呼叫的技能各自都有成本，因此選哪一種並不是容易的決定。

[7:24](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=444s) 以上就是觸發，也就是技能如何被呼叫。接下來我們談結構，也就是技能的內部配置。我認為大多數技能都需要放入兩個主要單位。

[7:37](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=457s) 這兩個單位是步驟與參考資料。步驟是技能將逐步執行的程序，參考資料則是任何能幫助它完成這些步驟的輔助資訊。

[7:49](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=469s) 有些技能可以沒有步驟，只有參考資料；也有些技能沒有參考資料，只有一組簡單的步驟要依序完成。

[7:58](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=478s) 但如果你開始把技能視為由這兩個單位組成，就能把它們拆解得更清楚。以一個範例來說，我的 To PRD 技能會根據目前的上下文視窗建立產品需求文件。

[8:10](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=490s) 它包含三個步驟。首先找出相關的上下文，接著與使用者確認測試接縫，這裡設有一個小型的人工參與檢查點，確保我們在測試上不會做出奇怪的事情，我認為這非常重要；然後才撰寫產品需求文件。為了處理這三個

[8:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=508s) 步驟，我們準備了兩份參考資料：一段說明什麼是測試接縫的內容，以及一份產品需求文件範本。

[8:37](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=517s) 也就是用來撰寫 PRD 的一份 Markdown 範本。所以這是從零開始撰寫技能的好方法：先判斷是否需要一些步驟，接著撰寫這些步驟，然後找出這些步驟需要哪些參考資料，並把它們放在技能中一個獨立的位置，

[8:53](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=533s) 也就是專門放參考資料的地方。不過，有一個非常重要的限制需要考量，也就是第三個提示：我們要讓主要的 SKILL.md 檔案盡可能小。

[9:04](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=544s) 每個技能都由它的描述、一個 SKILL.md 檔案，以及從中分支出去的任何參考資料組成。如果我們把這個 SKILL.md 檔案做小，就能在許多方面節省成本。

[9:16](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=556s) 較小的技能更容易維護、更容易稽核，需要思考的文字也更少。每刪掉一個字，就是省下一個權杖，甚至是多個權杖，降低技能的成本。

[9:28](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=568s) 因此，我確實認為小型技能對維護者與使用者都非常重要。讓技能變小的一個很有用的方法，是思考技能的不同分支，也就是技能可以被使用的不同方式。

[9:42](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=582s) 因為如果某份參考資料只在一個分支中使用，那它就適合從主要的 SKILL.md 中移除。以我的 To PRD 為例，我們有兩份參考資料：什麼是測試接縫，以及 PRD 範本。

[9:56](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=596s) 嗯，每次都需要 PRD 範本，因為我們每次都在建立 PRD；而「什麼是測試接縫」這份資訊可能也每次都需要，因為我們總是會詢問測試接縫。

[10:07](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=607s) 所以 To PRD 只有一個分支，而所有參考資料都屬於那個分支，因此它們很可能也應該放在 SKILL.md 檔案中。不過，如果看我的另一個技能，也就是領域建模，它會做兩件事。

[10:20](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=620s) 它會更新一個名為 context.md 的本地詞彙表，接著也會建立架構決策紀錄。換句話說，它做的是兩件不同的事。它也可能選擇兩者都不做，那麼它就不需要範本，也不需要 ADR 範本。

[10:37](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=637s) 換句話說，領域建模有兩個，或許三個分支，這表示我們不需要把 ADR 範本或 context.md 範本納入主要技能中。

[10:47](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=647s) 這些範本可以移到獨立的區域。做法是：保留 SKILL.md 檔案，然後把它們放在上下文指標之後，並讓上下文範本指向技能資料夾中一個獨立的 Markdown 檔案。

[11:01](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=661s) 這個上下文指標的字面意思就是：「如果你需要範本，或需要更新 context.md 檔案，請前往這個檔案。」我把這稱為外部參考資料。

[11:11](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=671s) 這是位於 SKILL.md 之外的參考資料，你可以輕鬆引用，agent 也很容易載入，因為它與技能一同打包。因此，這是讓 SKILL.md 盡可能小的一種技巧，而它有許多好處。

[11:26](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=686s) 把分支用的參考資料藏在上下文指標之後。換句話說，如果你覺得技能會以許多不同方式被使用，那就把與各分支相關的參考資料，藏到上下文指標之後。

[11:38](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=698s) 以上就是結構。我們需要思考如何讓 SKILL.md 極度精簡，也需要思考技能中的分支，並把內容移到上下文指標之後。

[11:48](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=708s) 我們還需要思考步驟與參考資料，也就是技能內部的兩個主要單位。接下來我們談引導，也就是實際讓 agent 做我們想要它做的事的方法。

[11:58](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=718s) 對我來說，引導可以歸結為一個非常棒的技巧，也是我最希望大家從這場演講中帶走的重點。這項技巧能解決一個問題：agent 沒有做我想要它做的事。

[12:11](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=731s) 換句話說，我在技能中寫明了某件事，我以為自己已經說得很清楚，結果它就是沒有做到。我認為這主要是因為你沒有使用一種叫做引導詞的技巧。

[12:23](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=743s) 引導詞的概念（如果你熟悉文學理論，也可以稱為 leitwort），是指某些詞彙能在很小的篇幅中承載大量意義。

[12:33](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=753s) 引導詞對 agent 特別有力，因為你把引導詞寫在技能本身的文字中，agent 就會在其運作、推理權杖，以及對你的輸出中，把該引導詞重複一遍。

[12:49](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=769s) 接著，因為它不斷重新強調這個詞，而這個詞希望能描述你想要 agent 做到的事，行為就會因此改變。讓我們用一個範例來說明得更具體一些。

[13:00](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=780s) 假設我們有一個問題，那是 agent 的經典問題：它們會逐層寫程式。換句話說，如果你交給它們一大批工作，它們通常會先寫完整個資料庫層，接著是所有綱要，然後是所有 API 端點，然後全部

[13:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=795s) 前端。它們不會像人類那樣典型地做事：及早尋求回饋，先讓小東西跑起來，然後再由此往外擴展。

[13:25](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=805s) 我們可以試著鼓勵 agent 這樣做，只要告訴它：「不要逐層寫程式。請確保先建立一個小切片，然後再從那裡繼續。」

[13:33](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=813s) 但如果改用引導詞呢？我們把「垂直切片」當作引導詞。我們希望把工作切分成垂直切片，而不是水平切片。

[13:44](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=824s) 垂直切片在開發領域是相當常見的術語，因此這應該會觸發 agent 既有的先備知識，讓它理解我們的意思。我們不必只寫一個兩個字的技能，只說「垂直切片」就結束。

[13:56](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=836s) 我們做的是把大量意義壓縮進一個相對簡短的片語，然後在整個技能中反覆使用。這個技巧很棒的地方在於，你可以判斷它是否有效：你在技能中寫入「垂直切片」，然後在推理紀錄中就會注意到它說：「好，我們要把這件事做成這樣的

[14:11](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=851s) 精簡的垂直切片」，那麼你應該會得到更好的實作計畫。我向每個人解釋這個技巧時，大家的反應都差不多：「對啊，我已經這樣做一段時間了。我一直在用這些小片語，試著鼓勵 agent 做我想要的事。」

[14:25](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=865s) 我現在只是請大家在技能中一致地使用這些詞，並在推理紀錄中觀察 agent 如何採用你的做法。很多時候，如果 agent 沒有做你想要的事，你就需要讓引導詞更一致、更有力，並尋找其他的引導詞。

[14:42](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=882s) 因為英文就像一個相當寬廣的 API，有許多可以呼叫的不同函式，也有許多可以嘗試的不同東西；而且有很多引導詞的候選詞，agent 其實很擅長幫你想出來。

[14:54](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=894s) 與 agent 合作時，還有另一個小技巧：有時 agent 就是不夠下功夫。我的意思是，假設我們正處於某個步驟，也許這個步驟是提出釐清問題，或是探索程式碼庫，而 agent 就是做得不夠多。

[15:13](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=913s) 它沒有在那個步驟投入足夠的心力。這方面一個典型的案例，也是我幾乎在所有存在計畫模式的地方都發現的情況，就是計畫模式。因為在計畫模式中，我們有兩個步驟。

[15:24](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=924s) 一個是提出釐清問題，另一個是建立計畫。而我在每一個我試過的計畫模式實作中都發現，提出釐清問題的步驟從來都沒有下足功夫。

[15:36](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=936s) 它看到自己的最終目標是建立計畫，於是提出釐清問題時只做了一點點功夫，問你幾個問題，然後急著就把計畫做出來了。

[15:46](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=946s) 那我的解決方案是什麼？我沒有使用計畫模式，而是有一個名為 Grill with Docs 的技能，它大致就是我的提出釐清問題階段。然後我把它拆分成一個獨立的技能。

[15:59](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=959s) 也就是說，我把規劃拆分成它自己的技能。現在 Grill with Docs 是一個獨立的技能，agent 只會看到流程中的這一部分；等 Grill with Docs 完成後，我們再去執行 To PRD。

[16:12](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=972s) 換句話說，我們有第一步與第二步，但 agent 一次只看到一個步驟。因此，這是一個非常好的技巧，可以透過隱藏未來的目標與未來的步驟，來增加目前這個步驟的探索功夫。

[16:26](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=986s) 並不是每個技能都需要拆分成個別步驟，但在你特別需要額外一大段探索功夫的情況下，這個技巧無可取代。

[16:37](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=997s) 它的效果非常非常好。以上就是引導：用引導詞把你想要的東西濃縮進小而可重複使用的詞彙中，並確保每個步驟都投入了恰當的探索功夫。

[16:48](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1008s) 接下來進入修剪。修剪其實就是一組快速列舉的失敗模式，也就是你可能出錯的各種地方。第一個相當明顯：我們不希望技能變得龐大。

[17:00](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1020s) 龐大的技能通常是其他地方出錯的徵兆，也就是其他某種失敗模式的症狀。而第一個失敗模式相當簡單。

[17:09](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1029s) 不要重複自己。你需要留意重複的內容。總體而言，我希望技能的每個部分都有單一真實來源。

[17:19](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1039s) 換句話說，如果你有一份參考資料，例如 PRD 範本，或者更小的東西，例如什麼是測試接縫，你要確保不會在多個地方重複它，也不會在多個地方涵蓋多個步驟。

[17:32](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1052s) 只要確保每個部分都有單一真實來源，並且不要重複自己，即使是跨參考資料也一樣。技能變大的下一種方式是沉積。

[17:41](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1061s) 沉積是人們共同處理同一組文件時的經典現象：每個人都開始為一份共用的 Markdown 檔案做出貢獻，各自加入自己的內容。

[17:54](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1074s) 大家都不敢刪除或修改別人的內容。於是最後就會累積出大量沉積物，往往是與技能無關的材料，尤其是那些沒有妥善安排的內容。

[18:05](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1085s) 對於沉積很多的技能，你真正需要檢視的是結構。這是你要做的第一件事。你需要確認新增的內容與所有分支都相關。

[18:14](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1094s) 如果不相關，就把它移到正確的分支中。如果完全無關，就直接移除。或者裡面可能有完全過時的內容，那就必須徹底刪掉。

[18:24](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1104s) 下一個失敗模式在 agent 替你撰寫技能時非常常見，就是無作用指令：也就是技能中看似會產生作用、實際上卻不會影響 agent 在該技能上下文中行為的內容。

[18:38](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1118s) 假設我們有一個實作技能，其中有整整一段指示 agent 撰寫冗長而詳細的 commit 訊息。如果直接刪掉那一段，會發生什麼事？

[18:48](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1128s) 答案是，agent 大概仍然會寫出一則像樣、還算長的 commit 訊息。很多人問我，怎麼把技能做得這麼小，其實就是運用這些技巧：使用刪除測試，把內容濃縮成引導詞，裡面不放任何不相關的東西，也沒有任何沉積。

[19:06](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1146s) 這就帶我們來到完整的檢視流程。第一，我們檢查觸發，確保它在正確的時機啟動；我們也檢查自己施加的是上下文負載還是認知負載。

[19:17](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1157s) 在結構方面，我們思考分支，也思考如何把內容組織成步驟與參考資料；並確保只與某一分支相關的材料，位於主要 SKILL.md 之外。

[19:29](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1169s) 在引導方面，我們思考如何把文字濃縮成引導詞，並觀察這些引導詞是否出現在推理紀錄中。我們也思考探索功夫：是否應該進一步拆分這個技能，透過對它隱藏未來階段，來提高它對目前階段的專注度？

[19:46](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1186s) 至於修剪，我們要對整個技能做最後一輪修剪，留意沉積、留意雜物，尤其要留意無作用指令。至於這一切，要開始使用這個框架，最好的方式就是從這個技能開始，也就是 Writing Great Skills 技能之中。

[20:02](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1202s) 你可以從 [REDACTED:username]/skills 查看、下載它，用來改進自己的技能；甚至可以用它檢視一些社群撰寫的技能，確認你實際引入的技能品質是否良好。

[20:15](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1215s) 如果你想持續關注我的內容，我在 aihero.dev 上有一份電子報。接下來幾個月的計畫是推出一門 AI 程式設計速成課程，它是我一直在談論的許多內容的入門介紹，也會說明如何在工程與 AI 方面起步。

[20:30](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1230s) 我希望我分享的內容足以幫助你脫離技能地獄，或至少讓你能努力走出那段艱辛的旅程。很抱歉無法親自到場，但感謝你的觀看。

[20:41](https://www.youtube.com/watch?v=UNzCG3lw6O0&t=1241s) 很快再見。
