# 「軟體基礎比以往更重要」— Matt Pocock

Matt Pocock

AI Engineer Europe 2026

[演講頁面](https://ai.engineer/talks/v4F1gFy-hqg-software-fundamentals-for-ai-coding) · [影片](https://www.youtube.com/watch?v=v4F1gFy-hqg)

## 為何在 AI 程式設計時代，軟體基礎更加重要

Matt Pocock 主張，AI 輔助開發仰賴共享的設計概念、精確的領域語言、快速的回饋迴路、可測試的架構，以及人類對系統設計的持續所有權。

![「軟體基礎比以往更重要」— Matt Pocock 於第 36 秒的演講畫面](https://ai.engineer/api/talk-essay-media/2bfa9e9106c7a5bdd6646f4aa464ba354e3c67c6793c9f6202caebc25fa2e3bb)

為何在 AI 程式設計時代，軟體基礎更加重要

### 生成的程式碼不等同於可維護的系統

[0:19](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=19s)

「**specs-to-code**」（規格轉程式碼）方法宣稱，開發者可以描述一個應用程式、生成其實作，並透過修改規格而非檢視程式碼來解決後續問題。Matt Pocock 發現，反覆生成的結果，實作會愈來愈差。他反對的不是在開發中使用 AI，而是把底層程式碼庫當作可以安全自我管理的東西。 [0:19](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=19s) [1:27](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=87s)

參考 John Ousterhout 的《A Philosophy of Software Design》與《The Pragmatic Programmer》，Pocock 以**複雜度**與**軟體熵**來描述這個問題。糟糕的程式碼庫難以理解或修改，而且修改時容易引入錯誤；好的程式碼庫則能持續適應變化。當每次變更都未考慮整體系統時，即使個別需求看似已完成，設計仍會逐步退化。 [2:31](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=151s) [3:35](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=215s)

在 AI 時代，這種退化特別昂貴，因為既有程式碼庫的品質，決定了 AI 能有效貢獻多少。Pocock 的核心論點是：快速產出程式碼並不代表程式碼就變便宜了；難以修改的軟體，會讓團隊無法享受 AI 輔助開發的好處。實務上的意涵是：當實作愈來愈容易生成，**軟體基礎**就變得愈有價值。 [3:35](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=215s)

![「軟體基礎比以往更重要」— Matt Pocock 於第 187 秒的演講畫面](https://ai.engineer/api/talk-essay-media/564224775dca3d389d1597bf95c7cfeb029026cc8d90cf51bb35c438e0f2c2de)

生成的程式碼不等於可維護的系統

- 若無人檢視實作，反覆的規格轉程式碼生成會逐步劣化程式碼庫。
- 複雜度使軟體難以理解或修改，且修改時容易引入錯誤。
- 當個別變更忽略整體系統的設計時，軟體熵便會持續累積。
- 可維護的程式碼庫能幫助 AI 有效貢獻，使軟體基礎更加珍貴。

### 在承諾計畫之前，先建立共享的設計概念

[4:41](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=281s)

當 AI 系統做出的東西與使用者的意圖不同時，Pocock 將這種失敗解讀為熟悉的**需求蒐集**問題。開發者與模型尚未對預期結果取得相同的理解。他借用 Frederick P. Brooks《The Design of Design》的觀點，將**設計概念**描述為協作者之間不斷演變、無形的共識，而不是寫一次就能視為完成的文件。 [4:41](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=281s)

他提出的解法是一項名為 **Grill Me** 的技能，讓 AI 反覆就計畫對開發者進行訪談、探索設計的各個分支，並釐清決策之間的相依關係。Pocock 表示，這個過程可能涉及數十個問題，有時多達 100 個。接著，這段討論可以整理成產品需求文件；若是較小的變更，則可直接轉為交由 agent 實作的 issue。 [5:44](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=344s) [6:49](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=409s)

Pocock 將這種做法與 Claude Code 預設的計畫模式相比，他個人認為該模式太急於產出規劃產物並開始實作。他的重點並非計畫或需求文件不必要；而是當人與 AI 已對工作目標形成共識後，一份可長期保存的計畫才會真正有用。 [5:44](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=344s) [6:49](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=409s)

![「軟體基礎比以往更重要」— Matt Pocock 於第 355 秒的演講畫面](https://ai.engineer/api/talk-essay-media/34b06ce5b8f1c854124b72e8f6736b30fdc9a90b677e27c660828c6b95a58818)

在承諾計畫之前，先建立共享的設計概念

- AI 出現非預期的實作，往往顯示需求蒐集失敗，以及共享設計概念並不完整。
- Grill Me 會促使 AI 訪談開發者、探索設計分支，並釐清彼此相依的決策。
- 將形成的共識轉為產品需求文件，或直接轉為實作 issue。
- 在投入規劃產物與實作之前，先建立共享的設計概念。

實作前先建立共識
反覆提問，在對話變成可執行的產出之前，先解決設計決策。
- 訪談 — 針對計畫的每個面向提問。
- 釐清決策 — 探索設計分支與相依關係。
- 共識 — 就預期的設計概念達成一致。
- PRD 或 issue — 將討論轉為可執行的需求。
- Agent 實作 — 由 agent 接手處理產出的 issue。
- 訪談 → 釐清決策（探索）
- 釐清決策 → 共識（達成一致）
- 共識 → PRD 或 issue（產出）
- PRD 或 issue → Agent 實作（指派 issue）

### 讓模型使用與程式碼庫相同的語言

[6:49](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=409s)

AI 回應過於冗長或與需求不一致，可能反映的是**語言落差**，而不只是風格問題。Pocock 將此情況比喻為開發者與領域專家共事：若雙方使用不同術語，開發者可能會把需求翻譯成連雙方都無法完全理解的程式碼。因此他轉向**領域驅動設計**（**DDD**）及其**通用語言**（**ubiquitous language**）概念，讓對話、程式碼與領域概念彼此對齊。 [6:49](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=409s) [7:55](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=475s)

Pocock 的通用語言技能會掃描程式碼庫中的術語，並產出一份 Markdown 文件，內含共享詞彙表格。開發者與 AI 都能在規劃與實作期間查閱這份詞彙。他從閱讀模型的思考紀錄中觀察到，共享術語能改善規劃、讓模型的推理較不冗長，並使實作更貼近預期設計；他也提到，自己仍在探索 DDD，並不認為自己已經完全掌握這個主題。 [7:55](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=475s) [8:57](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=537s)

![「軟體基礎比以往更重要」— Matt Pocock 於第 501 秒的演講畫面](https://ai.engineer/api/talk-essay-media/b7baa14dd1c554e0555b13c588e9490d658bc2be50c858cf8d29ba4b44d36c9b)

讓模型使用與程式碼庫相同的語言

- 冗長或不一致的 AI 溝通，可能顯示開發者與模型缺乏共享術語。
- 領域驅動設計以通用語言來對齊程式碼、開發者對話與領域概念。
- 通用語言技能會掃描程式碼庫，並將其術語整理為共享的 Markdown 表格。
- 共享術語能改善規劃、減少模型冗長的推理，並使實作與預期設計一致。

### 讓回饋更頻繁，再設計真正可測試的程式碼

[8:57](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=537s)

即使 AI 理解了預期功能，實作仍可能失敗。Pocock 建議採用包含靜態型別、前端開發的瀏覽器存取，以及自動化測試的**回饋迴路**。他擔心的是，AI 系統常在確認結果是否通過型別檢查、測試，或在瀏覽器中行為正確之前，就產生大量程式碼。在這種情況下，實作速度會超過可用回饋能可靠引導的速度。 [8:57](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=537s) [10:04](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=604s)

他所建議的紀律是**測試驅動開發**（**TDD**）：先寫測試、讓測試通過，然後在考量設計的前提下進行重構。這個順序能讓模型以較小的步伐前進，但 Pocock 強調，測試依然困難，因為測試單元的大小、模擬（mock）方式，以及要驗證哪些行為，這些決策彼此環環相扣。範圍過大的測試可能不穩定，而範圍較小的測試又會帶來自身的相依與模擬決策。 [10:04](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=604s) [11:08](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=668s)

這些回饋迴路的效果取決於其底層架構。Pocock 認為，**深層模組**能在簡單的介面背後提供大量功能；而**淺層模組**則透過較複雜或零散的邊界，只提供相對有限的功能。充滿小型、彼此相連模組的程式碼庫，可能讓 AI 系統難以探索與理解；清楚且較深的邊界，則能讓人更容易找到相關行為，並透過穩定的介面進行測試。 [12:09](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=729s) [13:05](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=785s) [14:14](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=854s)

![「軟體基礎比以往更重要」— Matt Pocock 於第 770 秒的演講畫面](https://ai.engineer/api/talk-essay-media/e6525cdcfe8c75eee7d2dddb0cef9b22ae75afd4f706114e951c24f1618c7c19)

讓回饋更頻繁，再設計真正可測試的程式碼

- 運用靜態型別、瀏覽器存取與自動化測試，為 AI 的實作提供頻繁的回饋。
- TDD 讓實作以小步前進：先寫測試、使其通過，再重構設計。
- 測試範圍、被模擬的相依項目與要驗證的行為應一併考量，因為這些決策彼此相關。
- 深層模組將大量功能隱藏在簡單的介面之後，使行為更容易定位與測試。

小步前進的測試驅動開發
在重構改善周邊設計之前，先由測試引導實作。
- 撰寫測試 — 先指定下一個要實現的行為。
- 使測試通過 — 以小步實作該行為。
- 重構 — 改善程式碼並考量其設計。
- 撰寫測試 → 使測試通過（引導實作）
- 使測試通過 → 重構（先於設計改善）

### 掌握介面、選擇性地委派，並持續投資於設計

[13:05](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=785s)

Pocock 建議透過找出相關的程式碼片段，並將它們收攏到**深層模組**的邊界之後，來改善既有架構。改良後的模組可透過介面進行測試，形成支持 TDD 而非與之對抗的架構。他也劃分了責任：人應對介面設計保有實質的掌控權，而 AI 則可在這些邊界之內承擔更多實作工作。 [13:05](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=785s) [14:14](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=854s)

這種安排也能應對 AI 輔助快速交付可能伴隨的認知疲勞。Pocock 描述的做法是將部分深層模組視為**灰盒**：理解其用途、設計並驗證外部介面，且不必逐一檢視每個實作細節。但這種委派有其限度。他明確警告，較關鍵的領域（例如金融功能），可能比其他較不關鍵的應用模組需要更多關注。 [15:17](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=917s)

這套策略只有在開發者對系統保有準確的心智地圖時才有效。Pocock 主張，模組與介面應成為團隊通用語言的一部分，並明確出現在產品需求文件中，包括說明這些邊界將如何變動。他引用 Kent Beck 的觀點，提出持續投資於系統設計，是對忽略架構的規格轉程式碼流程的必要制衡：AI 可以擔任能幹的戰術型程式設計師，但人必須保有對系統的**策略性所有權**。 [16:27](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=987s) [17:35](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1055s)

![「軟體基礎比以往更重要」— Matt Pocock 於第 815 秒的演講畫面](https://ai.engineer/api/talk-essay-media/6003b8f8b1617923549357654f40919c5b5ff2997aa624dd3c8d60a20a34d631)

掌握介面、選擇性地委派，並持續投資於設計

- 將相關程式碼歸併為深層模組，並透過簡單的外部介面驗證其行為。
- 由人負責介面設計，同時選擇性地將內部實作委派給 AI。
- 將較不關鍵的模組視為灰盒，但對金融等敏感功能應更仔細審查。
- 在維持系統設計策略性所有權的同時，將模組邊界與介面變更納入共享術語與 PRD。

## 重點摘要

- 快速生成程式碼並不會消除**複雜度**的成本：若反覆修改軟體卻不維護其整體設計，會讓人與 AI 都更難修改程式碼庫。 [1:27](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=87s) [2:31](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=151s) [3:35](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=215s)
- 在把討論轉為需求文件、實作計畫或可供 agent 處理的 issue 之前，先透過持續追問建立共享的**設計概念**。 [4:41](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=281s) [5:44](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=344s) [6:49](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=409s)
- 使用有文件記載的**通用語言**，讓開發者、AI 系統與程式碼庫在規劃與實作期間一致地指稱領域概念。 [7:55](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=475s) [8:57](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=537s)
- 結合靜態型別、適當的瀏覽器存取、自動化測試與 **TDD**，讓模型以小幅度的方式獲得回饋，而非只在事後驗證龐大的實作。 [10:04](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=604s) [11:08](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=668s)
- 優先採用具備簡單、可測試介面的**深層模組**；選擇性地委派實作，同時對關鍵功能保持更密切的監督。 [12:09](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=729s) [13:05](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=785s) [14:14](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=854s) [15:17](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=917s)
- 將模組、介面與架構變更明確納入日常規劃與系統設計的追蹤，以維持人對系統的**策略性所有權**。 [16:27](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=987s) [17:35](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1055s)

## 投影片

### AI Engineer Europe

開場卡片顯示 AI Engineer Europe 標誌。

[0:00](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=0s) 
![白色字樣在黑底上的 AI Engineer Europe 標誌。](https://assets.ai.engineer/sites/aiecode2025/sha256/8ff101b24c02f7e85087bb029657bc6eb7970e19474b26755f1442a0c085f7c6.webp)

AI Engineer
EUROPE

### 主要贊助商

Google DeepMind 為主要贊助商。

[0:05](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=5s) 
![主要贊助商 Google DeepMind。](https://assets.ai.engineer/sites/aiecode2025/sha256/64dbbd38edf0b5a4413ca31c774c8fb0166787f0a3874001d145da8aa6240660.webp)

### 白金贊助商

[0:10](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=10s) 
![白金贊助商 Braintrust、WorkOS 與 OpenAI。](https://assets.ai.engineer/sites/aiecode2025/sha256/26485f11edab7fc7d855d387ac10786e076ee06388b604934661e0dbfed3b9db.webp)

### 我該如何修正編譯器？

Pocock 提出的問題是：如何阻止 LLM 產出更糟的程式碼；接著他轉向軟體設計原則，說明好的程式碼庫應該是什麼樣子。

[2:26](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=146s) 
![投影片中的提問「我該如何修正編譯器？」與講者並列。](https://assets.ai.engineer/sites/aiecode2025/sha256/19a4ebd7bc2820580f39d005cefd914a8f56eaa310047635d7aa4dc48bc0339a.webp)

### 失敗模式 #1

Pocock 將你腦中的想法與 AI 所建構的成果之間的落差，視為一個溝通問題：對話同時也是 AI 蒐集需求的方式。

[4:22](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=262s) 
![投影片文字為「失敗模式 #1：AI 沒有做出我想要的東西。」](https://assets.ai.engineer/sites/aiecode2025/sha256/ecadb44f598d2077ab4494949b5847fc261d96880b4ad30d718b9e0c11790823.webp)

### 沒有人確切知道自己要什麼

Pocock 將提示詞（prompting）視為需求蒐集：AI 必須在溝通障礙之間，搞清楚使用者真正需要什麼。

[4:52](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=292s) 
![投影片文字為「沒有人確切知道自己要什麼」，出處為 David Thomas 與 Andrew Hunt。](https://assets.ai.engineer/sites/aiecode2025/sha256/090c72c0e8059155574b2c0cfd761115f27784d37ed34656bf01441c51306f02.webp)

### 通用語言

Pocock 的技能會掃描程式碼庫，並將術語表格寫入 Markdown 檔案。他在與 AI 規劃時一直開著這份檔案，並表示它有助於讓實作與計畫保持一致。

[9:18](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=558s) 
![投影片顯示 UBIQUITOUS_LANGUAGE.md。](https://assets.ai.engineer/sites/aiecode2025/sha256/e3e66a79f474cb70099d0280ca082fdc6a679207c56279374d67719f0db28d13.webp)

### 與 AI 建立共享語言

Pocock 表示，共享語言能改善規劃、讓 AI 的思考較不冗長，並有助於讓實作與計畫保持一致。

[9:40](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=580s) 
![技巧 2：與 AI 建立共享語言。](https://assets.ai.engineer/sites/aiecode2025/sha256/aaef0de9e879d58e40da20640600e19fcc87e08c8e1f916ab7defc12665a7cdc.webp)

### 程式碼無法運作

Pocock 提出第三種失敗模式：AI 做出了預期的東西，但它無法運作。他建議使用回饋迴路，協助發現問題。

[9:52](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=592s) 
![失敗模式 3：程式碼無法運作。](https://assets.ai.engineer/sites/aiecode2025/sha256/c456f55cb4582abd23a612ed29afdbf1f9a02f9b00536706fdddc2c24600ca37.webp)

### 回饋迴路

Pocock 建議使用靜態型別、瀏覽器存取與自動化測試，來捕捉 AI 生成的錯誤程式碼。他警告，LLM 常在檢查回饋之前寫得太多，因此應以小步驟進行測試。

[10:02](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=602s) 
![回饋迴路：靜態型別、瀏覽器存取與自動化測試。](https://assets.ai.engineer/sites/aiecode2025/sha256/e54a99657487f80592a9eef696146d1f9ecbae9307e0e93b983ef4eec64958c7.webp)

### 深化模組

Pocock 的 /improve-codebase-architecture 技能會尋找相關程式碼，並將其包裝成具有簡單、可測試介面的深層模組。

[14:28](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=868s) 
![技巧 4：使用 /improve-codebase-architecture 深化模組。](https://assets.ai.engineer/sites/aiecode2025/sha256/b6b630bac3bde66d8315d4a3def50657df6d73708d0f2934bec6b27b8ea5e4c6.webp)

### 失敗模式 #6：我的腦袋快炸了

交付更多程式碼的速度，可能會超過開發者跟上的能力。Pocock 建議將較不關鍵的深層模組視為灰盒，聚焦於其用途與可測試的介面。

[15:02](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=902s) 
![投影片標題為「失敗模式 #6：我的腦袋快炸了」。](https://assets.ai.engineer/sites/aiecode2025/sha256/9f2a77746d54d19c9a3de11c6034b90cb081375cad83d7265eb9ffab4011318d.webp)

## 完整逐字稿

[0:00](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=0s) 大家好。

[0:15](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=15s) 目前會議進行得順利嗎？對。你們目前會議進行得順利嗎？對。[歡呼] 很好，太棒了。

[0:22](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=22s) 我有個訊息要跟大家分享，希望能安慰那些認為自己的技能在這個新時代已經毫無價值的人。我相信，軟體基礎現在比以往任何時候都更重要。

[0:39](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=39s) 我是一名講師，最近在教一門名為《Claude Code for Real Engineers》的課程。名字有點挑釁。在設計這門課程的過程中，我必須擬定一套關於 AI 程式設計的課綱，這有點像惡夢，因為一切都變化得非常快，對吧？

[1:00](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=60s) AI 是全新的典範。我們當然需要丟掉所有舊規則，才能引入新東西。

[1:08](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=68s) 圍繞這點出現了一股潮流，就是 specs-to-code（規格轉程式碼）運動。它主張：你可以撰寫一份描述應用程式應如何運作的規格，然後用 AI 把它轉成程式碼。

[1:23](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=83s) 如果應用程式有問題，你就回頭改規格。你其實不太需要看程式碼。你只要改規格、重新執行編譯器，最後就會得到更多程式碼。

[1:34](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=94s) 聽過這種做法的人請舉手。

[1:37](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=97s) 試過的人請把手保持舉著。好，我也試過。你們可以放下手了。我注意到的是，我會執行它，並努力不去看程式碼，

[1:48](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=108s) 但我還是會看程式碼。我發現，我一開始先拿到程式碼，接著執行它，結果得到更糟的程式碼；我再做一次，又得到更糟的；再來一次，又再更糟。

[1:58](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=118s) 我不斷執行編譯器，不斷執行，最後得到的只是一堆垃圾。[嗤之以鼻]

[2:03](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=123s) 如果你也遇過這種情況，請舉手。是的。我不認為這行得通。認為我們可以忽略程式碼、讓它自己管理自己，這根本就是換了個名字的 vibe coding。

[2:16](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=136s) 但當時我並不相信。我心想：「好，我該怎麼修正編譯器？怎樣才能讓它不要每次都產出糟糕、甚至更糟的程式碼？」

[2:25](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=145s) 於是我想：「我需要用英文向 LLM 解釋好的程式碼庫長什麼樣子。」讓我翻出一本我最愛的舊書之一，John Ousterhout 的《A Philosophy of Software Design》。

[2:37](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=157s) 去 Amazon 把它買來。書中對糟糕的程式碼有定義，他稱之為「複雜的程式碼」。複雜度就是任何與軟體系統結構有關、使系統難以理解與修改的東西，對吧？

[2:53](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=173s) 所以，糟糕的程式碼庫就是難以修改的程式碼庫。如果你無法在不引發錯誤的情況下修改程式碼庫，那它就是糟糕的程式碼庫。

[3:01](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=181s) 好的程式碼庫則容易修改。所以我想：「哇，這個很好。我們再看另一本，《The Pragmatic Programmer》。」一樣去 Amazon 買來。

[3:10](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=190s) 這本書有一整章談「軟體熵」，正是我當時看到的現象。熵的概念是事物會傾向走向災難，彼此漂離、崩塌，而大多數軟體系統也正是這樣運作：每次你修改程式碼庫時，如果

[3:28](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=208s) 你只考慮那次變更，而沒有考慮整個系統的設計，你的程式碼庫就會愈來愈糟，糟到底，這正是我所看到的。

[3:37](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=217s) 在「規格轉程式碼」的思路裡，那種一直重新執行編譯器的做法，產出的程式碼只會愈來愈糟。而推動「規格轉程式碼」運動的，還有一個理念，就是「程式碼很便宜」。

[3:50](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=230s) 聽過「程式碼很便宜」這句話的人請舉手。對。

[3:55](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=235s) 嗯，我不認為這是對的。我認為程式碼並不便宜。事實上，糟糕的程式碼從來沒有像現在這麼昂貴，因為如果你的程式碼庫難以修改，你就無法充分享受 AI 能帶來的好處，而在良好的程式碼庫中，AI 其實表現得非常好。

[4:15](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=255s) 這意味著好的程式碼庫比以往更重要，也意味著軟體基礎比以往更重要。這就是本次演講的論點。

[4:22](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=262s) 那我們就進入實用的部分吧。我要談談你可能已經遇過、或尚未遇過的不同失敗模式，並說明如何藉由回頭研讀老書、參考良好的軟體實踐來避開它們。

[4:34](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=274s) 好嗎？所以第一種是「AI 沒有做我想要的事」。你知道的，我、我以為我腦中有個好主意，結果 AI 做了完全不同的事，或是做了一些、呃，像是規格之類的東西，我……

[4:47](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=287s) 就是做出了我不想要的東西。如果你碰過這種失敗模式，請舉手。

[4:51](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=291s) 好。嗯，《The Pragmatic Programmer》裡就說，沒有人確切知道自己要什麼。你和 AI 之間存在溝通障礙，對吧？

[5:04](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=304s) 所以當你與 AI 對話時，那就有點像 AI 在進行需求蒐集。它基本上是在從你身上摸索出它需要做什麼。

[5:12](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=312s) 我還發現另一本書，Frederick P. Brooks 的《The Design of Design》，書中提到「設計概念」這個想法。當多個人一起設計某樣東西時，你們之間會漂浮著一種想法，一種關於你們正在打造之物的虛無縹緲的構想，而你所打造的那個東西

[5:32](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=332s) 或是它的構想，就叫做設計概念。它不是一項資產，不是能寫進 markdown 檔案的東西。它是你正在打造之物那種看不見的理論。

[5:44](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=344s) 所以我想：「好，這就是問題所在。我和 AI 沒有共享的設計概念。」於是我設計了一項技能。這項技能非常非常簡單。

[5:53](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=353s) 它叫做 Grill Me，內容像這樣：「針對這份計畫的每個面向，持續不斷地訪問我，直到我們達成共識。沿著設計樹的每條分支走下去，這也是 Frederick P. Brooks 提出的另一個概念，

[6:06](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=366s) 一次解決一項決策之間的相依關係。」這項技能就像，呃，包含它的那個 repo 大概有一萬三千顆星星之類的。它真的爆紅了，瘋狂地火紅起來。

[6:17](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=377s) 大家都很喜歡這東西。這幾行字的意思是，AI 會問你大約四十個、六十個問題。我曾經讓它問別人一百個問題，才肯相信大家已經達成共識。

[6:29](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=389s) 這也意味著，它會把 AI 變成一種對手，不斷拋出想法給你，試圖達成共識。而這表示你所產生的這段對話，可以拿來整理成產品需求文件之類的東西。

[6:45](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=405s) 或者如果是小型變更，你可以直接，呃，把它轉成 issue。

[6:52](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=412s) 接著你的 AFK agent 就會接手處理。別跟我吵，但我個人認為這比我所使用的工具 Claude Code 的預設計畫模式還要好。

[7:04](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=424s) 計畫模式極度急於建立一項產出。它真的很想直接建立一份計畫並開始工作。而我認為，先達成共享的設計概念會好得多。

[7:18](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=438s) 這就是第一個技巧。接下來，第二種失敗模式是 AI 話太多了。這就像你和 AI 幾乎是在各說各話。如果你曾經遇過這種失敗模式，請舉手。

[7:32](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=452s) 是的。就像 AI 在說話，用太多字詞去溝通它正在做什麼。你們沒有在使用相同的語言來交談。

[7:42](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=462s) 這對我來說非常、非常熟悉，對吧？如果你做了很長時間的開發者，並曾與領域專家合作，比如說，某個人正在建構一個應用程式，那位領域專家想要你做某個東西，比方說跟微晶片有關。

[7:55](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=475s) 你完全不知道微晶片是什麼。你需要建立某種共享語言，對吧？因為否則他們會使用你聽不懂的術語。你就得把它翻譯成程式碼，而那些程式碼你可能根本看不懂，領域專家當然也看不懂。

[8:07](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=487s) 所以你和領域專家之間就存在這種語言落差。於是我回頭研究領域驅動設計，DDD。這是我仍在邊緣探索的東西，但我讀到關於 DDD 的一切都讓我非常開心。

[8:24](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=504s) 我超喜歡的。DDD 有一個概念叫做通用語言（ubiquitous language）。

[8:30](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=510s) 有了通用語言，開發者之間的對話、程式碼的表達，以及與領域專家的對話，全都源自同一個領域模型。它本質上就是一份 markdown 檔案，列出你和 AI 共同擁有的一組術語，你非常專注於這些術語，確保它們與實際含義一致，

[8:48](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=528s) 並且在程式碼中時時使用它們，無論是在談論程式碼時、與領域專家交談時，還是在我們的情境中，與 AI 交談時。

[8:57](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=537s) 所以我做了一個技能。這個技能就是通用語言技能。基本上它只是掃描你的程式碼庫，尋找術語，然後，呃，建立一份 markdown 檔案。建立那份通用語言 markdown 檔案，裡面有很多 markdown 表格，列出所有術語。

[9:14](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=554s) 然後我把它交給 AI，我也能讀，而且我在與 AI 進行 Grill Me 訪談與規劃時，一直都把它開著。

[9:23](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=563s) 我從閱讀 AI 的思考紀錄中注意到，它不只改善了規劃，還讓 AI 能以較不冗長的方式思考，而且實際上也讓實作更符合你原本規劃的內容。

[9:37](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=577s) 這真的非常強大。我的意思是，它好得不可思議。這就是第二個技巧：與 AI 建立共享語言。那麼，好，我們假設你已經和 AI 達成一致。

[9:49](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=589s) 你知道自己應該要建構什麼。AI 也建構了正確的東西，但它不能運作。如果你遇過這種情況，請舉手。

[9:57](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=597s) 對。就是不能運作。嗯，我們有一個很明顯的方法可以讓它變好，就是使用回饋迴路。我們可以使用，呃，靜態型別，你知道的，如果你不使用 TypeScript，那真是瘋了。

[10:10](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=610s) 呃，如果你在開發前端應用程式，卻沒有讓 LLM 能存取瀏覽器，讓它可以四處查看，那絕對需要這樣做。

[10:19](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=619s) 你顯然也需要自動化測試。而我注意到的一件事是，即使有這些回饋迴路，LLM 也用得不太好。它不太能像資深開發者那樣，充分善用它的回饋迴路。

[10:36](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=636s) 所以它會……它往往一次做太多事。它會產出大量程式碼，然後才想：「喔，我大概應該先做型別檢查」，或者「我應該，呃，你知道的，也許檢查一下那部分的測試，或做點類似的事。」

[10:50](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=650s) 這點在《The Pragmatic Programmer》中被描述為「超出你的車燈照射範圍」，也就是基本上開得太快，因為回饋的速率就是你的速度上限。回饋的速率就是你的速度上限，這意味著你應該邊寫邊測試，採取小而謹慎的步伐。

[11:08](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=668s) 而 AI 預設在這方面真的不太擅長。所以第三個技巧是 TDD。你應該使用測試驅動開發，因為 TDD 會強迫 LLM 真正採取小步前進。

[11:23](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=683s) 你先建立一個測試，讓那個測試通過，然後重構程式碼，讓它更好看，並考量設計。

[11:32](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=692s) 問題在於，測試真的很困難。測試一直都很困難。而之所以如此，原因是

[11:41](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=701s) 撰寫測試時，你需要做出大量不同的決策。你需要弄清楚你想測試多大的單元。

[11:50](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=710s) 你需要弄清楚要模擬（mock）什麼。你需要弄清楚你究竟想測試哪些行為。而且所有這些決策彼此相依。

[11:57](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=717s) 所以，如果你測試的是一個非常大的單元，比如整個龐大的應用程式，那它可能會相當不穩定。你可能不會想測試那麼多行為。你知道的，如果你只測試這個單元，就需要模擬那個單元。

[12:09](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=729s) 你知道，這一切都是環環相扣的。而我多年來一直在思考這件事，在我整個開發生涯中都是如此。

[12:15](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=735s) 而我們注意到，好的程式碼庫就是容易測試的程式碼庫，對吧？所以，我們又回到了程式碼很重要這個概念，也就是你的程式碼庫愈好，你的回饋迴路就愈好，因為你能夠，呃，

[12:31](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=751s) 給 LLM 更好的回饋，它就會產出更好的程式碼。

[12:35](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=755s) 所以我在想，什麼樣的程式碼庫才是好的、可測試的程式碼庫？我們再次回到 John Ousterhout。他談到在你的程式碼庫中要有深層模組。

[12:46](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=766s) 不是淺層模組，不是那種有很多、呃，暴露出大量函式的眾多模組。它們應該是相對少量、龐大的深層模組，並具有簡單的介面。我們快速比較一下。

[12:59](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=779s) 深層模組：大量功能隱藏在簡單的介面之後，隱藏了複雜度。如果你願意，可以查看深層模組的內部，但你不需要。你只要使用介面就好。

[13:09](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=789s) 淺層模組：功能不多，介面卻複雜。而我會等你們拍完照片。

[13:18](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=798s) 程式碼庫中的淺層模組大致長這樣，就像有一大堆微小的團塊，AI 必須在其中穿梭、導航，而這實際上對 AI 來說很難探索。

[13:31](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=811s) 因此，你常常會看到這種情況：如果你的程式碼庫像這樣，而 AI 非常擅長建立這種程式碼庫，那麼 AI 就會不理解你的程式碼在做什麼。

[13:41](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=821s) 它會試著探索程式碼，但由於版面配置混亂、充滿淺層模組，它可能無法及時找到正確的模組，或不理解所有相依關係，諸如此類的問題。

[13:51](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=831s) 它就是不理解你的程式碼。那麼，一個充滿深層模組的程式碼庫，又會是什麼樣子？嗯，它長這樣，

[14:00](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=840s) 也就是說，程式碼其實相同，只是被組織在一個個邊界之內，而這些邊界的頂端都有介面。

[14:08](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=848s) 而這些介面，你應該要對它們有很大的掌控力，並把它們設計得很好。否則，AI 可能會把設計搞砸。但實作部分，你可以在某種程度上交給 AI。

[14:21](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=861s) 那麼，要怎樣把看起來像這樣的程式碼庫，變成像那樣的程式碼庫呢？嗯，我有一項為此而設計的技能。就是改善程式碼庫架構。事實證明，這件事相當複雜，但它是一組可以一再重複執行的步驟。

[14:40](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=880s) 你只需要探索程式碼庫，尋找那些有關聯的程式碼，然後把它們全部包進一個深層模組中。

[14:50](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=890s) 這會是一個可測試的程式碼庫，因為圍繞這些程式碼的邊界非常、非常簡單。你在介面上進行測試，透過該介面進行驗證，就沒問題了。

[15:00](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=900s) 所以，這就是一個適合 TDD 的程式碼庫。

[15:04](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=904s) 但第六種失敗模式呢，也就是你的……好吧，假設你的回饋迴路運作正常。假設一切都步入正軌。你能交付的程式碼，比以往任何時候都多，但你的大腦跟不上，

[15:16](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=916s) 對吧？呃，如果你覺得自己在開發生涯中從來沒有像現在這麼累，請舉手。是的，我也是。真的很累人。我認為，這種程式碼庫反而讓你的大腦更吃力，因為你和 AI 都必須把所有資訊都裝在腦中。

[15:34](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=934s) 而這種結構不僅讓你更容易閱讀和理解，還意味著你可以把這些模組，或這些深層模組，當作灰盒來對待。

[15:47](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=947s) 你可以這樣說：「好，我只要設計介面，但我不會太擔心，也不會太仔細審查實作。」對於應用程式中較不關鍵的部分，你當然可以這樣做。

[16:00](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=960s) 但對於，呃，像是金融或其他類似的東西，就不能這樣做。不過，在你應用程式的眾多模組中，只要有可測試的外部邊界，並且你理解其用途、能從外部設計它，你就不需要太在意實作細節。

[16:15](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=975s) 我發現這真的保護了我的大腦，因為我可以直接說：「好，AI，大黑盒子裡面的東西就交給你處理。我只會從外部進行測試並驗證。」

[16:26](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=986s) 這就是第五個技巧：設計介面，委派實作。

[16:32](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=992s) 但這意味著，每當我們在碰程式碼、進行規劃時，都需要思考並意識到我們應用程式中的模組。我們必須非常熟悉這張地圖。

[16:42](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1002s) 它必須成為我們通用語言的一部分。我們也需要把它納入我們的規劃技能中。所以，我寫 PRD 時，在 PRD 裡，我會明確說明模組的變更，以及那些模組內部的介面，還有它們將如何被修改。

[16:55](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1015s) 我時時刻刻都在思考這些。這來自 Kent Beck：每天都要投資系統的設計。而這正是它的核心，對吧？

[17:04](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1024s) 因為在規格轉程式碼中，我們沒有投資系統的設計。我們正在撤資。我們正在捨棄它。而我認為，這一點絕對是關鍵。

[17:16](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1036s) 所以，程式碼並不便宜。這是我希望你們帶走的訊息。程式碼很重要。如果我們把 AI 視為一位很棒的一線程式設計師，一種戰術型程式設計師，一位在前線進行程式碼變更的士官長，你就需要有人在更高層級統籌。

[17:35](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1055s) 你需要有人站在策略層級思考，而那就是你。這需要你具備我們已使用了二十年、甚至更久的軟體基礎技能。

[17:46](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1066s) 現在，如果你對我在這裡提到的任何技能感興趣，它們都在 GitHub repo 中。如果你對我提供的培訓或任何免費內容感興趣，我在 YouTube 上，也在 Twitter 上，但我也在 aihero.dev，那裡有我的電子報，你可以去看看。

[18:01](https://www.youtube.com/watch?v=v4F1gFy-hqg&t=1081s) 非常感謝大家。我希望這能讓你們對這個新的 AI 時代更有信心，你們真的能產生良好的影響。謝謝。
