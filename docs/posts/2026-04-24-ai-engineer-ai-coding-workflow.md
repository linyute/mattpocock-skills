# 完整導覽：AI 程式開發工作流程 — Matt Pocock

Matt Pocock

AI Engineer Europe 2026

[演講頁面](https://ai.engineer/talks/-QFHIoCo-Ko-ai-coding-workflow) · [影片](https://www.youtube.com/watch?v=-QFHIoCo-Ko)

## 實用的 AI 程式開發工作流程：人類對齊、自主實作與持續回饋

Matt Pocock 說明如何把模糊的產品構想，轉化為範圍明確、可平行進行的程式開發工作，同時讓人類為架構方向、產品判斷與品質負責。

![取自《完整導覽：AI 程式開發工作流程 — Matt Pocock》的簡報畫面，時間點為 3169 秒](https://ai.engineer/api/talk-essay-media/a39bc0a0b6c6b056ca691e66102922c42a91d6e7d6d8f18ac4d5700d3e893ced)

實用的 AI 程式開發工作流程：人類對齊、自主實作與持續回饋

### 圍繞上下文限制與可預測的重置來設計工作流程

[0:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=48s)

Matt Pocock 的核心論點是：有效的 AI 輔助開發，與其說是放棄既有的工程實務，不如說是把這些實務刻意套用到一位新的協作者身上。任務拆解、共同理解、架構邊界、測試與審查依然不可或缺，因為程式碼代理有其營運上的限制，若缺乏紀律，工作會特別脆弱。[0:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=48s) [4:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=249s)

Pocock 描述了一個實用的區分：代理的**智慧區**（smart zone）與**愚鈍區**（dumb zone）。隨著對話累積 token，注意力之間的關係變得更加吃力，程式碼決策的品質可能隨之下降。他將大約 100,000 個 token 視為個人的工作門檻，同時承認模型能力可能會進步；較大的宣稱上下文視窗對檢索仍然有用，但不一定能讓長上下文的程式開發變得可靠。實際的做法是保持單一任務的規模精簡，並監控上下文的消耗，而不是假設可用的上下文在整段過程中同樣有效。[3:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=180s) [4:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=249s) [9:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=572s) [37:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2264s)

第二個限制是：全新的代理工作階段會從其持久指令重新開始。因此 Pocock 偏好精簡的系統提示與乾淨的重置，而非反覆壓縮對話歷史，因為重置會產生可預測的起始狀態，而壓縮則會帶入不完美的摘要。一般的工作流程依序包括程式碼庫探索、實作與測試；獨立的子代理可以在各自的上下文視窗中執行高成本的探索，並只把有用的發現回傳給主代理。[7:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=441s) [9:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=572s) [10:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=636s) [17:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1043s)

![取自《完整導覽：AI 程式開發工作流程 — Matt Pocock》的簡報畫面，時間點為 602 秒](https://ai.engineer/api/talk-essay-media/aab8d882d3dc476bc720d50e8b2844f1523f493020166779f8eff212c6f85a88)

圍繞上下文限制與可預測的重置來設計工作流程

- 讓任務維持在智慧區內；較大的上下文視窗可以改善檢索，但不會讓長上下文的程式開發變得可靠。
- 監控 token 用量、把持久指令降到最少，並優先採用乾淨的重置，而非壓縮過的歷史。
- 把高成本的探索委派給獨立的子代理，由它們回傳精簡的發現給父代理。
- 圍繞探索、實作與測試來組織程式開發工作階段。

### 先建立人類對齊，再保留目的地

[11:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=695s)

範例從一個模糊的需求開始：為 Cadence 加入遊戲化機制。Cadence 是一個課程平台，學生完成幾堂課後便會流失。Pocock 不採用單純的**規格轉程式碼**（specifications-to-code）交接方式，因為這種方式容易讓開發者忽略實作細節，並假設反覆修改規格最終就能產出好的軟體。他的替代做法首先使用 **Grill Me** 技能，該技能會探索程式碼庫，並就尚未解決的設計決策訪談人類，直到雙方對擬議的工作有一致的理解為止。[11:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=695s) [12:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=773s) [14:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=848s) [15:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=900s)

這場訪談會暴露出簡短的客戶需求說明無法定案的決策，例如：哪些動作可以獲得點數、影片觀看事件是否過於雜亂或容易被灌水、既有的課程完成紀錄是否應追溯給予點數、等級進程如何運作，以及介面應該放在哪裡。每個問題附帶的建議有助於人類快速做出決定，但解決模糊之處的責任仍在人類身上。Pocock 指出，這類工作階段可能累積數十個問題，而會議逐字稿或其他領域專家的意見，則能提供額外材料，用來檢驗各項假設。[16:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=977s) [18:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1114s) [19:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1181s) [20:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1246s) [21:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1319s)

這個對齊階段明確屬於**人在迴路中**（human-in-the-loop），不適合無人值守的實作迴圈。當開發者無法回答某個產品或技術問題時，Pocock 建議邀請適當的領域專家、其他開發者或更廣泛的團隊參與；研究與原型也可能促使團隊回頭重新考慮最初的構想。在這個框架下，工作流程本質上是反覆迭代的，即使其教學範例是以可見的順序，從構想一路走到實作。[24:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1488s) [25:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1542s) [26:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1613s) [1:00:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3653s) [1:01:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3711s)

設計概念確立之後，**產品需求文件**（product requirements document，簡稱 **PRD**）會記錄目的地：問題、擬議的解決方案、使用者故事、實作決策、測試決策，以及範圍外項目。Pocock 偏好在完整的對齊工作階段之後，信任代理的摘要，而不是大量審閱或反覆優化文件；但他仍會留意擬議的模組，因為實作必須符合既有的程式碼庫。這是他個人的工作判斷，並非主張每個團隊都應跳過文件審閱。[28:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1697s) [29:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1767s) [30:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1836s) [31:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1916s) [33:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1983s) [35:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2119s) [57:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3479s) [1:26:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5191s)

![取自《完整導覽：AI 程式開發工作流程 — Matt Pocock》的簡報畫面，時間點為 1957 秒](https://ai.engineer/api/talk-essay-media/18e342c6ae21edd33813f8f59d2123e6f52478305a2c01f623c1f608613d4bcf)

先建立人類對齊，再保留目的地

- 使用 Grill Me 探索程式碼庫、找出尚未解決的決策，並在實作前建立共同的設計概念。
- 讓規劃維持人在迴路中；當產品與實作問題超出個人知識範圍時，邀請領域專家或同事參與。
- 以 PRD 記錄目的地，內容涵蓋問題、解決方案、使用者故事、實作決策、測試與排除項目。
- 檢視擬議的模組邊界，並透過原型、研究與團隊討論來重新檢驗假設。

### 將需求轉化為垂直切片與考量依賴關係的工作

[39:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2363s)

目的地文件還不是執行計畫。Pocock 並不要求嚴格依序的編號階段，而是把 PRD 轉換成一塊**看板**（Kanban board），上面是可獨立執行的議題，並明確標示阻擋關係。有些工作可以立即開始，有些則依賴先前的議題，而適合無人值守執行的任務會被標記為 **AFK**。這種結構讓依賴關係一目了然，同時不必把所有工作都塞進單一的循序代理中。[39:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2363s) [40:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2442s) [49:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2960s) [50:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3030s)

關鍵的審查標準在於：議題是否代表**垂直切片**（亦稱**追蹤子彈**，tracer bullets），而非孤立的水平層次。代理傾向於先實作整個資料庫層，接著是 API 層，最後才做前端；這種順序會把整合問題的發現延後到流程的後段。更好的起始議題應橫跨所需的各個層次，並產出一個小而可測試的行為，從而針對完整流程提供即時回饋。[41:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2517s) [43:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2588s) [43:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2601s) [43:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2603s) [44:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2676s)

在遊戲化範例中，Pocock 拒絕了一個初始提案，因為它只建立了資料結構與遊戲化服務，卻沒有任何使用者可見的結果。他引導代理改為實作「完成課程即給予點數，並在儀表板上顯示點數」，這需要足夠的資料結構、服務與介面工作，才能證明功能能跨越各個邊界正常運作。之後的議題可以在這個可運作的切片上繼續建構，而依賴圖中彼此獨立的分支，則成為平行執行的候選。[40:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2442s) [45:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2734s) [45:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2754s) [49:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2960s) [50:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3030s)

![取自《完整導覽：AI 程式開發工作流程 — Matt Pocock》的簡報畫面，時間點為 2470 秒](https://ai.engineer/api/talk-essay-media/fa44e7b0886662f0239e8737c6ff9204d7abf30f09842403e42ac9cbd2fb606a)

將需求轉化為垂直切片與考量依賴關係的工作

- 將 PRD 轉換為可獨立執行的看板議題，並明確標示阻擋項與 AFK 資格。
- 優先採用垂直切片，而非「先資料庫、再 API、最後前端」的實作方式，因為後者會延後整合性的回饋。
- 第一個遊戲化切片應做到：完成課程時給予點數，並在儀表板上顯示。
- 共同前置條件完成後，同時執行沒有依賴關係的分支。

依賴感知的平行執行
共同的前置條件會先解鎖平行議題，之後才進行依賴的工作。
- 前置議題 — 先完成共同的阻擋項。
- 獨立議題 A — 前置條件完成後開始。
- 獨立議題 B — 與另一個可執行的議題同時進行。
- 依賴議題 — 在平行階段之後進行最終工作。
- 前置議題 → 獨立議題 A（解除阻擋）
- 前置議題 → 獨立議題 B（解除阻擋）
- 獨立議題 A → 依賴議題（先於）
- 獨立議題 B → 依賴議題（先於）

### 自動化實作，但不放棄對品質的負責

[51:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3118s)

在人類完成構想、PRD 與議題圖之後，實作可以轉入**夜班**（night shift）：代理會反覆挑選符合條件的 AFK 議題，逐步完成待辦清單。Pocock 示範了一個簡單的腳本，它會把本機的議題檔案、近期的 commit 與實作提示提供給程式碼代理；較完整的無人值守版本則會在 Docker 沙箱中執行。他建議先反覆執行單次迭代版本，讓開發者觀察代理的行為並調整提示，然後才信任更長的迴圈。[51:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3118s) [53:25](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3205s) [54:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3281s) [55:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3344s)

實作提示會定義任務選擇的優先順序，並指示代理探索程式碼庫、使用**測試驅動開發**（test-driven development），並執行回饋迴圈。採用**紅綠重構**（red-green-refactor）時，代理會先撰寫一個會失敗的測試，然後實作讓它通過所需的行為。Pocock 主張這種順序能降低代理在實作已完成後才寫出誤導性測試的機會，同時留下對後續變更有用的測試覆蓋率。[55:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3344s) [56:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3416s) [1:06:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3965s) [1:07:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4047s)

自動化審查應納入實作流程，但應在全新的上下文中進行，而不是在實作工作階段已耗盡的尾端。重置上下文能讓審查者在自己的智慧區內運作，Pocock 描述的做法是：實作使用 Sonnet，審查使用 Opus。至於程式碼規範，他的區分是**拉取與推送**（pull versus push）：實作者可以在需要時從可用的技能中拉取相關指引，而審查者則應直接收到適用的規範，以便把產生的程式碼與明確的期望相互比對。[1:04:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3898s) [1:06:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3965s) [1:27:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5272s) [1:29:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5350s) [1:31:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5511s)

自動化並不能取代人工 QA 與程式碼審查。在示範過程中，測試與型別檢查都通過了，但實際試用功能時卻發現缺少一張資料庫表格，這說明了自動化回饋與實際面向使用者的行為是不同形式的證據。Pocock 也承認一個尚未解決的取捨：代理產生的程式碼量可能超過開發者能舒適審查的範圍，而他並未提出完整的解方，來調和快速實作與小型、自給自足的 pull request 之間的矛盾。[59:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3563s) [1:08:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4116s) [1:09:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4187s) [1:11:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4269s) [1:12:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4339s)

![取自《完整導覽：AI 程式開發工作流程 — Matt Pocock》的簡報畫面，時間點為 4074 秒](https://ai.engineer/api/talk-essay-media/176680d2c0e1f49083860cef55bfa243cd7284649da29bc39affb19b4aade3b2)

自動化實作，但不放棄對品質的負責

- 把經人類審閱的 AFK 議題交給實作迴圈；在執行較長的沙箱工作階段之前，先演練單次迭代。
- 採用紅綠重構：先寫一個會失敗的測試，接著實作行為，並執行測試與型別檢查。
- 在自動化審查之前重置上下文；讓實作者拉取相關規範，同時把明確的規範推送給審查者。
- 保留人工 QA 與程式碼審查：測試與型別檢查通過，並不代表實際使用時不會遇到遺失資料庫表格的問題。

### 塑造代理所繼承的架構，只擴充仍保持一致的部分

[36:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2195s)

Pocock 主張**糟糕的程式碼庫會造出糟糕的代理**，因為糾結的相依關係與薄弱的回饋迴圈，會讓代理難以理解、修改與驗證系統。大量彼此相連的小型**淺層模組**（shallow modules）會造成不清楚的測試邊界，並且鼓勵針對個別函式撰寫脆弱的測試。相對地，**深層模組**（deep modules）提供小而易懂的介面，內部卻包含大量功能，因此更容易在模組邊界測試有意義的行為。[36:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2195s) [1:13:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4419s) [1:14:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4489s) [1:15:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4546s) [1:16:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4612s)

這種架構上的紀律，也有助於在實作加速時維持開發者的主導權。人類應該理解並設計模組介面，掌握哪些服務與路由正在變動，並在有穩健行為測試提供信心的地方，把內部實作委派出去。Pocock 描述他使用一個架構改善技能，來找出可能演變為更深、更易測試模組的程式碼群集，其中包括一個影片剪輯流程：一旦能在完整路徑上進行測試，代理修改起來便輕鬆許多。[1:18:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4697s) [1:19:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4783s) [1:20:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4850s) [1:22:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4934s) [1:33:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5581s)

當架構邊界、議題相依關係與驗證機制都已清楚時，平行執行才變得實際可行。Pocock 介紹了 **Sandcastle**，這是一個 TypeScript 函式庫，會建立 worktree、在 Docker 容器中隔離代理的執行，並協調一個規劃者、每個議題各自的實作者、審查者，以及一個合併代理。規劃者挑選彼此相容的議題，實作在各自獨立的分支上進行，審查者檢視產生的 commit，而合併者則負責解決涉及測試與型別的整合問題。[1:29:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5350s) [1:30:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5429s) [1:31:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5511s)

這個工作流程仍是循環式的，而非完全自主：在實作持續進行的同時，人工 QA 可能會產生新的議題；團隊的回饋可能會重塑先前的假設；而前端工作可能需要一次性的原型，因為視覺判斷仍然需要人類檢視。Pocock 也警告**文件腐化**（doc rot）：已完成的 PRD 若留在儲存庫中，在需求與程式碼變動之後，可能會誤導未來的代理，因此他傾向於關閉或移除過時的規劃產物，而不是把它們視為永久的權威。貫穿其中的一致原則是：將有界限的執行自動化，同時保留人類對對齊、架構、品味與最終品質的責任。[1:00:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3653s) [1:01:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3711s) [1:02:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3746s) [1:03:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3812s) [1:12:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4339s) [1:23:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4996s) [1:24:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5068s) [1:34:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5650s) [1:35:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5707s)

![取自《完整導覽：AI 程式開發工作流程 — Matt Pocock》的簡報畫面，時間點為 4731 秒](https://ai.engineer/api/talk-essay-media/e6648f1b549c7be86becd9ed2d7b591a35e887a118619609a6586090ee0ab015)

塑造代理所繼承的架構，只擴充仍保持一致的部分

- 以提供小型介面並支援有意義邊界層級測試的深層模組，取代糾結的淺層模組。
- 保留對模組介面與架構邊界的主導權，同時把經過良好測試的內部實作委派出去。
- 透過隔離的 worktree 與 Docker 沙箱，平行處理彼此相容的議題，接著審查 commit，並合併已驗證的分支。
- 將人工 QA 的發現回饋到議題待辦清單中，並在文件腐化誤導代理之前，關閉或移除已完成的規劃產物。

Sandcastle 平行實作管線
考量依賴關係的規劃，會在審查與整合之前，把議題派送到隔離的實作環境。
- 議題待辦清單 — 包含議題與阻擋關係。
- 規劃者 — 挑選可平行處理的相容議題。
- 沙箱化實作者 — 在各自獨立的分支上執行議題。
- 審查者 — 檢視實作者產生的 commit。
- 合併代理 — 整合分支，並解決測試或型別失敗。
- 議題待辦清單 → 規劃者（提供議題）
- 規劃者 → 沙箱化實作者（指派可平行的議題）
- 沙箱化實作者 → 審查者（提交 commit）
- 審查者 → 合併代理（傳遞已審查的 commit）

## 重點摘要

- 透過限制上下文成長、可預測地重置工作階段，並把高成本的探索委派給隔離的子代理，讓程式開發維持在實用的智慧區內。[3:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=180s) [7:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=441s) [10:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=636s) [17:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1043s) [37:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2264s)
- 在將議定的目的地摘要成 PRD 之前，使用 **Grill Me** 或同等的人在迴路中訪談，先解決產品上的模糊之處。[15:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=900s) [16:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=977s) [19:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1181s) [26:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1613s) [30:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1836s)
- 將執行組織為考量依賴關係的**垂直切片**，及早提供整合後的回饋，並找出安全平行工作的機會。[40:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2442s) [43:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2603s) [45:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2754s) [49:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2960s) [50:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3030s)
- 以**測試驅動開發**、全新上下文的自動化審查，以及明確的回饋迴圈來自動化實作，同時讓人類負責 QA 與程式碼審查。[59:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3563s) [1:04:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3898s) [1:06:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3965s) [1:07:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4047s) [1:09:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4187s) [1:12:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4339s)
- 優先採用具有小型介面與有意義行為測試的**深層模組**，讓代理能有效工作，同時開發者不必放棄對架構的理解。[1:15:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4546s) [1:16:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4612s) [1:18:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4697s) [1:19:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4783s) [1:22:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4934s)
- 把規劃視為有用的工作產物，而非永久的真理：過時的 PRD 會造成**文件腐化**，而 QA 應持續將新議題回饋到實作待辦清單中。[1:23:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4996s) [1:24:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5068s) [1:34:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5650s)

## 投影片

### AI Engineer Europe

錄影以 AI Engineer Europe 標誌開場。

[0:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=0s) 
![黑色背景上的 AI Engineer Europe 標誌。](https://assets.ai.engineer/sites/aiecode2025/sha256/8ff101b24c02f7e85087bb029657bc6eb7970e19474b26755f1442a0c085f7c6.webp)

### 簡報贊助商

Google DeepMind 為簡報贊助商。

[0:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5s) 
![Google DeepMind 被列為簡報贊助商。](https://assets.ai.engineer/sites/aiecode2025/sha256/64dbbd38edf0b5a4413ca31c774c8fb0166787f0a3874001d145da8aa6240660.webp)

### 白金級贊助商

Braintrust、WorkOS 與 OpenAI 為白金級贊助商。

[0:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=10s) 
![Braintrust、WorkOS 與 OpenAI 被列為白金級贊助商。](https://assets.ai.engineer/sites/aiecode2025/sha256/8b22ec5d947ce6f960d136a7491025317b4872108a309959ae827dcebef0940b.webp)

### 智慧區 / 愚鈍區

Pocock 認為，隨著上下文增長，LLM 的決策會變差。他建議把任務規模控制在智慧區內，邊界大約在 100K token 左右。

[3:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=199s) 
![圖表將一條長條分為智慧區與愚鈍區，界線約在擬議的 40% 處，其上方為四條長度不同的長條。](https://assets.ai.engineer/sites/aiecode2025/sha256/abb37777df19305934c6f9cce3ce55d3755a68efb997c9e6feee45bbd565902e.webp)

### HITL 多階段計畫

Pocock 將大型任務拆成四個階段，每次都提供需求與計畫，並清除上下文，讓每個階段都能在智慧區內運作。

[5:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=353s) 
![四個規劃階段各自接收需求與計畫，然後在智慧區內分別執行。](https://assets.ai.engineer/sites/aiecode2025/sha256/e9f37b8018ff8315291cc052797350274b798cacf1ec9965e480745735b06f60.webp)

### AFK 多階段計畫

執行器會接收需求與計畫，然後循環執行每個階段，直到計畫完成。

[6:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=388s) 
![需求文件與計畫輸入到第 N 階段執行器；箭頭延伸到可見的圖表之外。](https://assets.ai.engineer/sites/aiecode2025/sha256/a63e4e36f5f1b2b535cdbe9b59694e8b86172ddcd80d91b9d7de874f3436be65.webp)

把執行器放進迴圈中，意味著你可以拿一份多階段計畫，並逐一執行其中的每個階段。

### Ralph

Ralph 會給代理一份描述目的地的 PRD，並反覆要求它朝該目標做一個小改動。Pocock 偏好更多的結構。

[7:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=421s) 
![需求文件與「做一個小改動」的要求，輸入到一個自主迴圈中的代理。](https://assets.ai.engineer/sites/aiecode2025/sha256/3a2a6c47d3b642b317e4a70b217b6e2bae3fef8b631b1378cd549382802ddc21.webp)

如果讓代理自行即興制定計畫，最後得到的就是 Ralph——一個自主迴圈。

### 清除上下文

清除上下文會移除探索、實作與測試的歷史，讓工作階段回到其系統提示的狀態。一個部分可見的比較圖顯示彩色區塊被壓縮。

[7:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=471s) 
![一個含有數個彩色區塊的上下文條，變成只剩第一個區塊的條；第二個比較圖則部分位於畫面之外。](https://assets.ai.engineer/sites/aiecode2025/sha256/fe71c891394878e25b6f45dee8f2603b11eb96c593e607e7d2b5b7318d492383.webp)

### 將課程計畫轉換為 Markdown

在 Claude Code 中，Pocock 要求 grill-me 技能把 XML 課程計畫轉換為 Markdown。它會詢問大綱、編號與說明；他選擇簡單編號，並輸入 B 以捨棄說明。

[9:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=549s) 
![編輯器顯示課程計畫，終端機則顯示關於編號與課程說明的問題。](https://assets.ai.engineer/sites/aiecode2025/sha256/e233e2eb25fc5d0e3c5852aa04594cc4b80f13c9b2aaac80cc22d14ee4339ca2.webp)

```xml
<course title="AI Engineer Workshop 2026">
  <section title="01-fundamentals-30-mins">
    <lesson title="01.01-setting-up-the-repo" name="Setting Up The Repo" priority="p1" type="code">
      <description>Setting up the repo, explaining everything.</description>
      <video title="Explainer">
      </video>
    </lesson>
    <lesson title="01.02-constraints-of-llms" name="Constraints Of LLM's" priority="p2">
```

```text
我的建議：(a)——保留既有內容，不要憑空補上缺少的部分。

> B

問題 4：章節編號使用 01-fundamentals-30-mins 這類 slug 格式，課程則使用 01.01-setting-up-the-repo。Markdown 應該使用：
- (a) 只使用易讀的人類名稱（例如 "## Fundamentals"、"- Setting Up The Repo"）
- (b) 保留編號 slug 原樣
- (c) 使用簡單編號加上易讀名稱（例如 "## 1. Fundamentals"、"1. Setting Up The Repo"）

我的建議：(c)——簡單編號加易讀名稱。易於閱讀，也能清楚保留順序。

> C

問題 5：部分課程有說明，部分沒有。我應該：
- (a) 有說明的就保留，沒有的留白
- (b) 全部捨棄說明

我的建議：(a)——保留既有內容。說明能提供有用的脈絡，而且只有少數課程有說明，不會造成雜訊。

> B
```

[9:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=555s) 
![程式助理詢問如何把 XML 課程計畫轉換為 Markdown。](https://assets.ai.engineer/sites/aiecode2025/sha256/8340618521e04dd2cf84ae9d72a36081ee59c7c8ebcd55628f11794582b7b078.webp)

```xml
<course title="AI Engineer Workshop 2026">
  <section title="01-fundamentals-30-mins">
    <lesson title="01.01-setting-up-the-repo" name="Setting Up The Repo" priority="p1" type="code">
      <description>Setting up the repo, explaining everything.</description>
      <video title="Explainer">
      </video>
    </lesson>
    <lesson title="01.02-constraints-of-llms" name="Constraints Of LLM's" priority="p2">
```

```text
> @plan.md 把這個改寫成簡單的 Markdown 計畫 /grill-me
  讀取 plan.md（55 行）

Skill(grill-me)
  已成功載入技能

讓我先探索程式碼庫，了解既有的內容。

已搜尋 1 個模式、讀取 2 個檔案、列出 2 個目錄（按 ctrl+o 展開）

好，我已經掌握程式碼庫與計畫的脈絡。現在開始問你問題。

問題 1：你想要的輸出格式是什麼？

計畫目前是 XML 格式。你說「把這個改寫成簡單的 Markdown 計畫」——你想要的是：
- (a) 扁平的 Markdown 大綱（章節用標題、課程用項目符號）——只是重新組織相同的內容
- (b) 更豐富的課程計畫，包含每堂課的時間安排、學習目標與教學說明
- (c) 其他

我的建議：(a)——乾淨扁平的 Markdown 大綱。XML 本身的結構已經很好，你只是想要更易讀。保留所有中繼資料（priority、type、說明），但以 Markdown 而非 XML 呈現。

> A
```

### 規劃選擇與 token 數量

Claude 詢問關於 Markdown 計畫的問題時，Pocock 會指向 24.4k token 的狀態列，以追蹤工作階段距離他所謂「愚鈍區」還有多近。

[9:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=574s) 
![助理詢問是否保留課程說明，下方有一個 token 計數器。](https://assets.ai.engineer/sites/aiecode2025/sha256/79844a21d99876e70f2eaca2d4f3e612ad644e441d4443016e69a5e892aa98af.webp)

```text
- (a) 只使用易讀的人類名稱（例如 "## Fundamentals"、"- Setting Up The Repo"）
- (b) 保留編號 slug 原樣
- (c) 使用簡單編號加上易讀名稱（例如 "## 1. Fundamentals"、"1. Setting Up The Repo"）

我的建議：(c)——簡單編號加易讀名稱。易於閱讀，也能清楚保留順序。

> C

問題 5：部分課程有說明，部分沒有。我應該：
- (a) 有說明的就保留，沒有的留白
- (b) 全部捨棄說明

我的建議：(a)——保留既有內容。說明能提供有用的脈絡，而且只有少數課程有說明，不會造成雜訊。

> B
```

### 壓縮對話

Pocock 執行 /compact，把對話壓縮到較小的空間；終端機顯示壓縮進行中。

[10:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=615s) 
![終端機顯示壓縮指令與對話壓縮的狀態。](https://assets.ai.engineer/sites/aiecode2025/sha256/da85743df6e908df9df59f3186e6ab47e4b00009e915a802dd1b62dcb6e96698.webp)

```text
我的建議：(c)——簡單編號加易讀名稱。易於閱讀，也能清楚保留順序。

> C

● 問題 5：部分課程有說明，部分沒有。我應該：
- (a) 有說明的就保留，沒有的留白
- (b) 全部捨棄說明

我的建議：(a)——保留既有內容。說明能提供有用的脈絡，而且只有少數課程有說明，不會造成雜訊。

> /compact

✶ 正在壓縮對話…
```

### 壓縮

壓縮會把工作階段資訊轉換為較短的文字歷史。圖表顯示對話元素正在縮小；Pocock 偏好清除工作階段，以回到相同的起始狀態。

[10:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=624s) 
![圖表顯示彩色的對話元素被壓縮到較小的空間中。](https://assets.ai.engineer/sites/aiecode2025/sha256/9e50f721d436728ff8e4624cf48526b847ab3e1f78d0a07042f5a3d5540c8e57.webp)

### Cadence 首頁

Matt 介紹 Cadence，這是一個課程管理平台，他打算把一項功能從構想一路做到 PRD 與實作。首頁顯示兩門可用課程與五個分類。

[11:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=710s) 
![Cadence 首頁，含有瀏覽課程按鈕與平台統計資料。](https://assets.ai.engineer/sites/aiecode2025/sha256/61c77578b7bb473fff06ab8526d4d807b0a49e65b2367521f965a944e036d92a.webp)

學習程式設計，依自己的步調

由經驗豐富的講師打造的結構化課程。追蹤你的進度、參加測驗，並培養真實世界的技能。

### 呼叫 Grill Me 技能

在代理對話中輸入 /grill-me 以載入技能，並開始提出釐清問題。Pocock 將它介紹為一種在與 AI 協作時減少認知落差的方法。

[12:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=743s) 
![練習頁面，指示使用者在代理對話中呼叫 Grill Me 技能。](https://assets.ai.engineer/sites/aiecode2025/sha256/496370b1d0a70d6b2dd80957d4acb706023d3e84273347646a4bbdee649903a9.webp)

這是 /grill-me 技能的介紹，與我介紹我最愛的五個技能的影片是分開的。它是我做過最有彈性的技能，我在寫程式以外也會使用它。

完成步驟

呼叫 Grill Me 技能

在你的代理對話中輸入 /grill-me

這會呼叫 Grill Me 技能。代理會從 .claude/skills/grill-me/SKILL.md 載入技能定義，並開始提出釐清問題。

### 工作坊課程計畫

課程計畫把 Grill Me 放在規劃區段中，它會把基本構想轉化為真正可行的內容。Pocock 指向一份提議以遊戲化來解決學生流失問題的客戶簡報。

[13:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=839s) 
![編輯器顯示工作坊的章節與課程，旁邊是儲存庫的檔案清單。](https://assets.ai.engineer/sites/aiecode2025/sha256/466374cc63c457f0aac1df5fde1b42fea6f093485bb164964a0d2aae46060df8.webp)

### 建立本機議題檔案

Pocock 將助理導向本機 Markdown 檔案。它載入 PRD 轉議題的技能，並表示會為之後的實作迴圈撰寫四個已達成共識的切片。

[52:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3142s) 
![程式助理載入 PRD 轉議題技能，並表示會把四個切片寫成本機 Markdown 檔案。](https://assets.ai.engineer/sites/aiecode2025/sha256/b022a43136d3580fe6a013f2c3bdafa141d08ee8cacf4530c812e565e2a7c41a.webp)

```text
https://github.com/mattpocock/ai-engineer-workshop-2026-project/issues/11
已中斷 · Claude 接下來應該改做什麼？

你這傻瓜。改為在本機 Markdown 檔案中建立它們，並參照本機版本的 prd-to-issues 技能

Skill(prd-to-issues)
已成功載入技能

我們已經在上下文中有 PRD，並且對拆分方式達成共識。讓我把這四個切片寫成本機 Markdown 檔案。

正在凝聚…（思考 2 秒）
```

### 從構想到實作的工作流程

經人類審閱的規劃會把構想轉化為 PRD 與看板待辦清單。接著由代理逐一處理票券，最後由人類進行 QA；研究與原型製作是選擇性的。

[52:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3159s) [52:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3166s) 
![工作流程總覽，列出構想、選擇性的研究與原型、PRD、看板、實作，以及 QA 或程式碼審查。](https://assets.ai.engineer/sites/aiecode2025/sha256/32cde72eb59d45aaa77691ae3b5a2bffa650ccab793e9d966a9db1039671e571.webp)

- 構想：針對應用程式、功能或重構，先有某種想法。
- 研究（選擇性）：如果執行過程需要困難的「探索」階段，建立 research.md 資產來快取這些探索結果。
- 原型（選擇性）：先以程式碼把想法推敲出來，以便及早取得回饋。提供之後可用於實作的資產。
- PRD：建立一個 Markdown 檔案來描述目的地，包含使用者故事與實作備註。
- 看板：把 PRD 轉換為個別票券，並標示阻擋關係。
- 實作：在迴圈中執行程式碼代理，處理看板上的所有票券。
- QA / 程式碼審查：建立 QA 計畫，供人類對已完成的工作進行 QA。

### AFK 任務選擇提示

此提示指示代理審閱議題與近期 commit、只處理 AFK 任務，並在新功能的追蹤子彈（tracer bullets）之前，優先處理關鍵修正與開發基礎設施。

[56:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3375s) 
![提示指示代理審閱本機議題與近期 commit，並為任務排定優先順序。](https://assets.ai.engineer/sites/aiecode2025/sha256/887fbda6b3931ef89f142744646bcd1d0bdaee3bb52d0c8a483855e48b4361e6.webp)

```markdown
# 議題

`issues/` 中的本機議題檔案會在上下文開始時提供。請解析它們，以了解目前開放的議題。

你只會處理 AFK 議題，不會處理 HITL 議題。

你也會收到一個檔案，裡面包含最近幾次的 commit。請審閱這些內容，以了解已完成的工作。

如果所有 AFK 任務都已完成，請輸出 <promise>NO MORE TASKS</promise>。

# 任務選擇

挑選下一個任務。請依下列順序排定優先順序：

1. 關鍵錯誤修正
2. 開發基礎設施

準備好測試、型別與開發腳本等開發基礎設施，是建構功能的重要前置工作。

3. 新功能的追蹤子彈（tracer bullets）
```

[56:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3379s) 
![編輯器顯示任務優先順序，並說明追蹤子彈（tracer bullets）。](https://assets.ai.engineer/sites/aiecode2025/sha256/09d77f8c8312bcf3757b6df797ad8602251dafff5323c5678525e79d7d35ee43.webp)

```markdown
# 議題

如果所有 AFK 任務都已完成，請輸出 <promise>NO MORE TASKS</promise>。

# 任務選擇

挑選下一個任務。請依下列順序排定優先順序：

1. 關鍵錯誤修正
2. 開發基礎設施

準備好測試、型別與開發腳本等開發基礎設施，是建構功能的重要前置工作。

3. 新功能的追蹤子彈（tracer bullets）

追蹤子彈是跨越系統所有層次的小型功能切片，讓你能及早測試並驗證方法。這有助於找出潛在問題，並確保在投入大量開發時間之前，整體架構是健全的。
```

### 完整任務優先順序清單

Ralph 提示會在新功能之前，優先處理關鍵錯誤修正與基礎設施。它要求先以小型的端對端追蹤子彈測試功能，再擴充其範圍。同一時間只會執行一個程式碼代理。

[56:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3414s) 
![編輯器顯示五項任務優先順序，以及追蹤子彈做法的摘要。](https://assets.ai.engineer/sites/aiecode2025/sha256/f1233fd026f0350398a32bf2fc1185cf902c3730c68c236e7a3a2c5b0709857d.webp)

```markdown
# 議題

promise>.

# 任務選擇

挑選下一個任務。請依下列順序排定優先順序：

1. 關鍵錯誤修正
2. 開發基礎設施

準備好測試、型別與開發腳本等開發基礎設施，是建構功能的重要前置工作。

3. 新功能的追蹤子彈（tracer bullets）

追蹤子彈是跨越系統所有層次的小型功能切片，讓你能及早測試並驗證方法。這有助於找出潛在問題，並確保在投入大量開發時間之前，整體架構是健全的。

TL;DR——先建置功能的一個小型端對端切片，然後再逐步擴充。

4. 打磨與快速改善
5. 重構
```

### 實作與回饋工作流程

提示會指示代理先探索儲存庫、使用 TDD，並在 commit 之前執行測試與型別檢查。commit 訊息必須包含決策、變更的檔案，以及下一次迭代的阻擋項或備註。

[57:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3437s) 
![編輯器顯示的指示內容：探索儲存庫、使用 TDD、執行檢查，並記錄 commit。](https://assets.ai.engineer/sites/aiecode2025/sha256/8cd545a232091fc00d9c2b74fa737db5205837a3fa692aed611807eb07125c57.webp)

```markdown
# 任務選擇
4. 打磨與快速改善
5. 重構

# 探索
探索儲存庫。

# 實作
使用 /tdd 完成任務。

# 回饋迴圈
在 commit 之前，先執行回饋迴圈：
- `npm run test` 執行測試
- `npm run typecheck` 執行型別檢查

# 提交（COMMIT）
建立 git commit。commit 訊息必須：
1. 包含已做出的關鍵決策
2. 包含已變更的檔案
3. 包含阻擋項或下一次迭代的備註
```

### 回饋、commit 與議題狀態

提示要求在 commit 之前執行測試與型別檢查；commit 中則記錄決策、變更的檔案，以及下一次迭代的阻擋項或備註。已完成的議題檔案會移至 issues/done/。

[57:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3446s) 
![編輯器顯示測試與型別檢查指令、commit 指引，以及移動已完成議題的指示。](https://assets.ai.engineer/sites/aiecode2025/sha256/1c67af16693557214ba606f8f24238d0edc027737a1af36e84e0d9c681f22880.webp)

```markdown
# 探索

# 實作

使用 /tdd 完成任務。

# 回饋迴圈

在 commit 之前，先執行回饋迴圈：

- `npm run test` 執行測試
- `npm run typecheck` 執行型別檢查

# 提交（COMMIT）

建立 git commit。commit 訊息必須：

1. 包含已做出的關鍵決策
2. 包含已變更的檔案
3. 包含阻擋項或下一次迭代的備註

# 議題

如果任務已完成，請將議題檔案移至 `issues/done/`。

如果任務尚未完成，請在議題檔案中加入備註，內容為
```

### 執行單一任務代理

Matt 執行 ./ralph/once.sh，帶著提示與議題啟動 Claude。代理被指示只處理單一任務，並開始探索儲存庫。

[57:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3457s) 
![終端機中，已在提示字元處輸入單一任務腳本的指令。](https://assets.ai.engineer/sites/aiecode2025/sha256/ee34a85cb425f215a3ef0c251d33689aba20ba16d3f0c5292375df0995c65f24.webp)

```text
mattpocock@Matt-Laptop:~/repos/ai/ai-engineer-workshop-2026-project$ ./
.agents/  .react-router/  issues/        ralph/
.claude/  app/            node_modules/  scripts/
.git/     drizzle/        public/
mattpocock@Matt-Laptop:~/repos/ai/ai-engineer-workshop-2026-project$ ./ralph/once.sh
```

[57:55](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3475s) 
![終端機顯示單一任務的指示，且代理開始探索儲存庫。](https://assets.ai.engineer/sites/aiecode2025/sha256/823cd236d1ccee15d7c090b5f8455c5cdeba22e1668d432ff6188735555c8fdb.webp)

```text
只處理單一任務。

讓我探索儲存庫，了解目前的狀態。
已列出 3 個目錄（按 ctrl+o 展開）
Explore（探索儲存庫結構）
  └ 初始化中…
處理中…（思考中）
```

### 代理探索儲存庫

Claude 搜尋儲存庫並讀取 package.json，同時 Pocock 開啟了一段關於他的 AI 程式開發設定的問答。

[58:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3485s) 
![終端機顯示代理正在執行儲存庫搜尋，並讀取套件檔案。](https://assets.ai.engineer/sites/aiecode2025/sha256/3e32c705e66c4becfd177f7089b09643aef03879139071db0bc1c1bd2dd5ba82.webp)

```text
.agents/          .react-router/  issues/        ralph/
.claude/          app/            node_modules/  scripts/
.git/             drizzle/        public/
mattpocock@Matt-Laptop:~/repos/ai/ai-engineer-workshop-2026-project$ ./ralph/once.sh

Explore（探索儲存庫結構）
  Bash(find /home/mattpocock/repos/ai/ai-engineer-workshop-2026-project -type f -name "*.json" | grep -E "(package|tsconfig|drizzle)" | head -20)
  執行中…
  Bash(ls -la /home/mattpocock/repos/ai/ai-engineer-workshop-2026-project/ | grep -E "^d")
  執行中…
  Read(package.json)
  （按 ctrl+b 在背景執行）

處理中…（思考中）
```

### 記錄被否決的決策

Pocock 指向 PRD 的範圍外（Out of Scope）區段，記錄這項工作不會處理的事項，有助於界定完成的標準。

[58:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3504s) 
![觀眾提問：討論結束後，被否決的決策及其理由要如何保留。](https://assets.ai.engineer/sites/aiecode2025/sha256/523ba2edaa943ac98f35f446d6a67267eb257d0dd25188e5319fb090ae4f1849.webp)

```text
匿名 · 3 個讚
你在保存 grill-me 工作階段的結果時，要如何保留負面決策（也就是你決定不做的事項）及其理由？

匿名 · 3 個讚
你的前端工作流程是什麼？你有試過 Pencil.dev 之類的工具嗎？

匿名 · 3 個讚
如何因應代理產生的程式碼超過我們能審查的量？要如何正確地平行化，並以有生產力的方式使用多個代理？

最新問題
匿名 · 1 個讚
你比較喜歡 GitHub issues、Markdown 檔案、Beads，還是其他方式？
```

### 尋找並審查 PRD 技能

Pocock 開啟 write-a-prd 技能，並指向其中的範圍外（Out of Scope）區段，用來記錄 PRD 不會處理的事項，有助於界定工作何時算完成。

[58:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3512s) 
![編輯器搜尋列出與 PRD 相關的檔案，背景則是包含 commit 與議題指示的提示。](https://assets.ai.engineer/sites/aiecode2025/sha256/104e48df0ee3ba121ba8dfbfc091ac848f600bf31b9d2d47a5510dcba515b8bc.webp)

[58:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3517s) 
![編輯器顯示 PRD 範本中的測試決策、範圍外與補充說明等區段。](https://assets.ai.engineer/sites/aiecode2025/sha256/a6f30e45b3c74137513a58ef53d3971fbc887a756f63803237abe6e01fe2e410.webp)

```markdown
## 測試決策
行為，而非實作細節）
- 哪些模組將會被測試
- 測試的既有參考（即程式碼庫中類似類型的測試）

## 範圍外
本 PRD 範圍外事項的描述。

## 進一步說明
關於此功能的任何進一步說明。

</prd-template>
```

### 觀眾提問

Matt 延後回答前端工作流程的問題，而問答清單中還提出了程式碼審查、平行代理、專案知識與議題追蹤等問題。

[58:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3529s) 
![觀眾問答清單，問題涵蓋前端工作流程、代理審查與專案知識。](https://assets.ai.engineer/sites/aiecode2025/sha256/0e628df4459d14c8c62d9f64c49dd002a4da9c49fb0e619708f00204c1169f4e.webp)

```text
匿名 · 3 個讚
你的前端工作流程是什麼？你有試過 Pencil.dev 之類的工具嗎？

匿名 · 3 個讚
如何因應代理產生的程式碼超過我們能審查的量？要如何正確地平行化，並以有生產力的方式使用多個代理？

Oleg · 3 個讚
你要如何追蹤跨任務的知識，例如專案的整體架構與歷史決策？

最新問題
匿名 · 1 個讚
你比較喜歡 GitHub issues、Markdown 檔案、Beads，還是其他方式？
```

### 審查代理產生的程式碼

Pocock 把觀眾的問題區分為審查能量與平行代理兩部分。他表示，他認為額外的程式碼審查是無法避免的。

[58:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3538s) 
![觀眾問答清單，特別標示一則關於程式碼審查與平行代理的問題。](https://assets.ai.engineer/sites/aiecode2025/sha256/ac89ad55bd9743739d9d70d6c1f1dcc47e33991cea003e9199312b99799e4917.webp)

```text
Q&A

匿名 · 4 個讚
如何因應代理產生的程式碼超過我們能審查的量？要如何正確地平行化，並以有生產力的方式使用多個代理？

匿名 · 3 個讚
你的前端工作流程是什麼？你有試過 Pencil.dev 之類的工具嗎？

Oleg · 3 個讚
你要如何追蹤跨任務的知識，例如專案的整體架構與歷史決策？

最新問題

匿名 · 1 個讚
你比較喜歡 GitHub issues、Markdown 檔案、Beads，還是其他方式？
```

### 代理評估實作任務

代理挑選議題 002（課程點數與儀表板）作為未被阻擋的第一個切片，接著檢視測試與路由。Pocock 建議在人類 QA 之前先進行自動化程式碼審查。

[1:05:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3923s) 
![編輯器終端機列出遊戲化任務，並找出未被阻擋的第一項任務。](https://assets.ai.engineer/sites/aiecode2025/sha256/7078bf363e9f1ea0af51e542b797ae7c0d0c590ef26d9859186719a3b6b4a87b.webp)

```text
好。我已經清楚掌握程式碼庫的狀況。讓我來評估這些議題：

- 001 - 父 PRD（不可執行）
- 002 - 課程點數 + 儀表板（無阻擋項，第一個切片）
- 003 - 測驗點數（被 002 阻擋）
- 004 - 連續紀錄追蹤（被 002 阻擋）
- 005 - 追溯回填（被 002 與 003 阻擋）

議題 002 是下一個任務——它未被阻擋，也是遊戲化系統的追蹤子彈。

在實作之前，讓我先閱讀需要理解的關鍵檔案。

已讀取 3 個檔案（按 ctrl+o 展開）

現在讓我看看既有的測試檔案，以理解其模式，並查看儀表板路由。

已讀取 3 個檔案（按 ctrl+o 展開）

讓我檢查 migrations 資料夾，以及完成課程的路由。
```

## 完整逐字稿

[0:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=0s) 我們準備好了嗎？

[0:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=16s) 三、二、一。

[0:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=17s) 好，各位。座位已經滿了，我們開始吧。我不想讓你們在這裡再等二十五分鐘……等某個任意的截止時間。歡迎大家。我是 Matt。呃，我是老師，我想現在我也開始教 AI 了。

[0:33](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=33s) 嗯，如果你還沒進來過，我們這裡有一個連結，就是今天我們要做的練習內容。這大概要花兩個小時，所以我們可能會從兩小時後才正式開始。

[0:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=46s) 這樣可以嗎，Mike？

[0:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=47s) 當然。

[0:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=47s) 好，很好。嗯，這場演講背後的理論，或至少是我過去大約六個月一直依循的論點，是這樣的：

[0:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=59s) 我們都認為 AI 是一種新的典範，對吧？AI 顯然正在改變很多事情。你們 [REDACTED:gender] 顯然對此很感興趣，所以你們才會來聽這場演講。

[1:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=67s) 我覺得，當我們談到 AI 是一種新典範時，我們卻忘了，軟體工程的基本功——那些在與人協作時真正關鍵的東西——跟 AI 搭配起來也非常好用。

[1:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=86s) 這正是我明天主題演講要談的內容，我會在那裡把它闡述得更完整。在這場工作坊中，我希望能把你們的注意力引導到這些事情上，也希望向你們證明我是對的，不過我們拭目以待。

[1:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=101s) 嗯，我可以先快速確認一下嗎？你們之中有多少 [REDACTED:gender]，嗯，在寫程式——有沒有人用 AI 寫過程式？如果你曾經用 AI 寫過程式，請舉手。

[1:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=109s) 很好。好，請保持舉手。呃，我們大家一起，呃，把腋下展示給全世界看吧。嗯，

[1:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=118s) 有多少人每天都用 AI 寫程式？

[2:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=122s) 很好。好，呃，如果你曾經因為 AI 而感到挫折，請保持舉手。[笑]

[2:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=127s) 好，很好。你們可以把手放下了。謝謝大家這種服從的表態，我真的很感激。另外，我們現場也會同步直播到 Gielgud Room。

[2:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=136s) 我沒有，呃……我們有沒有派人到 Gielgud Room 確認他們沒事？不知道。不過我看得到你們。呃，你們也有方式可以參與，我們這裡有一個，嗯，問答。

[2:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=148s) 我們會這樣進行……我其實很討厭問答，因為它不太民主。通常最健談的人才會參與並分享。

[2:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=159s) 所以我們會透過這個，嗯，問答來進行。那為什麼我們要等到三點四十五分？房間已經擠滿了，門也關上了。我百分之百同意。

[2:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=167s) 所以如果你想提問，我希望大家都到這個非同步的工具上來提問，之後我們可以互相投票，找出最好的問題，讓整個房間都能受益。

[3:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=180s) 所以我想先談談 LLM 那些奇怪的限制。而這些奇怪的限制，正是我們大部分工作所要圍繞的基礎。

[3:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=192s) 有一個叫 Dex Horthy 的人，他經營一家叫 HumanLayer 的公司，他提出了一個想法，那就是：

[3:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=201s) 當你使用 LLM 工作時，它們有一個智慧區與一個愚鈍區。當你剛開始使用 LLM，像是剛開啟一段新對話、從零開始時，那就是 LLM 最能發揮其最佳表現的時候。

[3:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=217s) 因為在那種情況下，注意力之間的關係壓力最小。每次你對 LLM 加入一個 token，就像是在足球聯賽裡加入一支球隊。

[3:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=226s) 想想看，每次你在足球聯賽裡加入一支球隊，就會多出多少場比賽。你就會想：噗、噗、噗、噗。它是二次方成長的。

[3:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=234s) 這是因為注意力關係幾乎是從每個 token 指向其他每一個 token，既包括位置上的關係，也包括個別 token 的意義。所以這表示，大約到百分之四十左右——或者說，我會把大約十萬（100K）當成我的新指標，因為不管你用的是……

[4:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=250s) 不論你用的是一百萬、呃，上下文視窗，還是二十萬，它始終都會落在這個門檻附近。

[4:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=257s) 然後它就開始變笨。所以，當你不斷把東西加進同一個上下文視窗，它就會越來越笨，直到做出很蠢的決定。

[4:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=267s) 如果這種感覺你很熟悉，請舉手。有嗎？很好。所以這表示，我們會希望把任務的大小控制在智慧區之內，對吧？

[4:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=279s) 我們不希望 AI 一口吞下超過它能咀嚼的量。這讓我想到一些老建議，像 Martin Fowler 在《重構》（Refactoring）中提到的，呃，《程式設計師修練之道》（The Pragmatic Programmer）也談過這一點。

[4:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=289s) 不要一口吞下超過你能咀嚼的量。把任務維持在小規模，這樣你作為人類開發者才不會慌張，也不會開始表現得像是進入了愚鈍區。

[5:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=301s) 但是要怎麼處理大型任務呢？假如你要處理一個很大的任務，比如，我不知道，複製一家公司，或做某件瘋狂的事，你要怎麼把它拆成小任務，讓每一個都能放進智慧區？

[5:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=316s) 其中一種做法，當然就是——我的意思是，這大概是 AI 公司希望你做的，也是最自然的做法——就是一直做、一直做、一直做。

[5:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=323s) 結果你會陷入愚鈍區，每次請求都要耗費大量 token。接著你再把它壓縮下來。我們等一下會正式談壓縮。然後你繼續做、繼續做、繼續做。

[5:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=332s) 再壓縮一次，繼續做、繼續做、繼續做。

[5:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=335s) 我認為這樣其實不太好用，因為沉積物越來越多……我們等一下再談。所以這裡的理論是——這也是我有一段時間在做的方式——我會使用這種多階段計畫，我會說：「好，我們有這個，嗯，第四項……」

[5:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=353s) 「這個很大、很大的任務。我們把它拆成小段，這樣就能切塊，在智慧區內完成每一小部分的工作。」

[6:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=362s) 有沒有人用過多階段計畫？對，這很常見，對吧？這大概就是我們一直以來的做法。說真的，我直到去年十二月之前都是這樣做的。

[6:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=374s) 任何稱職的開發者看到這個，都會說：「這是一個迴圈。」對吧？這就是一個迴圈。我們只是有階段一、階段二、階段三、階段四。

[6:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=384s) 為什麼我們不直接用階段 N 呢？對吧？

[6:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=389s) 階段 N，也就是我們基本上說：好，假設我們有一個在背景運作的計畫，然後我們在它上面迴圈，一直執行到完成為止。

[6:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=398s) 這時候，嗯，有沒有人聽過 Ralph Wiggum 這個軟體實踐？好，很好。那沒聽過 Ralph Wiggum 作為軟體實踐的人，請舉手。

[6:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=407s) 這樣比較像話了。好。所以有一個叫 Ralph Wiggum 的想法，呃，大致上就是以此為基礎，它的核心是你只需要指定旅程的終點。你說：好，我們建立一份 PRD，也就是產品需求文件，來描述「哇，好，我們要往哪裡去」

[7:06](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=426s) 「我們要去的方向」，然後我們只要對 AI 說：「做一個小改動。做一個小改動，讓我們越來越接近那裡。」Ralph 的效果還可以，但我比較喜歡多一點結構。

[7:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=437s) 所以，這就是我們在思考智慧區時的進展，也是我希望你們一開始就開始思考的地方。

[7:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=447s) LLM 的另一個奇怪限制是：LLM 有點像《記憶拼圖》（Memento）裡的那個人，對吧？它們會一直忘記。它們可以一直重置回基礎狀態。

[7:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=456s) 讓我把這張圖拉出來。我應該用投影片，我真的應該，但我比較喜歡在一個無限的 tldraw 畫布上隨意捲動。

[7:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=466s) 謝謝你，Steve。嗯，所以我希望你們理解的另一個概念是：每一次與 LLM 的工作階段，都會經過相同的幾個階段。首先，你有這裡的系統提示。

[7:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=478s) 這個灰色方塊基本上就是一直存在於你上下文中的東西。你會希望它越小越好，因為如果這裡面有很多東西——如果你有 25 萬個 token，我看過有人這樣放——那你還沒做任何事，就會直接陷入愚鈍區。

[8:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=495s) 所以你會希望它非常小。接著你會進入某種探索階段。這個藍色區塊，就是程式碼代理出去探索程式碼庫的地方。

[8:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=506s) 然後你進入實作，接著是測試，確保它能正常運作，執行你的回饋迴圈之類的事情。如果根據你做過的事，這感覺很熟悉，請舉手。

[8:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=517s) 對。這大致就是任何工作階段的主要基石。而當你清除上下文時，你就會直接回到系統提示。噗，你直接回到那裡。

[8:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=528s) 所以你會刪除之前的所有內容。如果你聽過壓縮，也請舉手。好，有些人沒聽過壓縮，那我們就快速展示一下它是什麼意思。

[9:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=540s) 舉例來說，我剛剛一直在跟我的 LLM 聊天。

[9:06](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=546s) 嗯，我想確保我們把基本功都講清楚，讓大家都在同一個頻道上。我剛剛一直在跟我的 LLM 聊天。

[9:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=554s) 我一直在談論一個我想建構的東西。字體大小如何？要不要放大一點？後面的朋友們？放大，放大。放大，放大，放大。唉。

[9:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=564s) 這次工作階段我用的是 Claude Code，但你不一定要用 Claude Code。事實上，不用 Claude Code 往往更好。嗯，所以我一直在和 LLM 聊天，大致規劃我接下來要做的事。

[9:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=575s) 它問了我一堆問題，我非常建議你們也這樣做。這裡有一個很小的狀態列，告訴我用了多少 token，精確的 token 數量。

[9:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=587s) 嗯，我在我的網站上有一篇文章，叫 AI Hero，如果你想要可以複製。這是……噢，哇，那個晃動，對吧？嗯，這對每一次程式工作階段都是非常關鍵的資訊，因為你需要確切知道用了多少 token，這樣才知道離愚鈍區還有多近。

[10:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=605s) 這絕對必要。所以我們來看看。我有兩個選項。我可以直接清除，

[10:11](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=611s) 錯了，回到零；或者我可以壓縮。

[10:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=615s) 當我壓縮時，它就會把所有對話——說實話，也不太多——壓縮到小得多的空間裡。

[10:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=624s) 用圖表來表示，大致會像這樣：你把工作階段裡的所有資訊都拿出來，基本上為它建立一份歷史，也就是一份書面紀錄，記載發生過什麼事。

[10:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=636s) 開發者不知道為什麼就是很愛壓縮，但我很討厭。

[10:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=640s) 我比較希望我的 AI 表現得像《記憶拼圖》裡的那個人，因為這個狀態永遠都是一樣的。每次都一樣。你清除它，就回到起點。

[10:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=651s) 所以如果你能做到這一點，並且能針對它做最佳化，那你就處在很好的位置。

[10:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=656s) 所以這就是我希望你們思考的兩件事，也就是我們與 LLM 工作時的兩個限制。它們有智慧區與愚鈍區，而且它們就像《記憶拼圖》裡的那個人。

[11:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=667s) 那我們來看第一個練習。我在做的時候，我的方式是會在上面一步步示範，也希望你們跟著敲打、動手做。

[11:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=681s) 以上只是一小段講解。現在我們來實際寫程式吧。如果有人來晚了，或者人在 [REDACTED:location] 的人，呃，請前往這個連結，

[11:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=692s) 就是上面這個連結，看看練習並複製儲存庫。你完全不必這樣做。如果你想的話，只看我做也可以。但我們自己去看看，看有哪些練習等著我們。

[11:45](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=705s) 所以基本上，嗯，這是我課程裡的東西。這是一個，呃，課程管理平台，基本上就是給講師、學生用的一種 CMS，而我們接下來要在這裡面建立一個功能。

[11:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=719s) 所以我會帶你們從功能的構想開始，一路做到為該功能建立 PRD，再到實作這個功能。

[12:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=728s) 希望你們能從這個流程中獲得靈感，並運用在自己的工作上。所以——

[12:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=735s) 呃，我們開始吧。我們首先會用一個，呃，對我來說非常重要的技能。那就是 Grill Me 技能。這個 Grill Me 技能非常精簡、非常小巧，它有助於防止我認為使用 AI 時最主要的問題之一：認知錯位（misalignment）。

[12:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=757s) 嗯，我在這裡反對的那個默默存在的想法，是「規格轉程式碼」（specs to code）的風潮。有人聽過「規格轉程式碼」這個說法嗎？

[12:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=767s) 請舉手。我想它也不算是真正的風潮，只是人們會說「規格轉程式碼」。它的意思是，人們會說：「好，你可以寫一個程式，或者你想建構一個應用程式，最好的方法就是先寫出一些規格，寫成某種文件，然後」

[13:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=785s) 「把那份文件變成程式碼。所以就是把它變成程式碼。怎麼做？你把它交給 AI。如果產生的程式碼有問題，你不看程式碼，而是回頭看規格。」

[13:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=797s) 你修改規格，然後就這樣一直做下去。這基本上就是另一個名字的 vibe coding，你實際上是在忽略程式碼。你不需要擔心程式碼。

[13:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=807s) 你只是不斷編輯規格，最後就這樣一直進行下去。我試過，我真的試過。結果很糟，行不通。因為你必須掌握程式碼。

[13:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=817s) 你必須理解裡面有什麼，你必須去塑造它，因為程式碼是你的戰場。所以——

[13:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=824s) 我們接下來就要往這個方向走。來，我們做一些練習。我希望你們前往這個頁面，也就是 Grill Me 技能的頁面，而在這個儲存庫裡，我們有一則來自我們夥伴的 Slack 訊息

[13:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=837s) 呃，它在哪裡？它位於儲存庫的根目錄，在……

[14:04](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=844s) 它在哪裡？Client Brief.md。這是 Sarah Chen 傳來的 Slack 訊息。不知道為什麼，Claude 總是選 Sarah Chen 當名字，我也不知道為什麼。嗯，它說，在 Cadence（我們的課程平台）中，我們的留存數字不太理想。

[14:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=861s) 學生註冊、上幾堂課，然後就流失了。我很希望在平台中加入一些遊戲化機制。所以當你面對這樣的構想時，你需要找到某種方法把它變成現實。

[14:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=871s) 假設 Sarah Chen 是你的客戶。你的預算很緊，而且需要很快完成。你要怎麼做？嗯，

[14:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=878s) 如果你在做這件事時會進入規劃模式，請舉手。有人很常使用規劃模式嗎？好。嗯，我們快速喊一下。有沒有人對於你會怎麼處理這件事有其他想法？

[14:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=889s) 或者任何——如果你……什麼，你的第一個落腳點會是什麼？對。

[14:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=894s) 多問一些問題。

[14:55](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=895s) 抱歉？

[14:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=896s) 多問一些問題。試著釐清目的是什麼，以及目前的狀態如何。

[15:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=900s) 對，沒錯。我們假設 Sarah Chen 去度假了。你完全不知道是怎麼回事，對吧？呃，她剛剛發了這則訊息。你必須在出發前處理它。

[15:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=907s) 嗯，我的第一個落腳點，是我會選這個特定的技能。我會先清除上下文。

[15:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=915s) 我會把你移除，你不需要待在那裡。然後我會說，嗯，我要呼叫一個技能，也就是 Grill Me 技能。

[15:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=927s) 我們快速確認一下。如果你不知道這是什麼，請舉手。

[15:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=932s) 好。噢，抱歉，抱歉。讓我說得更具體一點。如果你不知道我打斜線然後輸入某些東西是在做什麼，請舉手。

[15:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=942s) 有人——大家大致都理解那是什麼嗎？我是在呼叫一個技能。我在呼叫 Grill Me 技能。然後我要做的是，我會說「Grill Me」，並把客戶簡報傳進去。

[15:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=954s) 所以現在，LLM 基本上只有幾樣東西。它只有這個技能，以及我想做什麼的描述。

[16:04](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=964s) 這基本上就是我每次開始使用 AI 做任何工作時的方式。

[16:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=969s) 在它探索程式碼庫的同時，我只想讓你們看看 Grill Me 技能做了什麼。它就在儲存庫裡，所以你們可以自己去看。

[16:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=977s) 它非常短。「請不斷地詢問我關於這份計畫的每一個面向，直到我們達成共同理解。沿著設計樹的每一條分支走下去，逐一解決相依關係。」

[16:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=988s) 對於每一個問題，都要提供你建議的答案。一次只問一個問題，呃，等等等等。我在和 AI 合作時注意到的事情，特別是在規劃模式下，是它會非常熱切地想替我產出一份計畫。

[16:45](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1005s) 它會說：「好，我想我已經掌握足夠的資訊了。我要直接，噗，規劃。規劃。」而我發現的是，

[16:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1013s) 我當時真正努力想找的，是能表達我所要之物的文字，而不是那種東西。Frederick P. Brooks 在《設計的設計》（The Design of Design）中有一句很棒的話，談的正是設計概念。

[17:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1025s) 當你和別人一起處理新東西時，當你們大家都在共同建構某樣東西時，

[17:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1032s) 那麼所有參與者之間就會有一個共享的想法，那就是設計概念。而我意識到，我和 Claude 之間就需要這個。我需要的是，

[17:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1042s) 我需要達成共同理解。我不需要一個產物，我不需要一份計畫。我需要和 AI、和我的代理處在同一個頻道上。

[17:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1051s) 這是非常有效的方法。所以希望……好了，很好。首先，它已經完成了探索。它呼叫了一個子代理，而該子代理在 Opus 上花掉了，呃，大約九十七、九十三點七 k 個 token。

[17:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1067s) 嗯，它現在問了我第一個問題。很好。我們可以看到，即使子代理燒掉了大量 token，我的 token 用量其實並沒有增加太多。

[17:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1079s) 如果你不知道子代理是什麼，請舉手。這是個重要的問題。大家對子代理都清楚嗎？好，我簡單說明一下定義：這個，這個子代理，也就是這個 Explore 子代理，它基本上是呼叫了另一個 LLM，而那個 LLM 有獨立的上下文視窗，

[18:18](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1098s) 然後那個 LLM 會把摘要回報回來。所以子代理就像一種委派。你把任務委派給子代理，它熱切地去做、探索大量內容，然後只把重要的東西一點一滴地回饋給上層的協調代理，也就是父代理。

[18:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1114s) 所以，好，希望你們也看到了同樣的情況。它已經完成了 explore。我們現在有第一個問題了。點數經濟：哪些動作會獲得點數，各獲得多少？

[18:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1124s) 喔，好，這時候你其實可以問它一些問題，來加深你對儲存庫的理解。我顯然非常熟悉這個儲存庫，因為我是寫它的人，但你可能不太清楚發生了什麼事。

[18:55](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1135s) 所以我們說：「我的建議是，保持簡單，一開始只有兩個點數來源。」很棒的是，它不只給了我們一個問題來對齊我們的理解，我們還得到了一個建議。

[19:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1148s) 我經常發現 AI 的建議非常好，所以我就直接說：「略過影片觀看事件，它們很雜亂，也容易被鑽漏洞。」我同意。

[19:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1156s) Sarah 問：「它會把課程保留在基本功能裡嗎？」

[19:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1160s) 是的。看起來不錯，夥伴。現在，我通常的做法是口述給 AI。我通常是跟 AI 聊天，而不是在這裡打字。但這是一台比較新的筆電，我沒辦法讓我的聽寫軟體在上面運作，因為 Windows 很爛。

[19:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1178s) 嗯，那麼，點數應該要追溯嗎？既有的課程進度紀錄都有完成時間戳記。這是個非常棘手的問題，對吧？我們真的應該回頭把所有課程進度事件都回填嗎？

[19:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1193s) 如果你要完整實現這個功能，這類問題就必須達成共識。這是我沒有考慮到的，Sarah Chen 肯定也沒有考慮到。

[20:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1201s) 我要它追溯嗎？嗯。我們在這裡做個投票吧。我們應該回頭把所有紀錄都回填嗎？如果你認為我們應該回填所有紀錄，請舉手。

[20:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1213s) 如果你認為我們不應該回填所有紀錄，請舉手。房間裡有不少，呃，猶豫不決的人。我會說，

[20:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1222s) 你知道的，這就是你和 AI 之間會進行的那種討論。你們會越來越有共識。好，我就照這個建議做，因為我很懶。

[20:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1231s) 也請注意，我是如何能與 AI 保持互動的。我沒有——你知道的，它很快就會把這些問題丟給我。

[20:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1239s) 我不必跑去查 Twitter 之類的。等級。進度曲線是什麼？對，這看起來差不多。例如，好，所以希望你們應該能和 AI 一起逐步完成這些，並基本上努力達成共識。

[20:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1256s) 而這個 Grill Me 技能，可以持續很久。我曾經讓它問我四十個問題，也讓它問過八十個問題。有些人甚至讓它問了一百個問題。

[21:06](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1266s) 字面上來說，你會坐在那裡跟 AI 聊一個小時。而你最後得到的，基本上就是這份對話歷史，它作為你正在建立的設計概念的產物，效果非常好。

[21:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1279s) 這也可以這樣運作。你可以和某個人開會，比如一位可能是領域專家的人。也許我會和 Sarah 開會。我把那次會議的逐字稿餵進去，嗯，我不知道，Gemini 會議之類的，或者你們用的任何工具。

[21:33](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1293s) 你把它拿來，丟進一場 grill 工作階段，然後把你原本沒有考慮到的那些假設都拷問一遍。所以這最後會成為一種很好的方式，來吸收外界的輸入，並加以轉化與驗證。

[21:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1309s) 好，我們看看。我真的很想把這件事做完，但我也不想就這樣坐在這裡，對著你們跟 AI 聊個一千天。

[21:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1318s) 所以我就直接說好。我們看看會發生什麼。我跟你們說，呃，你們可以在本機上稍微玩一下這個，我們現在來開始一個小小的問答環節。

[22:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1332s) 那我們來看看這要怎麼進行。

[22:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1335s) 我們可以把門關上嗎？我會把麥克風音量調大，很吵。嗯，我們看看。Mike，我們可以，呃，把門關上嗎？噢，已經關上了。標示為已回答。

[22:25](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1345s) 很好。所以我希望你們做的是……這裡有冷氣嗎？對，我想這裡有一些冷氣。這裡有一些冷氣。你們不會被晒到。

[22:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1355s) 我快被烤熟了。呃，所以我希望你們去 Slido，你們可以在這裡加入。如果，如果你們沒有在做練習，就去 Slido 玩一玩，對一些好問題投票。

[22:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1369s) 我只是要再跟 AI 聊一下，嗯，直到我們到達一個停頓點。所以，連續紀錄（streaks）會獲得點數嗎？

[22:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1376s) 嗯，連續紀錄是獨立的。我們看看它還會想出什麼。

[23:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1393s) 遊戲化的 UI 應該放在哪裡？我們就放在儀表板上吧。

[23:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1399s) 我基本上會掃過這些，快速跳過。那我們的 Slido 進行得怎麼樣？

[23:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1404s) 好。我有試過 Spec Kit、OpenSpec 或 Taskmaster，來取代 Grill Me 技能嗎？我覺得它們比較冗長，還是比較有結構的替代方案？這是個很好的問題。市面上有很多不同的框架，能幫你建立這種規劃流程。

[23:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1421s) 我個人認為，在這個階段——當沒有明顯的贏家、沒有所謂唯一正確的方法，而且一切都在不斷變化時——你需要盡可能擁有你整個規劃技術棧。

[23:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1434s) 我在許多學生身上注意到的是，

[23:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1439s) 他們傾向於過度使用某一套技術棧。他們會陷入困境，而且因為他們不擁有這套技術棧，也對整體沒有可觀測性，他們就只會說：「啊，這行不通。」

[24:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1452s) 「這很糟。」而如果你掌控整個東西，那你至少知道要怎麼修，或者有可能知道怎麼修。所以即使我基本上在給你們一套技術棧，我仍然相信控制反轉，你應該要掌控自己的技術棧。

[24:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1472s) 嗯，b-b-burr。我可以按 ze-zero 嗎，拜託？回饋。抱歉？回饋。抱歉，剛才有很多含糊不清的話。我可以——回饋。Claude 底部有四個選項，他們要你按「忽略」。[笑]

[24:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1488s) 謝謝。我很抱歉。[笑]怎麼，你不想給 Claude 好的回饋？為什麼，你怎麼了？[笑][笑]

[24:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1497s) 啊，好。很好。嗯，Grill Me 技能問的很多問題，不一定適合開發者，反而比較適合 PO（產品負責人）。在較大的團隊中，應該由誰來使用？

[25:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1505s) 嗯。如果你曾經做過結對程式設計，請舉手。有人做過結對程式設計嗎？對。現在，把手放下，然後如果你曾經和 AI 做過結對程式設計，再次舉手。

[25:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1520s) 對。感覺如何？好嗎？你享受嗎？我認為和 AI 做結對程式設計是個很棒的點子，因為房間裡有第三個人，會不斷地考你、問你問題。

[25:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1531s) 如果你不知道答案，那就應該是你、領域專家與 AI 在同一個房間。如果你對實作有疑問，那就應該是你、一位同事開發者與 AI 在同一個房間。

[25:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1541s) 你知道的，你們可以在團隊中一起處理這些問題。我想，我們等一下會看實作，你會看到如何讓實作快得多，而且……

[25:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1553s) 但我認為真正關鍵的決策，也就是那些需要人類參與的決策，實際上需要很多人，而房間裡有多少人其實並不重要。

[26:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1561s) 你其實可以來一場，呃，和 AI 一起的群體程式設計（mob programming）。嗯，我最喜歡的 meta-prompting 工具是什麼？我想我大概已經回答過了。嗯，這裡沒有冷氣。

[26:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1572s) 就將就一下吧。呃，我要如何在 Grill Me 工作階段之後，把對話當成資產來使用？嗯，我們等一下會談到。

[26:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1580s) 嗯，好。我真的很想……我想人為地加快速度。Ralph 迴圈。就，就，就用 Ralph 迴圈自己來一次。我，我……就是這樣。所以有人剛才說：「好，用 Ralph 迴圈處理這個。」

[26:33](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1593s) 但這很關鍵，因為我沒辦法對這個做迴圈，對吧？我沒辦法，嗯……我認為在 AI 時代有兩種任務：一種是人在迴圈中的任務，也就是需要人坐在那裡去做的，就像現在這樣。

[26:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1610s) 我們就是人在迴圈中。我們是多位人類在迴圈中。另外還有 AFK 任務。這類任務是人可以離開鍵盤，而且沒關係的。

[26:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1618s) 實作，正如我們接下來會看到的，可以轉換成 AFK 任務。但規劃，也就是這個對齊階段，必須是人在迴圈中的。必須如此。

[27:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1630s) 所以我得自己做，很遺憾。嗯，我不知道。呃，給我一長串你所有的建議吧。我現在正在辦一場工作坊。[笑]

[27:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1644s) 所以我人為地需要你多出一點力。[笑]

[27:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1652s) 那我們看看它會怎麼做。呃，我們在它做事的同時，再回答幾個問題。

[27:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1657s) 我對 PM 或其他非開發角色做 vibe coding 任務有什麼看法？嗯。

[27:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1666s) 嗯，我之後可能會再回來談這個。我先把它留著不答。

[27:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1671s) 有個小小的謎團。我注意到我沒有在 Grill Me 中使用 ask user questions 的 UI。為什麼？嗯，在 Claude Code 裡有一個特定的 UI 可以叫出來，我很快回答一下這個。

[28:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1683s) 呃，用 AskUserQuestion 工具問我一個問題。

[28:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1690s) 這個 UI，嗯，在 Claude 裡面有點壞掉，而我真的很討厭它。

[28:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1697s) 你注意到我用的是 Claude，但我其實不太喜歡 Claude。像是，你其實可以自由選擇任何你喜歡的系統來使用這個方法。這就是那個 UI 的樣子。

[28:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1706s) 第一次看到時它很討喜，但你會發現它其實在很多方面都壞掉了。

[28:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1712s) 好，它回傳了什麼？噢，天哪。[笑]

[28:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1715s) 噢，不。所以在它做事的這段時間，讓我先教一點東西。這裡的計畫是，我們把 Grill Me 技能拿來，然後基本上需要找到某種方法，把它轉化為一個目的地。

[28:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1733s) 我們需要去到，呃……我們基本上需要弄清楚這件事的形狀。這就是我們在做的事情。我們是在 grilling 工作階段中，弄清楚任務的形狀。

[29:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1745s) 而為了把它轉換成一堆可供 AI 執行的具體行動，我們基本上需要弄清楚目的地。我們需要知道要去哪裡。

[29:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1756s) 我們需要知道整件事的形狀。所以我認為我們需要兩份基本文件。我們需要一份記錄目的地的文件。

[29:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1767s) 噢，不。它太不夠亮了。好了。還是不夠亮。好了。

[29:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1775s) 我們需要某個東西來記錄目的地，還需要某個東西來記錄旅程。換句話說，我們需要一份文件，來搞清楚這到底長什麼樣，列出所有使用者故事，並定義完成的標準，接著我們還需要弄清楚要怎麼切分。

[29:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1793s) 所以這就是我們接下來要去的地方。所以一旦我們完成了 grilling 工作階段……

[29:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1799s) 對，它看起來很棒。太好了。我很喜歡。它回答了它自己的二十二個問題。好，就是這樣。這很能代表 grilling 工作階段的樣子。

[30:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1809s) 所以到目前為止，我已經用了二十五 K 個 token，而其中的全部，或者說大部分，都是寶貴的內容。我想把它留著。我有二十五 K 個很好的 token 在那裡。

[30:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1824s) 我想要做的是，把它總結成某種目的地文件。所以這是，嗯，下一個練習，我們要去……

[30:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1835s) 呃，我們要撰寫一份產品需求文件。而產品需求文件，也就是 PRD，它的功能就是目的地文件。它的形狀其實不重要。

[30:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1851s) 我有一個我偏好、也相當喜歡的格式。但你也可以自己選擇格式，或是採用你們公司使用的格式。

[31:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1860s) 而我們真正在做的是——噢，不，嗯，我太擔心那個了。

[31:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1865s) 我們真正在做的，是總結我們目前已經有的設計概念。而且

[31:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1872s) 所以，我們來試試看。我要發起這個，我會說：「縮放到最底部。」我要做的，就只是說：「寫一份 PRD。」

[31:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1883s) 我們現在可以看看那個技能。

[31:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1886s) 寫一份 PRD。這個技能會做幾件事。

[31:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1894s) 它首先會要求使用者提供一段很長、很詳細的問題描述。你可以不先做 grilling 就直接寫 PRD，但我就是喜歡先 grill，然後再寫 PRD。

[31:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1903s) 接著你可以讓它探索儲存庫，我們其實已經做過了。然後我們讓它對使用者進行無情的訪談，也就是又一次的 grilling 工作階段。

[31:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1912s) 接著我們開始組合一份 PRD 範本。這在儲存庫裡可以找到，如果你想看看。基本上，它長這樣。

[32:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1921s) 我們有一些問題陳述，也就是使用者面臨的問題、解決方案，以及一組使用者故事。而這些使用者故事基本上定義了這件事是什麼。

[32:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1929s) 你們如果當過開發者，應該見過類似的東西。嗯，有 Cucumber 這種語言可以用來寫這些，或者我們基本上也可以自己寫。

[32:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1942s) 然後我們會列出所做的實作決策，以及，非常關鍵的，還有測試決策。所以，

[32:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1951s) 我要執行這個。好，它完成了它的工作。啊！

[32:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1957s) Windows，讓我把那個關掉。謝謝。

[32:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1960s) 我不知道我為什麼買了一台 Windows 筆電。我想我只是喜歡挑戰。嗯，

[32:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1966s) 所以它一開始會給我的，是一組它想要修改的建議模組。

[32:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1974s) 嗯，我會思考這件事是有深層原因的。所以這是，

[32:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1978s) 在這個階段，我們有了一個構想，我們已經把構想寫成規格，我們也對要做的事達成了某種共識，接著我們需要開始思考程式碼。

[33:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=1990s) 因為在這個時候，我們需要——嗯，這不是規格轉程式碼。這不是我們忽略程式碼的地方。我們在整個過程中都實際地把程式碼放在心上。

[33:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2000s) 而我喜歡的做法，是思考一組建議要修改的模組。我們會回到這個想法，也就是持續設計你的系統，並且把你的系統放在心上。

[33:33](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2013s) 所以它說建議為遊戲化服務撰寫測試。它是唯一一個有實質邏輯的深層模組。這些模組看起來沒問題。對。看起來不錯。

[33:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2024s) 然後它會把一份 PRD 推出來。

[33:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2028s) 為了設定上的方便，我讓它在本機建立一組議題。所以它基本上會在這個 issues 目錄中建立一份 PRD。但我平常的做法，

[34:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2041s) 你可以自己去看看，就是去我的工作儲存庫，也就是 github.com/mattpocock/coursevideomanager，就在這裡上方。在這裡面，這基本上是我做的一個應用程式，我一直在用它來錄影片之類的事情。

[34:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2062s) 我大概……我查了一下資料。我想我在這裡錄了大約一千支影片，或者什麼瘋狂的數字。你可以在這裡看到它有七百四十四個已關閉的議題。

[34:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2072s) 這基本上就是我放進這裡的所有 PRD 和所有實作議題。所以這就是我通常喜歡做事的方式。

[34:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2082s) 所以這就是我正在做的……好了，就是這樣，對。我就說好，然後，嗯，

[34:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2089s) 把那個議題輸出。我們看看。它就在這裡面。所以我們有問題陳述。人們註冊課程。嗯，解決方案、使用者故事，呃，十八個使用者故事，看起來不錯。

[35:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2102s) 一些實作決策，等級門檻等等。這就夠了。我們已經把我們要去的地方，以及我們要做的事情，釐清了。

[35:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2110s) 所以我們就是這樣做的。我們基本上進行一次 grilling 工作階段，然後就把它變成一個資產。現在，請舉手。我應該要審閱這份文件嗎？如果你認為我應該審閱這份文件，請舉手。

[35:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2123s) 對，我不，我不看這些。我不看這些。我不看它們的原因是，我在這個階段到底在測試什麼？我在——嗯，當我讀它的時候，

[35:33](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2133s) 我在測試什麼？我在——我試圖測試的失敗模式是什麼？我知道 LLM 很擅長摘要，因為它們確實很擅長摘要。

[35:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2142s) 我已經和 LLM 處在同一個頻道上了，對吧？使用 Grill Me 技能，我們就有了共享的設計概念。所以如果我有共享的設計概念，我要做的就只是檢查 LLM 的摘要能力。

[35:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2156s) 所以我不太會讀這些。我們來做問答吧，因為我感覺你們已經迫不及待了。然後我想我們大概會休息五分鐘，好讓我的嗓子休息一下，也讓你們能趕上練習的進度，如果這樣可以的話——

[36:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2170s) 好，那我們來一場小小的問答。

[36:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2174s) 呃，如果我不喜歡 Claude Code，那我到底喜歡哪一個？嗯，

[36:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2179s) 呃，你有聽過這句話嗎，嗯，

[36:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2183s) 呃，「民主是治理國家最糟糕的方式，除了其他所有方式之外」？我對 Claude Code 的感覺大概就是這樣。

[36:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2190s) 呃，這個我們已經回答過了。呃，既然現在已經有「Fix the TS, make no mistakes」這種東西，你對於開發者現在需要非常深入理解 TypeScript，有什麼看法？我不太懂這個問法，但我想我理解它的意思，那就是：

[36:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2208s) 我相信程式碼非常重要，這點會貫穿整場工作坊，而且糟糕的程式碼庫會造出糟糕的代理。如果你的程式碼庫是垃圾，那麼在這個程式碼庫上工作的代理，產出的也會是垃圾。

[37:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2222s) 我們等一下會更深入地談這件事。所以我認為，深入理解這些工具、深入理解程式碼，會讓你成為好得多的開發者，也能從 AI 中獲得更多。

[37:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2234s) 呃，這也回答了那個問題。很好。

[37:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2239s) 呃，離開那裡。你在那裡。

[37:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2244s) 既然現在我們有一百萬個 token 可以用，我們真的會想要利用它嗎？

[37:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2250s) 我注意到最近愚鈍區好像變得沒那麼愚鈍了。好，這是個很好的問題。這又回到我們最初關於愚鈍區的想法。

[37:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2261s) 呃，我、嗯，我錄製 Claude Code 課程時用的是二十萬的上下文視窗，而我推出課程的那天，他們宣布了一百萬的上下文視窗。[笑]

[37:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2273s) 我的看法是，Claude Code 基本上做的就是這樣。咻！基本上，他們給你的愚鈍區變多了。那麼，這對於你想從大型上下文視窗中擷取資訊的任務來說是好的。

[38:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2287s) 如果你想丟給它五本《戰爭與和平》的副本之類的，然後你想找出所有，呃，

[38:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2294s) 呃……我想不起《戰爭與和平》裡的某個角色。呃，我為什麼會從這個開始？它擅長檢索，但不太擅長程式開發。所以我目前認為，智慧區大約是 100K。

[38:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2308s) 智慧區會變大，那會是非常好的改進。所以各位，我們要休息五分鐘，如果可以的話——主要是讓我的嗓子休息，你們也可以動一動，或拿杯飲料。

[38:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2320s) 我注意到有些人眼睛有點睡意，我希望我們在接下來的部分保持清醒，如果可以的話。所以我們休息五分鐘，然後待會見。

[38:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2329s) 好嗎？所以我們有 PRD，我不會唸它，那是我們的目的地文件。在我們繼續前進之前，快速掃一下有沒有好問題。

[39:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2342s) 還有，重新發現軟體工程師在當今世界中的角色，你建議的前三個學科是什麼？嗯，跆拳道我聽說不錯。我、我——我不知道要怎麼回答這個問題。

[39:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2355s) 嗯，不過還是謝謝你問。嗯，我建議的前三個學科。水電。我是說——抱歉？水電。水電是個好選擇。對，對，對。對。我不知道那算不算一門學科。

[39:25](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2365s) 呃，我請過的水電工通常都不太有紀律。嗯，

[39:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2370s) 好，所以我們現在有了目的地，好嗎？嗯，

[39:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2377s) 很好。那我們到底要怎麼抵達目的地？我們——我們有一份有點模糊的 PRD。我們要怎麼把它切開，才不會讓東西掉進愚鈍區？

[39:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2389s) 換句話說，我們有第四個任務。我們要怎麼把它拆成這種多階段計畫？嗯，在這個時候，你大概會說：「好，Claude，給我一個多階段計畫，帶我抵達這個目的地。」

[39:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2399s) 對吧？這樣還說得過去。這就是我們以前的做法。但我現在有一種比較好的做法，那就是

[40:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2408s) 我喜歡用它建立一塊看板。如果你不知道什麼是看板，請舉手。

[40:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2417s) 嗯，很好。好。看板基本上就是一組票券，你把它們貼在牆上，票券之間有阻擋關係。所以我們來看看它在這裡大概長什麼樣子。

[40:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2427s) 這是我們身為開發者已經工作很久的方式，基本上從敏捷興起以來就是如此。而它在這裡呈現的，我們可以看到，它建議把這個設定拆成五個不同的任務。

[40:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2443s) 第一個是 schema 與遊戲化服務。嗯，看起來很不錯。這個不被任何東西阻擋。我們甚至可以在這裡看到，它也把它標示為 AFK 類型。

[40:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2454s) 還記得我前面講的人在迴圈中與 AFK 嗎？這就是 AFK 任務。這是我們可以直接交給代理去執行的事情。

[41:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2461s) 連續紀錄追蹤。好，看起來不錯。然後把點數與連續紀錄接入課程測驗完成流程。這會被一和二阻擋。追溯回填。這只被一阻擋。

[41:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2473s) 然後這個被所有任務阻擋。好。

[41:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2479s) 嗯。現在，我認為這個——你可能會問，為什麼我們不直接讓它產生這些議題？為什麼不直接交給 AI？

[41:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2488s) 為什麼我需要參與其中，對吧？因為它已經給了我們一組相當不錯的工具選擇。為什麼我需要審閱這個，並想清楚接下來要做什麼？

[41:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2497s) 我的看法是，這做起來真的很便宜，在我完成 PRD 之後，非常快就能完成，而且我可以立刻看到一些問題。

[41:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2507s) 在你思考這段旅程應該長成什麼樣子時，有一個非常、非常重要的技巧。而且

[41:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2517s) 它其實回到一個很經典的想法，來自《程式設計師修練之道》，叫做追蹤子彈（tracer bullets）或垂直切片（vertical slices）。

[42:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2527s) 而追蹤子彈確實改變了我實際思考

[42:11](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2531s) 如何讓 AI 挑選自己任務的方式。系統有層次，對吧？你的系統中有不同的層次。這些可能是不同的可部署單元。你可能有一個資料庫放在某處。

[42:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2543s) 你可能有一個 API，它可能靠近資料庫，但位於另一個部分。你可能有一個前端，放在完全不同的地方，例如 CDN。

[42:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2550s) 或者在這些可部署單元之內，你可能還有各自的不同層次。舉例來說，在我們正在工作的這個程式碼庫中，我們有大量不同的服務。我們有 quiz service、team service、user service、coupon service、course service，而這些服務彼此之間有相依關係，所以它們基本上就像一個個獨立的層次。

[42:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2570s) 嗯，我注意到的是，AI 很喜歡水平式地寫程式。也就是它喜歡一層一層地寫。所以換句話說，在階段一，它會把所有資料庫的東西、所有 schema、所有，你知道的，與該單元有關的所有東西都做完。

[43:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2588s) 然後它會進入階段二，把所有 API 的東西都做完。接著再在上面加上前端。

[43:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2594s) 有人能告訴我，這張圖哪裡有問題嗎？為什麼這樣做不好？如果你有答案，請舉手。對。

[43:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2601s) 你沒有完整的回饋迴圈。

[43:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2603s) 正是如此。在你真正開始或完成階段三之前，你都得不到工作的回饋。所以你真正需要做的是——在到達階段三之前，你其實沒有在測試所有層次是否能一起運作。

[43:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2621s) 你沒有一個整合過的系統可以拿來測試。所以，取而代之，你需要思考垂直的層次。你需要思考跨越你所需要的所有層次的、細薄的功能切片。

[43:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2634s) 這是一種更好的工作方式，對 AI 的工作方式也更好，因為這意味著在階段一結束時，或在階段一進行中，它就能針對整個流程獲得回饋。

[44:04](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2644s) 所以對我來說，這意味著在上面這個 PRD 轉議題的技能裡，

[44:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2653s) 我寫的是：「使用垂直切片，把 PRD 拆成可獨立領取的議題，追蹤子彈以本機 Markdown 檔案的形式撰寫。」我們先找到 PRD。

[44:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2663s) 呃，如果這是新的工作階段，再次探索程式碼庫。我們起草垂直切片。所以我們把 PRD 拆成追蹤子彈議題。順帶一提，追蹤子彈基本上就像防空砲手在做的事，這其實是個相當暴力的概念，呃，你仰望天空，而那時是晚上。

[44:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2681s) 如果你只是射出普通的子彈，你根本不知道自己射向哪裡，對吧？你可能看得到飛機，但你看不見子彈飛到哪裡去了。

[44:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2689s) 追蹤子彈的做法，是在子彈上附加一點點磷光或磷之類的東西，讓它飛行時會發光。所以這表示，大約每第六發子彈，你就能在天空中看到一條線，因此你就能得知自己瞄準的位置有沒有偏差。

[45:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2702s) 所以這就是——這就是這裡的概念：我們提高回饋的層級，並且能對正在建構的東西幾乎即時地獲得回饋。因為沒有這個，AI 在到達後面的階段之前，基本上是在盲目寫程式。

[45:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2714s) 我們有一些垂直切片的規則，我們會盤問使用者，然後建立議題檔案。所以我在這裡看到的是，即使我已經告訴它要做垂直切片，它還是自己提議先建立遊戲化服務。

[45:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2734s) 那只是一個切片，而在我看來，那感覺像是水平切片。我特別希望在第一個垂直切片中看到的是 schema 的變更，或某些 schema 的變更。

[45:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2744s) 我希望看到某個新服務被建立，並且在前端有它的最小化呈現。所以我希望它是穿過各個垂直切片，而不只是水平切片。

[45:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2752s) 這樣說得通嗎？

[45:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2754s) 對。

[45:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2754s) 好，那我要把 AI 狠狠罵一頓。壞孩子。不。[笑][笑]

[46:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2762s) 我不會為了開玩笑而浪費 token。所以，第一個切片太水平了。我就先從這裡開始，看看它會不會理解。這作為一個概念說得通嗎？

[46:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2774s) 而我想，擁有那個，嗯……我非常喜歡回去翻那些老書的原因是，在這個時代，我們真的在試著，嗯，用英文把最佳的軟體實踐說出來。

[46:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2789s) 而這些書，那些二十年前的書，已經做過這件事了，如果你想把它放進提示裡，那真是一座金礦。但即使如此，它每次都不會，嗯，做得完美。

[46:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2799s) 所以，為課程完成給予點數，並在儀表板上顯示。是的，那是一個很漂亮的垂直切片，因為它確實是一大塊東西。它在那裡做了很多故事，但我們最後會看到一些可見的東西，而 AI 之後就能夠在此基礎上加入更多。

[46:55](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2815s) 你看得出為什麼這比第一個更好嗎？很好。呃，看起來很棒。

[47:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2821s) 所以我們現在越來越接近了。而在家裡跟著看的人，雖然你們不在家，但你們明白這個意思，也希望會看到同樣的東西，並開始培養同樣的直覺。

[47:11](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2831s) 在我建立這些 GitHub 議題的同時，我們開放提問吧。

[47:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2836s) 巴、巴、巴、巴。或者不是 GitHub 議題，呃，是本機議題。

[47:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2840s) 我什麼時候才會停止用 Windows？永遠不會。你的，呃——好，我們等一下再談。[笑]

[47:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2846s) AI 怎麼決定何時停止 grilling？因為 AI 可以不停地問。我們能不能有更聰明的方式來決定停止點？是的，它的確會，呃，那些 grilling 工作階段可能非常激烈。

[47:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2856s) 而這些技能的好處是，你可以調整它們。如果你覺得 AI 一直猛烈地轟炸你、轟炸你、轟炸你，你就可以告訴它稍微收斂一點，或讓它設定停止點之類的。

[47:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2869s) 所以如果這是你經常遇到的失敗模式，那你就，嗯，改掉那個技能就好。

[47:55](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2875s) 呃，我還在用「極度簡潔、為了精簡而犧牲文法」嗎？嗯，我大約五個月前給過大家一個提示，基本上是為了提高你計畫的可讀性。

[48:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2888s) 所以當你使用規劃模式時，你可以把它放進你的 CLAUDE.md，然後你可以說，好，沒錯，核准那個。

[48:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2897s) 我們打開 CLAUDE.md。我有 CLAUDE.md 嗎？也許沒有。我——我其實不太常用 CLAUDE.md。我只是要在這裡放一個假的東西。嗯，當——不。

[48:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2911s) 和我說話時，呃，為了精簡而犧牲文法。[鍵盤敲擊聲]

[48:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2920s) 而這個提示，呃，在我閱讀計畫時對我非常有用，因為它意味著計畫會生成出來，而且會非常簡潔、非常好讀，通常很，呃，精簡。

[48:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2931s) 但我後來放棄了這個想法，改用 grilling 工作階段，因為我注意到——我就是不想讀計畫。我想要的是和 LLM 處在同一個頻道上。

[49:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2942s) 我希望它對我提出很有攻擊性的問題。而當我不再讀計畫時，我就不需要它們精簡。所以我把計畫在目的地文件中，視為最終的狀態，而我不需要那個最終狀態是精簡的。

[49:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2955s) 希望這回答了你的問題。呃，你認為 PM 與其他角色未來融合的〔REDACTED:origin〕對峙，會有什麼結果？呃，我完全不知道。

[49:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2966s) 我不是評論家。我完全不知道。

[49:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2970s) 呃，好。所以我們應該在幾次核准之後，

[49:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2977s) 呃，最後會得到一組議題。現在，

[49:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2981s) 我們建立的這些議題，設計上是可以獨立領取的，這表示這塊看板最後看起來會大致像這樣，你有

[49:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2993s) 基本上一組票券，彼此之間有大量獨立的關係。所以這個要先完成，才能做這個。這個要先完成，才能做這個，還有這個，假設我們這邊還有另一個。

[50:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3005s) 這個要先完成，才能做這個。這表示你可以開始平行化。你可以開始讓代理同時處理這些任務。

[50:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3015s) 因為，對，這個要先完成，然後這兩個

[50:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3022s) 可以同時由獨立的代理領取。如果你做過任何一種代理平行化的工作，請舉手。好，很好。所以這讓你能，嗯，把那些計畫最佳化地轉換成，呃，基本上就是有向無環圖（DAG），讓你能在這裡有三個階段，其中你有

[50:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3047s) 階段一。呃，讓我把那個拖過來移動一下。

[50:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3051s) 呃，在這條線上面，你做這一個。然後階段二，你做它下面的兩個，然後階段三，你做第三個，把它加到那裡。

[51:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3063s) 而當你想到可能會有——這可能會——這是一個相對簡單的計畫，但你可能同時有許多不同的計畫在運作。這表示你可以做非常好的平行化，我們等一下會再談這個。

[51:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3073s) 所以這就是為什麼我比較喜歡這樣設定的看板，而不是循序的計畫，因為循序的計畫基本上只能被一個代理接手。所以這個——它跑到哪裡去了？

[51:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3087s) 在這裡。對，這個計畫，這基本上只有一個迴圈，對吧？因為我們有編號的階段，而且它們無法平行化，所以只有一個代理能處理這些。這樣說得通嗎？

[51:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3100s) 好。所以我們有議題了。啊，拜託。不要再問我——噢，不，它正在 GitHub 上建立它們。我真的不想要那樣。噢，不。你這傻瓜。[笑]

[51:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3113s) 改為在 issues 中建立它們。不對。那還不夠精確。呃，你這傻瓜。改為在本機 Markdown 檔案中建立它們，並參照本機版本。

[52:11](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3131s) 抱歉讓你們看到這個。所以到了這個點，我們就有一堆本機議題，可以開始循環處理並實作，而人類就是在這個時候離開迴圈。

[52:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3149s) 所以，到目前為止——讓我拉出一個，嗯，我們正在探索的這個流程的完整概覽。

[52:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3157s) 到目前為止，我們從一個構想開始。為後面的觀眾放大一點。

[52:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3167s) 然後我們已經就這個構想對自己進行過 grilling。我們可以跳過研究與原型，但我們把它變成一份 PRD，也就是目的地文件。接著我們又把那份 PRD 變成一塊看板，而這些步驟都經過人類審閱。

[53:04](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3184s) 現在進入實作階段，我們退後一步，讓代理——嗯，讓一個代理，或多個代理，去處理那塊看板。

[53:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3195s) 這表示，對，我們在規劃上花了很多時間，但這意味著我們已經為代理排好了大量工作。我們可以把它想成白班與夜班。

[53:25](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3205s) 這是人類的白班，對吧？規劃一切，把所有東西都準備好。然後一旦我們把它交給夜班，AI 就可以無人值守地工作。

[53:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3214s) 但那會長什麼樣子？嗯，所以我只要——噢，對，允許它。完美。

[53:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3223s) 所以這看起來就是，如果我們前往下一個練習，

[53:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3227s) 也就是，嗯，嗯，嗯。實際上，就是這裡的最後一個練習，執行你的 AFK 代理。

[53:55](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3235s) 我其實是把它叫做 Ralph，因為它基本上就是一個 Ralph 迴圈。而這裡的這個提示，我想非常仔細地帶大家看一遍。

[54:06](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3246s) 它在這裡做的第一件事，基本上是我們會執行 Claude，並且要鼓勵它完全無人值守地工作。我一會兒會展示這個腳本大致長什麼樣子。

[54:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3259s) 但你會說：好，來自 issues 的本機議題檔案，會在上下文開始時提供。

[54:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3264s) 我們這樣做的方式是，如果你看這裡儲存庫內的 once.sh，

[54:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3269s) 我們有的，基本上就是一個 bash 腳本，它會抓取所有議題，它們都位於 Markdown 檔案中，然後我們把它們 cat 到一個本機變數裡。

[54:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3281s) 所以那個 issues 變數包含了整個待辦清單中的所有議題。

[54:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3287s) 然後我們抓取最近五次 commit。我等一下會解釋原因。接著我們抓取提示，然後直接執行 Claude Code，權限模式設為接受編輯，然後基本上把所有資訊都傳給它。

[55:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3302s) 這就是實作者的樣子。所以這大概就是這種迴圈非常非常簡單版本的樣子。當然，這不是迴圈。

[55:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3309s) 這只是執行一次。迴圈在上面的 AFK 版本裡，它要複雜得多，而這裡的關鍵是，我們同樣在 Docker 沙箱中執行它。

[55:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3322s) 所以我不希望你們在筆電上安裝 Docker，因為我們就會變成「你需要下載一個特殊映像檔」，如果那樣做，我們會把會議的 Wi-Fi 拖垮。

[55:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3331s) 所以我，我會向你們示範，但你們不需要自己執行。我等一下會解說。但基本上，這裡的這個 once 迴圈，

[55:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3341s) 咚、咚、咚，我們基本上就是執行這個我們將一再重複的東西的一個版本。所以這就是人在迴圈中的版本。而這是必要的。

[55:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3354s) 一再重複執行是必要的，因為你會看到代理做了什麼，也會看到它最後是如何運作的。而如果你需要對提示做任何調整，你就可以做。

[56:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3363s) 我們來看看提示。嗯，所以本機議題檔案會被傳入。你只會處理 AFK 議題。這說得通。如果所有 AFK 任務都完成了，就輸出這個「不再有任務」的東西。

[56:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3380s) 然後下一件事，挑選下一個任務。所以

[56:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3386s) 我們在這裡做的，基本上就是執行一份待辦清單，或者說策展一份待辦清單，讓我們的 AFK 代理去領取。這就是開頭所有這些設定的目的。

[56:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3398s) 在這裡——一路到這塊看板——我們基本上就是在為夜班建立一份任務待辦清單。而夜班，也就是這個 Ralph 提示，它對於什麼是好的任務有它自己的想法，所以接下來挑選。

[56:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3416s) 我，呃——我確實談過平行化。我等一下會給你們看，但這基本上是一個循序的迴圈。我們一次只會執行一個程式碼代理。

[57:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3423s) 這是讓大家，嗯，先試水溫的好方法。

[57:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3429s) 所以它優先處理關鍵的錯誤修正、開發基礎設施，然後是追蹤子彈，然後是打磨與快速改善，以及重構。然後我們就有一個非常簡單的指示，告訴它如何完成任務。

[57:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3441s) 所以我們探索儲存庫，使用 TDD 完成任務。我等一下會談到那個。

[57:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3447s) 然後我們執行一些回饋迴圈。所以，我們就試試看，看看會發生什麼。很好。它已經建立了議題檔案。我們應該可以開始了。

[57:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3456s) 我要取消這個。清除，然後我要執行，

[57:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3460s) 呃，它在哪裡？Ralph once.sh。如果你跟著做，也可以做同樣的事。

[57:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3468s) 所以我們可以看到，它就是在這裡面執行 Claude，帶著提示和所有已被傳入的議題。而當它在做它的事情時，

[57:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3479s) 你們大概對這個設定，以及我決定把所有程式碼都委派給 AI 的做法，有一些問題，對吧？所以，我們在它開始站穩腳步的時候，來一場快速的問答吧。

[58:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3494s) 呃，好。巴、巴、巴、巴、巴。我把那些拿掉。

[58:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3503s) 在將 Grill Me 工作階段的結果保存下來時，你要如何保留負面決策，也就是你決定不做的事情，以及它們的理由？呃，很好的問題。答案很簡單：在 PRD 裡，呃，寫一個 PRD 的部分，底下有一個區段，列出範圍外的事項。

[58:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3521s) 也就是我們不會在這份 PRD 中處理的事情，這對於定義完成的標準非常重要。

[58:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3527s) 如果你還有其他問題，歡迎在 Slido 上提出。

[58:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3531s) 呃，我的前端工作流程是什麼？好，那是個很好的問題。我想我等一下會回答。

[58:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3538s) 要如何處理代理產生的程式碼超過我們能審查的量？要如何正確地平行化，並以另一種方式有效使用多個代理？好，那，嗯……這裡有兩個問題。

[59:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3548s) 嗯，如果你覺得現在做的程式碼審查比以前更多，請舉手。

[59:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3556s) 對，當然。嗯，我不認為有辦法避免這件事。

[59:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3562s) 如果我們把所有程式碼工作都委派給代理，

[59:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3567s) 你會注意到，這裡的實作是唯一真正無人值守的部分。我們接著還需要對工作進行 QA，並對工作進行程式碼審查，對吧？而如果我們執行這些迴圈，基本上一次就要實作四個議題，就很難同時遵守「pull request 要小而自給自足」的原則，對吧？

[59:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3589s) 就像，小而自給自足的 pull request，意味著你需要執行較少的迴圈，或較短的迴圈之類的。或者你可能會做一大疊 PR，但那看起來也很糟。

[1:00:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3600s) 那還是只是更多需要分開審查的程式碼。老實說，我還不知道這個問題的答案。我想我們只需要準備好做更多的程式碼審查，基本上就是這樣。

[1:00:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3610s) 這一點並不好玩。這不是一件好玩的事。我說這句話，我自己也覺得不好受，但我認為這大概就是事情正在發展的方向。

[1:00:18](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3618s) 這是個很好的問題。呃，我們可以也問幾個來自現場的問題嗎？我們不用麥克風，但呃，如果你現在就有問題要問我，請舉手。

[1:00:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3631s) 好。

[1:00:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3632s) 所以這個方法從構想到 QA 程式碼審查，看起來非常線性。當然，真實世界要雜亂得多。所以你會有許多並行的構想，而且，呃，沒有人掌握全貌。

[1:00:45](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3645s) 呃，當你在處理某件事時，另一件事會以錯誤的形式出現。

[1:00:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3649s) 對。

[1:00:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3650s) 你要怎麼處理這種雜亂？你要如何收緊回饋迴圈？

[1:00:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3653s) 很好的問題。所以這個問題是，如果你是獨立開發者，這一切看起來都很棒，但實際上要怎麼在團隊中實施？你要如何收集團隊的回饋？

[1:01:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3662s) 我的回答是，如果你在上面有一個構想，而——基本上，從構想到目的地的這段旅程，是你需要和團隊一起想清楚的，對吧？

[1:01:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3675s) 所以上面這些東西，基本上是團隊的事情。你懂我的意思嗎？這個……所以如果你有一個構想，然後你對它做一次 grilling 工作階段，而你有一個不知道怎麼回答的問題，那你就需要像我們前面說的那樣，把團隊拉進來。

[1:01:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3688s) 然後你可能會需要說：好，聽著，我們只需要建構一個原型。我們真的需要把這件事敲定。我們需要一個領域專家可以動手擺弄的東西。

[1:01:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3696s) 喔，好，我們可能需要把一個第三方函式庫整合進來。我們可能需要做一些研究。我們可能真的需要來回討論，找到一個能讓我們發揮最大效益的第三方服務。

[1:01:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3708s) 我們可能需要帶著我們在那裡收集到的資訊，回到構想階段。所以一路到旅程中的那份 PRD，那是你需要讓團隊參與的部分。

[1:01:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3717s) 那是這些資產會被分享、被爭論的地方，你會收到對它們的評論請求，而那個迴圈會一直磨下去、磨下去，直到你找出要去哪裡為止。

[1:02:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3729s) 一旦你找出要去哪裡，你就可以開始做看板的實作。但這基本上非常值得爭辯，而且……你會在各個階段之間來回跳動。

[1:02:18](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3738s) 這說得通嗎？對。

[1:02:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3740s) 你的原型不需要 PRD 嗎？

[1:02:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3743s) 再說一次，抱歉。

[1:02:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3743s) 你不會想要為你的原型準備一份 PRD 嗎？

[1:02:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3746s) 問題是，你是否想要為了建立原型而走完整個工作階段？你的原型不也需要 PRD 嗎？

[1:02:33](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3753s) 我們快速談一下原型。有人問，要怎麼讓這個方法適用於前端。

[1:02:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3759s) 比如，怎麼……因為前端對人眼非常敏感。你需要人眼一直看著前端，確保它看起來是好的。

[1:02:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3768s) AI 其實沒有眼睛。它可以看程式碼，但它……前端是多模態的。所以我在嘗試把 AI 接到，比如說 agent-browser 或 Playwright MCP，讓它……

[1:03:04](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3784s) 你可以給它工具，讓它能夠瀏覽前端，並看看圖片，但根據我的經驗，它在這方面還不是很好，而且它無法在成熟的程式碼庫中做出漂亮的前端。

[1:03:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3796s) 它可以勉強生出一個。但你能做的是，你說：「好，呃，我想要一些關於這個前端可能長什麼樣子的點子。給我三個原型，嗯，我可以在一個可丟棄的、呃，可丟棄的路由中點來點去，決定哪一個看起來最好。」

[1:03:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3812s) 然後你把那個原型的產物拿來，再餵回 grilling 工作階段，或對它取得回饋，諸如此類。這樣回答了你的問題嗎？

[1:03:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3821s) 原型就是，你知道的，它很雜亂。它的目的是讓你在流程的早期就獲得回饋。所以這是處理前端程式碼的好方法，也是一般檢視軟體架構的好方法。

[1:03:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3830s) 我們再來一個問題。好，你。

[1:03:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3831s) 好。在你的系統中，你如何同時尊重架構、設計、API 合約，以及與你更大系統的契合，還有安全性限制，以及各種類似的限制？

[1:04:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3845s) 好，這個問題很多。問題是，你要怎麼符合既有的架構？你要怎麼做，嗯，

[1:04:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3852s) 你要怎麼讓它符合你的程式碼庫的程式碼規範，像是——或者

[1:04:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3856s) 對，架構設計、API——

[1:04:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3859s) 對

[1:04:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3859s) ……會限制你設計的安全性規則。

[1:04:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3862s) 好，我等一下再回答，可以嗎？所以希望我們已經開始有些東西在醞釀了。它現在正在 explore 階段。

[1:04:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3876s) 嗯，很想直接開始讓它 AFK 地執行。

[1:04:41](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3881s) 也許我會，也許我不會。嗯，它基本上在做的是探索儲存庫。接下來它會根據我們想要的內容開始實作。我們在它執行的同時，再來一個問題吧。

[1:04:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3891s) 好。

[1:04:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3892s) 為什麼不在人類審閱之前或之後，加入一個 AI QA 步驟？

[1:04:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3898s) 對。所以問題是，為什麼你不讓 AI 來做 QA？

[1:05:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3905s) AI 來做 QA。那……我一下子被術語淹沒了。嗯，為什麼你不讓 AI 測試它自己的程式碼？當然，你絕對可以。

[1:05:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3914s) 我想，在它執行的這段時間，好，它對程式碼庫已經有了清楚的掌握。它正在評估議題。它正在處理議題 [REDACTED:generic_id] 的下一個任務。

[1:05:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3924s) 我想我等一下會再向你們展示。嗯……因為你絕對應該在實作的過程中加入自動化審查的步驟。所以你有你的實作。

[1:05:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3935s) 然後你應該——因為 token 相當便宜，而且 AI 其實非常擅長審查東西——你應該在人工 QA 之前，讓它審查自己的程式碼。

[1:05:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3943s) 我發現這能抓到大量不同的錯誤，而且

[1:05:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3948s) 運作方式是，我會畫一個小圖，假設你有一個實作，它在智慧區中耗用了大量 token，如果你讓它試著進行審查，它就會在愚鈍區中進行審查。

[1:06:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3965s) 所以審查者會比實際實作的那個東西更笨。如果我們假設這是，呃，我們保持一致。那是審查，那是實作。

[1:06:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3975s) 但如果你清除上下文，那你基本上就能在智慧區中進行審查，這正是你想要的位置。

[1:06:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3987s) 我們來看看我們的實作進展如何。好，很好。它正在產生一個 migration。那看起來很不錯。我們已經開始產出一些程式碼了。

[1:06:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3997s) 我在一邊，啊哈，來了。TDD。

[1:06:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4003s) 我們來談 TDD，然後我想我們會再休息一下。TDD，我發現，對於從代理身上榨取最大價值來說是絕對必要的。呃，如果你知道 TDD 是什麼，請舉手。

[1:06:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4016s) 好。好。TDD 是測試驅動開發（test-driven development）。它基本上在做的是一種叫做紅、綠、重構（red-green refactor）的事情。如果你查看程式碼庫，你會找到一個技能，它真正描述了如何進行紅、綠、重構，並教導 AI 如何進行。

[1:07:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4033s) 所以它做的是先寫一個會失敗的測試。所以它會說：「好，我已經把我正在做的事拆解清楚了，我只要寫一個會失敗的測試，然後我需要讓實作通過它。」

[1:07:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4048s) 我發現，首先，這會為程式碼庫加入測試，而且這往往會為程式碼庫加入好的測試。所以我們有了這個遊戲化服務。

[1:07:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4058s) 它看起來是用一些既有的東西來建立測試資料庫。測試失敗，因為模組還不存在。好，我們確認了紅燈，然後它會執行測試，希望它會通過。

[1:07:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4072s) 我發現，呃，如果你曾經遇過 AI 寫出糟糕的測試，請舉手。

[1:07:58](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4078s) 對。它往往會試圖在測試上作弊，因為它是分層進行的。它會先做完整個實作，然後在它下面的那一層做完整個測試層。

[1:08:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4088s) 呃，我就直接說：對，你可以使用 npx vitest。而用這個技巧，要作弊通常困難得多，因為它是在寫程式碼之前，先對程式碼進行掛勾。

[1:08:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4104s) 所以我發現，對於能做到的地方，TDD 真的非常、非常好，事實上它好到我會圍繞著讓 TDD 運作得更好，來調整我整個技術。

[1:08:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4115s) 我看到有些人眼皮開始下垂。這裡真的很熱。你們無法想像這裡上面有多熱。我們再休息五分鐘吧。我想我們大概四十五分的時候回來。

[1:08:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4126s) 好好休息一下。我們大約六、七分鐘後回來，到時我會談談我如何思考模組，如何建構程式碼庫，讓這一切成為可能。

[1:08:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4137s) 我剛剛一直在跟 AI 搞來搞去，我們最後產生了一個 commit。所以我們有東西可以測試了。議題編號二已經完成。

[1:09:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4145s) 這是做了什麼。這大概就是 Ralph 迴圈完成時的樣子，你會得到一小段摘要。嗯，而我們現在有東西可以 QA 了。

[1:09:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4155s) 因為我們做了回饋迴圈，或者說因為我們做了追蹤子彈，因為我們說：「好，在這之後給我們一些可以審查的東西」，所以我們可以立刻去 QA 它。

[1:09:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4164s) 現在，沒有什麼比看別人做 QA 更無聊的了，但希望我們可以玩一玩。我們來檢查一下它到底能不能運作。事實上，在我去那裡之前，我想先把剛剛發生的事情梳理一遍，也就是我們看到它在儀表板上建立了一些東西，

[1:09:45](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4185s) 然後它執行了回饋迴圈。所以它就執行了測試與型別檢查。

[1:09:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4191s) 現在，TDD 顯然非常重要，而它之所以重要，是因為這些回饋迴圈對 AI 來說至關重要，是讓 AI 產出任何合理東西的必要條件。因為沒有這個，AI 基本上就是在盲目地寫程式，對吧？

[1:10:06](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4206s) 你必須、必須，嗯……如果你的程式碼庫沒有回饋迴圈，你永遠、永遠都不可能從 AI 得到像樣的輸出。而且，你常常會發現，你的回饋迴圈的品質，基本上會決定你的 AI 能寫出多好的程式碼。

[1:10:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4224s) 這就是天花板。所以如果你從 AI 得到糟糕的輸出，你通常需要提升回饋迴圈的品質。我們等一下會談如何做到這點。

[1:10:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4235s) 嗯，所以它執行了，呃，npm run test、npm run type check。它遇到一個型別錯誤，並且需要用一點漂亮的 TypeScript 魔法來修正。

[1:10:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4244s) 很好。是的，型別或等級門檻的數字。好。

[1:10:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4249s) 唉，你知道我為什麼不再教 TypeScript 了嗎？因為現在 AI 什麼都懂了。嗯，

[1:10:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4254s) 所以它執行了測試，通過了，看起來很好。所以我們現在這個儲存庫裡有兩百八十四個測試。相當不錯。

[1:11:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4263s) 我、我確實覺得，嗯，前端在這裡很難測試。我們基本上只是在測試服務。所以如果我們往上看，我們建立了一個遊戲化服務，

[1:11:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4273s) 然後我們有針對該服務的測試。你可以看到服務本身與測試本身。現在，如果我在這裡做程式碼審查，我會先去審閱測試，確認測試測的是合理的東西，然後再去審閱程式碼本身，

[1:11:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4288s) 確保它不會做什麼太瘋狂的事情，對吧？最關鍵的是，我真的需要，嗯，看一下儀表板。我要以學生身分登入。

[1:11:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4300s) 噢，如果它讓我登入的話。也許它不會讓我登入。拜託。好，登入了。我用 Emma Wilson 的身分登入，進入課程。呃，我們假設我有一門 TypeScript 入門課程。

[1:11:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4312s) 繼續學習。嗯，是的，我完成了這一課。出錯了。我想大概是因為我沒有，

[1:12:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4323s) 呃，SQLite 錯誤。我沒有正確的資料表。所以我需要一個 point events 資料表。Point events 是個奇怪的資料表名稱。我不太確定它當時在想什麼。

[1:12:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4332s) 呃，我們先暫停。我想我們應該執行 NPMDB migrate 或 push。

[1:12:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4339s) 我記不得是哪一個了。但你大概懂這個意思了，對吧？我、我不會讓你們忍受看我做 QA，因為那實在太無聊了。

[1:12:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4348s) 嗯，但在這個時候，我基本上會回去。我會，嗯……讓我重新打開專案。

[1:12:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4355s) 呃，我會——這是一個關鍵時刻，嗯，在這裡手動做 QA 非常重要，因為 QA——噢，天哪，哪裡出錯了？

[1:12:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4366s) 好了。QA 就是我把我的意見，呃，重新加諸於程式碼庫的方式，也就是我如何施加我的品味。你常常會發現，外面有些團隊試圖把這整個流程的每個部分都自動化，他們往往會——

[1:13:06](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4386s) 呃，如果你試著把構想的產生自動化、把 QA 自動化、把研究自動化、把原型自動化，你最後得到的應用程式，我覺得就是缺乏品味，而且很糟。

[1:13:22](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4402s) 也許它們根本不能運作，或者甚至不能按照預期運作，或者就是毫無美感。在建構這些東西時，你需要人的觸感，因為沒有它，你最後只會得到粗製濫造的垃圾（slop）。

[1:13:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4412s) 而我們在這裡不是在生產粗製濫造的垃圾。我們是想產出高品質的東西，所以這就是 QA 的用途。

[1:13:39](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4419s) 所以在這最後一個部分，我要做兩件事。第一件，我會先告訴你們如何——你腦中大概有個問題：假設我正在處理一個程式碼庫，而它是個糟糕的程式碼庫。

[1:13:54](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4434s) 它是一個非常複雜的程式碼庫，AI 在裡面從來做不出好的工作，而或許大多數踏進那個程式碼庫的人，也做不出好的工作。

[1:14:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4443s) 怎麼——我，要怎麼——我要怎麼改善那個程式碼庫？第二件事，我會向你們展示我的平行化設定。那我們就先來談糟糕的程式碼，好嗎？

[1:14:14](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4454s) 現在，圖在哪裡？圖表在這裡。找到了。

[1:14:20](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4460s) 在他的書《軟體設計的哲學》（The Philosophy of Software Design）中，John Ousterhout 談到了

[1:14:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4466s) 理想的模組類型。假設你有一個看起來像這樣的程式碼庫。這裡的每一個方塊都是個別的檔案，而這些檔案會從中匯出東西。

[1:14:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4478s) 你知道的，它們有一些東西，你從檔案中取出後用在其他地方。所以你可能會有這些奇怪的相依關係，例如這個檔案可能依賴那個檔案，或依賴另一個檔案。

[1:14:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4489s) 如果這些檔案很小，而且它們不太匯出很多東西，那麼 John Ousterhout 基本上會稱它們為淺層模組（shallow modules），也就是它們不太，嗯……

[1:15:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4502s) 看起來有點像，呃，這樣。如果我——嗯，其實不行，我畫不出一個好的圖。它們基本上就是非常、非常多的小區塊。而這對 AI 來說很難導航，因為它並不真正理解所有東西之間的相依關係。

[1:15:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4515s) 它無法算出所有東西在哪裡。你知道的，它必須手動地遍歷整個圖，然後說：好，這個依賴那個。這個依賴那個。

[1:15:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4523s) 這個依賴那個。而這樣一來，測試也很困難，因為你要在哪裡畫出測試邊界？你要分別測試每個模組嗎？

[1:15:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4535s) 就像字面上畫出一個測試邊界——不，別這樣做。圍住這一個？

[1:15:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4540s) 然後再圍住下一個，再下一個？

[1:15:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4546s) 還是你應該把它們分成大群？你應該說：好，我們要把所有相關的模組一起測試，然後就，你知道的，祈禱它們能運作？

[1:15:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4557s) 嗯，這意味著——我想糟糕的測試大多看起來就是那樣：AI 基本上會試圖把每一個微小的函式都包進它自己的測試邊界，然後分別測試那些東西能不能正常運作。

[1:16:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4572s) 但這樣做的結果是，當，比如說，這個模組呼叫那兩個模組時，

[1:16:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4579s) 所以它依賴這兩者，那麼這個模組可能會把函式的順序弄錯，或者那個可憐的模組裡面有一些值得單獨測試的東西。

[1:16:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4589s) 而如果你把它包進測試邊界，你要怎麼辦？你要 mock 另外兩個模組嗎？這要怎麼運作？

[1:16:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4597s) 所以，弄清楚如何建構一個易於測試的程式碼庫，在這裡是至關重要的，因為如果我們的程式碼庫容易測試，那麼我們的回饋迴圈就會更好，而 AI 在我們的程式碼庫中就會做出更好的工作。

[1:16:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4612s) 這說得通嗎？那麼，一個好的程式碼庫應該長什麼樣子？

[1:16:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4617s) 嗯，不是那樣。它應該長這樣，

[1:17:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4623s) 也就是你會有 John Ousterhout 所說的深層模組（deep modules），也就是那些在外面有一個小介面、對外提供小而簡單的介面，但內部卻有大量功能的模組。

[1:17:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4636s) 這表示，它們很容易測試，因為你只需要——假設這個和那個之間有一個相依關係。

[1:17:25](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4645s) 我的箭頭正常嗎？對，好了。然後

[1:17:30](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4650s) 你要做的就是，只要在那一個模組周圍圍上一個大的測試邊界，就是上面這個，你就能抓到很多好東西，

[1:17:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4660s) 因為你測試的功能很多，而真正呼叫模組的人，也就是呼叫者，會有一個簡單的介面可以使用。所以這並不，並不太棘手。

[1:17:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4670s) 這說得通。深層模組與淺層模組。這很好。這個淺層版本很糟。而我發現，如果沒有，呃，或者如果你不，

[1:18:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4682s) 呃，如果你沒有仔細盯著 AI，它就會產生一個看起來像這樣的程式碼庫。所以你在指揮它的時候必須非常、非常小心。而這也是為什麼，如果我們看一下 PRD 裡面——

[1:18:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4696s) 嗯，PRD 跑哪去了？它在 issues 裡面。它在遊戲化系統裡面。嗯，找不到。當然找不到。在這裡。

[1:18:25](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4705s) 然後我在這裡面有，嗯，資料模型，還有模組。所以它特別說明：好，這個遊戲化服務是一個新的深層模組，我們要圍繞它做測試。它會有這個特定的介面，而且它會有，嗯——好，我們也要修改進度服務。

[1:18:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4726s) 我們也要修改課程路由。我們也要修改儀表板路由，等等。所以——我對於要編輯的模組非常具體，而且我確保在整個規劃以及之後的實作過程中，始終把那張模組地圖放在心上。

[1:19:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4740s) 這說得通嗎？非常、非常有用。它還有另一個用處。它不只讓你的應用程式更容易測試，你還可以玩一個小小的心理把戲。

[1:19:11](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4751s) 在你們等待那是什麼的時候，我要去把水杯裝滿。

[1:19:18](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4758s) 呃，讓我從你們身上拿個回答。所以如果你覺得，請舉手，

[1:19:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4767s) 呃，如果你覺得自己跟 AI 一起工作時，比以往任何時候都更辛苦。

[1:19:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4772s) 好。呃，如果你覺得自己對程式碼庫的熟悉程度，比以前更低，請舉手。

[1:19:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4780s) 對。這是真實存在的。嗯，因為我們做事很快，因為我們委派了更多的工作，我們最後會失去對程式碼庫的掌握感。而如果我們失去了對程式碼庫的掌握，我們就無法改善它，而我們基本上是把它的形狀交給 AI 來決定。

[1:19:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4799s) 我不認為那是好事。但那我們要怎麼，

[1:20:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4803s) 要怎麼做，才能讓我們在快速前進的同時，仍然在腦中保留足夠的空間？我認為這是一種做法。因為你在這裡做的，不只是思考在程式碼庫中建立大的形狀、大型服務。

[1:20:19](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4819s) 我認為你應該做的是設計這些模組的介面，然後把實作委派出去。換句話說，這些模組可以變成像灰色方塊一樣，你只需要知道它們的形狀，知道它們做什麼、大致如何運作，但你可以把這些模組的實作委派出去。

[1:20:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4838s) 我發現這非常好。我不一定需要審查那個模組裡面的每一行程式碼。我不一定需要知道它在做的每一件事。我只需要知道它在特定條件下會以某種方式運作，並且它會完成它的工作。

[1:20:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4850s) 所以大概就是這樣：我對我的程式碼庫有一個大致的概觀，我理解其中大致的形狀，也理解所有介面做什麼，但我可以把裡面的東西委派出去。

[1:21:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4861s) 我發現這是一種很好的方式，既能保有我對程式碼庫的掌握感，又能保住我的理智。懂了嗎？

[1:21:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4872s) 那麼你可能會問，我要如何把一個看起來像這樣的程式碼庫，變成一個看起來像那樣的程式碼庫？我要怎麼讓模組變得更深？

[1:21:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4883s) 嗯，我們有，希望它就在這裡，我很確定它在。我們有一個技能，這個技能叫做「改善程式碼庫架構」（Improve Code Base Architecture）。[笑]

[1:21:33](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4893s) 很直接。呃，我們執行它。這個技能要做的，基本上就是掃描我們的程式碼庫，並尋找這裡可用的東西。

[1:21:43](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4903s) 如果你在做練習，也歡迎自己執行看看，

[1:21:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4906s) 呃，它會探索架構，探索，基本上就是在這個程式碼庫中如何運作，然後它會嘗試找出可以讓模組變得更深的地方。

[1:22:00](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4920s) 相當簡單。它在這裡找到了一個非常酷的東西：我課程影片管理應用程式的一部分，是一個影片編輯器，一個在瀏覽器中建構的影片編輯器，這真的非常硬核。

[1:22:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4933s) 嗯，這相當有工程含量。我想要一種方式，能把整個前端一路包到後端，變成一個大型的單一模組，這樣我就能測試：我在前端按下某個東西，它是否一路傳到後端。

[1:22:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4947s) 所以我找到了一種方法，基本上是透過這兩種型別之間的一種可辨識聯合（discriminated union）……我、我能夠使用這個技能，建立一個龐大的模組，它從外部進行測試，或者說可以從外部測試這套影片編輯器基礎設施。

[1:22:45](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4965s) 這表示 AI 可以看到整個流程，能夠對整個流程採取行動，並測試整個流程。老實說，就 AI 實際進行變更的能力而言，這真的是天壤之別。

[1:22:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4977s) 因為如果你不給 AI 好的測試，讓它在影片編輯器上工作會非常痛苦。所以——老實說，我——如果你今天只帶走一件事，那就是試著在你的儲存庫上執行這個技能，看看會發生什麼。

[1:23:10](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4990s) 我們去 Slido 看看。在這個執行的同時，我們來檢查幾個問題。

[1:23:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=4995s) 所以我們看看。有人試過 Claude 的 Auto Mode，也就是啟用 Claude 的 Auto Mode 嗎？嗯，這樣你就能避開許多明顯的權限檢查。我們等一下會談權限檢查。

[1:23:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5004s) 我會保留 markdown 計畫與議題，以供之後參考嗎？

[1:23:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5009s) 好，這是個很好的問題。所以假設你有一個很棒的構想，你把它變成一份 PRD，

[1:23:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5020s) 舉、舉手——然後你實作了那份 PRD，而那份 PRD 基本上已經完成了。如果你會把這些資訊保留在儲存庫中，請舉手。所以你會把它轉成 markdown 檔案。

[1:23:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5030s) 如果你想保留它，請舉手。

[1:23:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5033s) 好。很好。那如果你不想保留它，想盡快把它丟掉，請舉手。對。我想這是一個，嗯，

[1:24:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5042s) 沒有明確答案的問題。我真正害怕的是，

[1:24:08](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5048s) 對於任何文件決策，假設我們為這個遊戲化系統有一份 PRD，我們把它保留在儲存庫中。我們繼續、繼續、繼續。

[1:24:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5057s) 假設一個月後，我們想對遊戲化系統做一些編輯。我們和 Claude 一起進去，它找到這份舊的 PRD，然後說：「是的，我找到了 PRD 系統的原始文件。」

[1:24:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5068s) 結果發現，實際的程式碼已經和原始的 PRD 差異很大，幾乎認不出來了。事物的名稱變了，檔案結構也變了。

[1:24:36](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5076s) 甚至需求也可能已經改變了。我們實際上可能已經和使用者測試過了。這就是**文件腐化**（doc rot）：某樣東西的文件在你的儲存庫裡慢慢腐爛，並且不良地影響 Claude，或不良地影響 Claude 代理。

[1:24:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5090s) 所以我傾向於不保留它。我傾向於把它丟掉。而對我來說，因為我的設定使用 GitHub issues，我只要把它標記為已關閉。

[1:24:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5099s) 如果它想要的話，它仍然可以抓取它，但它會有一個視覺指示，表示已經完成。所以我傾向於捨棄這些東西。

[1:25:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5107s) 對於 Steve 提到的 beads 框架，有什麼看法？呃，我還沒測試過，但它看起來是另一種管理看板與議題的方式。看起來，嗯，非常好，但我還沒試過。

[1:25:18](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5118s) 嗯——讓我快速檢查一下這裡的設定。

[1:25:26](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5126s) 我們從現場接幾個問題吧。到目前為止我們談過的內容，尤其是最後這一段，有人有任何問題嗎？是的。

[1:25:34](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5134s) 是的。嗯，你關於 markdown 檔案的回答很有趣，就你提到的理由，我們可以說這會造成程式碼腐化。那遷移檔（migration files）呢？

[1:25:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5144s) 在那種情況下，我們之後也可以把它們壓縮（squash）嗎？

[1:25:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5147s) 像資料庫的遷移（migrations）？

[1:25:49](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5149s) 是的。

[1:25:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5151s) 我不知道。我希望這回答了你的問題。我真的很抱歉。不不，我想資料庫遷移是另一回事，因為你有一份確切記錄著什麼改變了的執行紀錄，而且它更具確定性。

[1:26:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5162s) 而且我想……是的，這是個有趣的類比。我不確定。我們等一下再聊。

[1:26:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5169s) 這是說「我不知道」的好方式。是的，是的。

[1:26:12](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5172s) 所以你提到你不審閱 PRD。你提到一旦完成，你就不會審閱 PRD。

[1:26:16](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5176s) 抱歉。呃，我只是在聽這位先生的問題。

[1:26:18](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5178s) 你提到你不會在完成後閱讀 PRD。你有沒有考慮過使用一種像 ChatGPT 那樣的「深度思考」版本，讓它告訴你「看看這份 PRD，告訴我你能不能改進它」？

[1:26:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5189s) 那個——

[1:26:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5189s) 那大概要花一個小時。

[1:26:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5191s) 是的。問題是，嗯，

[1:26:35](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5195s) 我們應不應該在早期的規劃階段，就試著去最佳化計畫？這其實是我看到很多人在做的事情，而且是個很好的，嗯，點子。

[1:26:45](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5205s) 所以當你……嗚嗚嗚嗚嗚。我們回到階段。假設你有這些階段，

[1:26:55](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5215s) 而你，呃，你已經達到了和 LLM 一起把一切都想清楚的地步。你理解了你要去哪裡。你已經建立了這份旅程目的地文件。

[1:27:05](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5225s) 那麼你應該怎麼做？你應該不斷地、不斷地去最佳化那份 PRD，直到它成為你能想像的最完美的 PRD 嗎？我不覺得那有很大的價值，因為我認為旅程其實只是你想去哪裡的一個提示，而你需要投入工作的地方

[1:27:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5243s) 是 QA。而我想你可以無人值守地做那件事，但根據我的經驗，你從中得不到太多收穫。

[1:27:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5251s) 真正重要的，是和 AI 達成對齊，也就是你一開始在 grilling 工作階段中做的事。

[1:27:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5260s) 再一個問題。我還有其他問題嗎？好，你。

[1:27:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5262s) 在你的工作流程中，你要怎麼讓它以你想要的方式寫程式，這樣到了程式碼審查時，至少是熟悉的，會使用你想要它用的函式庫，而且——

[1:27:52](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5272s) 好。嗯，我們之前其實也有人問過這個，就是，呃，你要怎麼在代理身上強制執行你的程式碼規範？你要怎麼讓它以你想要的方式寫程式？

[1:28:02](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5282s) 基本上有兩種做法。嗯，你有……嗡、嗡。來吧。推送（push），

[1:28:11](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5291s) 還有拉取（pull）。我說的推送與拉取是什麼意思？

[1:28:17](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5297s) 嗯，推送就是你把指令推給 LLM。所以你說：好，如果你在 CLAUDE.md 裡放了一句「像海盜一樣說話」，那條指示就會一直被送給代理，對吧？

[1:28:31](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5311s) 所以那其實就是一種推送。你是在把 token 推給它。拉取則是讓代理有機會去拉取更多資訊。而

[1:28:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5322s) 例如技能就是這樣。技能可以放在儲存庫裡，它有一個小小的描述標頭，上面寫著：「好，代理，你可以在想要的時候拉取這個。」

[1:28:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5333s) 我目前對程式碼審查與程式碼規範的想法大致是這樣的。當你有一個實作者……

[1:29:03](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5343s) 怎麼了？好了。實作者。我等一下會把它弄得沒那麼紅。

[1:29:09](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5349s) 嗯，那麼你會希望程式碼規範可以透過拉取取得。如果它有問題，你會希望它能回答。但如果你之後還有一個自動化的審查者，那你就會希望它推送。

[1:29:24](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5364s) 你會想把那些資訊推送給審查者。你會說：「這些是我們的程式碼規範。嗯，確保這段程式碼遵循它們。」所以如果你有技能，例如，那你就會希望把那些東西推送給審查者，讓審查者同時擁有已寫好的程式碼與可供比對的程式碼規範。

[1:29:42](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5382s) 希望這回答了你的問題。其實我也可以向你們展示這件事的自動化版本。嗯，就趁我還記得的時候，我們現在就做吧。

[1:29:50](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5390s) 我最近，嗯，花了大約一週左右的時間，建構了一個叫 Sandcastle 的東西。Sandcastle 是——我對市面上用來無人值守地執行代理的選項不太滿意。

[1:30:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5407s) 它做的事情，基本上是一個 TypeScript 函式庫，用來執行這些迴圈。所以你有一個 run 函式，它會建立一個 worktree，在 Docker 容器中為它建立沙箱，然後允許你在裡面執行一個提示。

[1:30:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5423s) 在那個 worktree 裡，它就只是一個 Git 分支，你會得到那份程式碼，之後你可以把它合併回去。

[1:30:29](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5429s) 如果我打開，嗯，有一些非常、非常好的方式可以檢視這個，它基本上讓你能執行這類自動化迴圈，並且能非常簡單地跨多個不同的代理進行平行化。

[1:30:45](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5445s) 所以我會進入我的 Sandcastle 檔案，進入這裡的 main.ts，我們來逐步看一下。

[1:30:51](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5451s) 所以這大概就是……我之前有給你們看過 Ralph 迴圈的某個版本。這就是我們把它從循序轉為平行的地方。

[1:31:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5461s) 首先，我們這裡有一個規劃者（planner），它接受一個規劃提示，會查看待辦清單，並挑選出一定數量的議題來平行處理。

[1:31:13](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5473s) 還記得我給你們看的那塊有所有阻擋關係的看板嗎？它會算出所有的階段。所以這個會說：好，嗯，你可以忽略這裡所有藍色的程式碼。

[1:31:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5483s) 基本上它就只是一組議題，GitHub issues，帶有一個標題，以及一個供你工作的分支。然後對於每一個議題，我們建立一個沙箱，

[1:31:38](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5498s) 接著我們在那個沙箱中執行一個實作者，傳入議題編號、議題標題與分支。這就像我們剛才執行的那個迴圈。

[1:31:46](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5506s) 然後，如果它建立了一些 commit，我們就審查那些 commit。這基本上就是迴圈。

[1:31:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5513s) 我們拿那些 commit 怎麼辦？我們把它們傳給一個合併代理（merger agent），

[1:32:01](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5521s) 它接收一個合併提示，接收所建立的分支，也接收議題，然後把它們合併進來。如果合併時出現任何問題，例如型別與測試之類的，它會把這些問題解決掉。

[1:32:11](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5531s) 這已經是我處理大多數專案相當長一段時間的流程了。它運作得非常、非常好。嗯，如果你想進一步了解，我建議你去看看 Sandcastle。

[1:32:23](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5543s) 至於要正確回答你的問題，就是在審查者那一端，

[1:32:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5547s) 嗯，我會推送程式碼規範。在實作者那一端，我會允許它拉取。事實上，我實作時用的是 Sonnet，審查時用的是 Opus，因為我認為審查需要……

[1:32:40](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5560s) 我需要，我需要那種聰明的能力。任何其他問題——事實上，在我們回答更多問題之前，讓我，呃，回到這裡。好，我們現在在哪裡？好。

[1:32:53](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5573s) 我們在這場演講裡到處縮放，因為我得同時執行一些事情，所以讓我們回到 improve code base architecture。它終於執行完畢，並找出了一堆架構改善的候選項目。

[1:33:06](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5586s) 所以它得到了一組基本上彼此相關、或許可以作為一個單元來測試的模組群集。第一個是 quiz scoring service（測驗計分服務）。

[1:33:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5595s) 還有一些重新排序邏輯的抽取。它也提出了這些東西為何耦合的理由，並且有一個相依性分類。例如，在 SQLite 中以記憶體內測試資料庫進行本機、可替換的（local substitutable）測試。

[1:33:28](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5608s) quiz scoring service 目前有零個測試。這是最大的缺口。所以這就是我們回來時，改善程式碼庫架構的結果。

[1:33:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5617s) 好。我們大概還剩十七分鐘。我不知道你們怎麼樣，但我已經累壞了。

[1:33:47](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5627s) 嗯，我想……讓我為你們做個總結，因為我想我們差不多快到體力的極限了。如果你想來問我問題，我會整段時間都在。

[1:33:59](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5639s) 嗯，我可能還會再檢查一次 Slido，但我們先來總結一下我們目前到了哪裡。

[1:34:04](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5644s) 所以這基本上就是流程：在整個過程中，我們始終把程式碼庫的形狀放在心上。這不是一個規格轉程式碼的編譯器。這也不是一個只是在大量吐出程式碼的 AI。

[1:34:21](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5661s) 我們非常有意識地決定我們想要的模組與程式碼庫形狀。我們透過 grilling 工作階段、透過真正把我們的構想敲定，來確保我們盡可能地達成對齊。

[1:34:32](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5672s) 我們並不過度投入 PRD。我們不會嘗試讀完它的每一部分。我們甚至不會想太多。我們只是把它轉換成一組可平行化的議題，讓代理能平行處理。

[1:34:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5684s) 我們實作它，然後我們對它進行非常徹底的 QA 與程式碼審查，然後不斷回到那個實作。有一件事我沒有真正提到，就是在 QA 階段，QA 的目的，是為那塊看板建立更多議題。

[1:34:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5697s) 所以即使它還在實作的同時，你也可以在做 QA，並回頭加入更多議題，而看板基本上讓你可以無限地加入阻擋性議題。

[1:35:07](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5707s) 然後，一旦全部完成，一旦你得到你滿意的程式碼，一旦你得到你滿意的工作成果，你就可以把它分享給你的團隊，然後取得完整的審查。

[1:35:15](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5715s) 所以這大致上，一旦你到了這裡，就是一位開發者，或許是幾位開發者，在管理這一切，然後由你來決定如何把它合併回去。

[1:35:27](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5727s) 當然，這一切都可以由你自己客製化。這只是我發現有效的做法。我並不是想向你推銷某種方法。

[1:35:37](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5737s) 我建議，如果你今天只帶走一件事，那就是你應該回家，去 Amazon 買一大堆那些老書，因為，我的意思是，我讀那些書的時候覺得它們非常有啟發性。

[1:35:48](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5748s) 嗯，你知道，AI 出現之前的寫作本來就很好讀。而且

[1:35:56](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5756s) 我在每一頁上都發現有一些有用、有趣的東西值得閱讀。所以非常感謝你們。感謝你們忍受這股熱氣。

[1:36:04](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=5764s) 嗯，希望你們的體溫很快就會恢復正常。呃，非常感謝。
