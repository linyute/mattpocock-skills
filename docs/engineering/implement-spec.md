## 功能說明

`implement-spec` 接收一份[規格（spec）](https://www.aihero.dev/ai-coding-dictionary/spec)及其[票券（tickets）](https://www.aihero.dev/ai-coding-dictionary/ticket)，並在一次執行中將整件事落地。統籌的[代理（agent）](https://www.aihero.dev/ai-coding-dictionary/agent)會把每張票券交給在各自 git worktree 中工作的實作者[子代理（subagent）](https://www.aihero.dev/ai-coding-dictionary/subagent)，將每條完成的分支合併到單一**整合分支**，對結果執行 [code-review](https://aihero.dev/skills-code-review)，並解決這些票券。

它把票券當作**任務圖（task graph）** 而非清單來讀取。阻擋關係決定什麼可以開始，因此在任何時刻都有一個**前沿（frontier）**，由所有阻擋者皆已落地的票券組成，而前沿上的每張票券會同時執行。這就是它與逐一處理票券的差別。節奏由圖的形狀決定，而不是由票券在追蹤器上的順序決定。

## 何時使用

你要輸入 `/implement-spec` 來呼叫它，代理不會自行取用。

| 你的情況 | 使用 |
| --- | --- |
| 一份已拆分為具阻擋關係的票券、你想一次執行就落地的規格 | `/implement-spec` |
| 在你自己的[上下文視窗](https://www.aihero.dev/ai-coding-dictionary/context-window)中一次處理一張票券，並在票券之間[清除](https://www.aihero.dev/ai-coding-dictionary/clearing) | [implement](https://aihero.dev/skills-implement) |
| 尚未拆分為票券的規格 | 先使用 [to-tickets](https://aihero.dev/skills-to-tickets) |
| 沒有真正圖結構的小型工作 | 直接使用 [implement](https://aihero.dev/skills-implement) |

## 先決條件

- **議題追蹤器。** 此技能從 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 所設定的追蹤器讀取票券，並在其上解決票券。如果尚未設定任何追蹤器，它會停下來並告訴你先執行該技能，而不是自行猜測。
- **具阻擋關係的票券**，如 [to-tickets](https://aihero.dev/skills-to-tickets) 所撰寫的那樣。沒有關係的話，圖是扁平的，所有票券會同時開始。
- **能在背景執行子代理並為每個子代理提供 git worktree 的[駕馭環境（harness）](https://www.aihero.dev/ai-coding-dictionary/harness)。** 此技能的存在目的就是同時執行票券，因此在一次只執行一個子代理的駕馭環境上，它只是比較慢的 `implement`。

## 整合分支

一切都落在同一條分支上。每個實作者：

1. 在開始之前，確認其 worktree 以整合分支為基礎，
2. 使用 [tdd](https://aihero.dev/skills-tdd) 建構其票券，一次一個紅燈轉綠燈的切片，
3. 在回報完成之前，將整合分支的頂端合併到自己的分支，讓落地成為快轉（fast-forward）。

是否存在 pull request，由追蹤器決定。如果你的追蹤器透過 PR 來關閉工作，或你要求要有 PR，此技能會在第一次合併後開啟草稿 PR，並在結束時標記為可供審查。否則，執行會停在整合分支上，且每張票券都以你的追蹤器關閉工作的方式解決，這在本機 markdown 追蹤器上可以完全離線運作。

實作者透過[上下文指標](https://www.aihero.dev/ai-coding-dictionary/context-pointer)（規格、票券、共享的探索筆記、先前的提交）而非貼上的摘要來與統籌者溝通。這讓每個子代理的提示保持精簡，並在統籌者的視窗中為圖留下空間。

## 常見問題

**這與我自己對每張票券執行 `/implement` 有何不同？**

這正是此技能存在所要回答的問題。在它推出之前，人們一直在建構自己的版本，有位使用者描述了這項需求：他們想要「子代理來實作票券」，而不是「在一份規格可能包含超過 5 張票券時，還得逐一建立新的工作階段並告訴它們去實作一張票券」。使用 `implement` 時，你是調度者：每張票券一個[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)，其間要清除，並且自己追蹤哪些票券已解除阻擋。`implement-spec` 把這份工作交給一個統籌的工作階段。代價是你不再在每張票券的工作落地時閱讀它；你在最後審查整合分支。要開始一次執行，請清除上下文，並輸入 `/implement-spec` 並附上指向規格的指標（議題編號或檔案路徑）。對於沒有真正圖結構的小型變更，請跳過它，直接使用 `implement`。

**它需要 GitHub 嗎？我希望它停在分支上。**

不需要，現在不用了。一位喜歡進行中版本的使用者正好有這個抱怨：「它在最後會建立 PR，這需要像 GitHub 這樣的線上儲存庫。我希望它能離線完成同樣的工作，並停在所有工作都已合併的分支上。」現在執行會結束於整合分支。只有在所設定的追蹤器透過 PR 關閉工作，或你要求時，才會開啟 PR，因此在本機 markdown 追蹤器上，執行結束時每張票券都已解決，且工作已合併到分支上。

**它的審查與修復迴圈跑了好幾個小時，或一直在「修復」尚未建構的票券。**

當 `code-review` 在此技能所指定的那一個時間點之外的任何地方執行時，兩種情況都會發生。它會將程式碼與整份規格相比，因此只有在每張票券都已落地之後才有意義。如果它在執行中途執行，每張尚未建構的票券都會被視為失敗。代理隨後會建構那張票券，而這又會觸發另一次審查。在最後，此技能會執行一次 `code-review`，並把每個發現交給一個修復子代理，但它尚未說明那次修復之後何時該停止。一位使用者回報一個五張票券的功能，其中「審查與修復迴圈花了大約四個小時」。如果你看到第二次廣泛審查開始，請告訴它針對已修復的發現執行聚焦的檢查，然後停止。預期第一次審查會找出真正的問題。這次執行的輸出是一份由審查來完成的草稿，而不是可以直接上線的東西。

**它像 implement 一樣驅動 tdd 嗎？**

現在會了，雖然一開始不會。執行進行中版本的使用者注意到「實作者子代理不會繼承 /tdd 指令」，所以當他們從單張票券擴大到整份規格時，紅燈轉綠燈就中斷了。每個實作者現在都使用 `tdd` 建構其票券。仍然沒有像 `implement` 工作階段中那樣以互動方式約定縫隙（seam）的步驟，所以如果你想固定縫隙，請在規格或票券中指明。

**兩個平行執行的實作者在同一個檔案上衝突，或為同一件事選了不同的名稱。**

Worktree 不會消除衝突；它們只是把衝突延後到合併時。從票券文字寫出的阻擋關係，只是對每張票券會碰觸哪些檔案的猜測，而兩張位於「程式碼庫不同部分」的票券，仍然共用訊息目錄、設定登錄表或某個型別。每個實作者只看得到自己的票券與共享筆記，看不到對方進行中的工作，因此某位使用者的網頁與行動版票券，把同一個字串分別加成 `blockedSince` 與 `blockedOn`。當兩張前沿票券碰觸同一個共享檔案時，要不就在它們之間加上阻擋關係，讓它們一前一後執行，要不就讓探索筆記固定每張票券所新增的確切名稱。

**被阻擋的票券即使在其阻擋者合併之後也永遠不會開始。**

這是 GitHub 上已知的問題。追蹤器的被阻擋計數只有在阻擋者*關閉*時才會下降，而票券通常在 PR 合併時才關閉，也就是執行結束之時。追蹤器是起始圖的正確來源，但在執行中途則是過時的來源。請告訴統籌者自行追蹤哪些票券已合併到整合分支，並據此計算前沿。

**這會取代 Sandcastle 或 AFK 指令碼嗎？**

不會。人們會問是因為這些技能現在觸及了實作：「Sandcastle 還有意義嗎？你的技能現在似乎也能處理實作了。」`implement-spec` 讓代理在單一駕馭環境工作階段內負責統籌，這不需要基礎設施，且讓你能觀看並引導。對於真正的 [AFK](https://www.aihero.dev/ai-coding-dictionary/afk) 工作，確定性的迴圈（[Sandcastle](https://github.com/mattpocock/sandcastle)、shell 指令碼、CI 作業）更快、更便宜、也更可靠，因為沒有代理在做統籌決策。

**某張票券的關鍵測試在其 worktree 內被跳過，卻回報為綠燈。**

Worktree 只包含 git 所追蹤的內容。讀取被 gitignore 的測試資料、本機資料庫或憑證的測試，在那裡可能會無聲地被跳過。對於驗證依賴未追蹤素材的票券，請告訴統籌者改在主要的簽出（checkout）中執行它。

## 運作良好的跡象

- 只要圖允許，就有多個實作者同時執行，而不是一個接一個。
- 票券在其最後一個阻擋者落地到整合分支時就立即開始，而不是等整個執行結束。
- 每張票券的追蹤都顯示 `tdd` 在執行，且在程式碼之前先有失敗的測試。
- 合併到整合分支都是快轉，而不是衝突解決。
- 執行結束於一條分支上，每張票券都已解決，且只有在你的追蹤器需要時才有 PR。

## 它的定位

`implement-spec` 是主鏈中的建構步驟，是對每張票券各執行一次 [implement](https://aihero.dev/skills-implement) 的平行替代方案：

```txt
grill-with-docs → to-spec → to-tickets → implement-spec → retro
```

它的鄰居是 [to-tickets](https://aihero.dev/skills-to-tickets)（宣告它作為任務圖來讀取的阻擋關係），以及 [code-review](https://aihero.dev/skills-code-review)（它在收尾前對整合分支執行）。當你不確定自己處於哪個流程時，[ask-matt](https://aihero.dev/skills-ask-matt) 是涵蓋整套技能的路由器。
