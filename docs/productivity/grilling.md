## 功能說明

`grilling` 是在任何人採取行動之前，對計畫、決策或想法進行壓力測試的訪談迴圈。它把主題對應成**設計樹（design tree）**：每個決策都會分出依附於它的決策，並逐分支訪談你，直到沒有任何假設未被說出。

它不會一次問一個問題，也不會一次問完所有問題。每一**輪（round）**會詢問整個**前沿（frontier）**：所有前置條件已經確定的決策，且僅限這些。如果兩個問題中一個依賴另一個，就絕不會在同一輪；取決於尚未解決之答案的問題，屬於後面的輪次。你的回答確定了決策，前沿向外推進，下一輪就詢問因此解鎖的內容。十三個問題通常只需約三輪，而不是十三輪。

## 何時使用

輸入 `/grilling`，或在任務適合時由 [agent](https://www.aihero.dev/ai-coding-dictionary/agent) 自行取用。它是拷問家族中唯一由模型呼叫的 [skill](https://www.aihero.dev/ai-coding-dictionary/skill)，所以你很少需要輸入它。通常是你*確實*輸入的某個 skill 替你執行它。

直接輸入 `/grilling` 只會得到單純的訪談，沒有其他。如果你想要更多：

| 你的情況 | 使用 |
| --- | --- |
| 你不在工作目錄中工作 | [grill-me](https://aihero.dev/skills-grill-me)：同樣的[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)，但名稱是 agent 絕不會自行觸發的 |
| 你位於工作目錄中 | [grill-with-docs](https://aihero.dev/skills-grill-with-docs)：同樣的工作階段，且會隨進度寫入 `GLOSSARY.md` 與 ADR |
| 太龐大而無法在一個工作階段中容納的工作 | [wayfinder](https://aihero.dev/skills-wayfinder)：它會繪製地圖，並在決策工單內執行拷問 |
| 光靠談話無法解決的問題：某樣東西該看起來或感覺起來如何 | [prototype](https://aihero.dev/skills-prototype)：建構用完即丟的版本，然後回來 |
| 你自己的 skill 需要訪談 | 從中呼叫 `/grilling`，而不是再寫一套訪談 |

## 輪次、前沿，以及由誰決定

這個 skill 建立在三個概念上。

**設計樹**是主題的模型：決策與依附於其下的決策。**前沿**是前置條件全部確定的決策集合：也就是 agent 目前唯一能問的問題。**輪次**是一個前沿，完整地提問並完整地回答。

在一輪之中，每個問題都有固定的格式：以 `❓` 開頭，加上編號與標題，接著是本文，然後 agent 建議的答案單獨放在一行 `➡️` 上。這個格式讓你可以用編號回答一整輪（「1 是、2 第二個選項、3 否，原因如下」），而不必引述問題。這個格式有一個已知的問題。建議的答案有時會*反對*問題的措辭，因此同意建議就等於對問題回答「否」。發生這種情況時，請回答建議並說明。

設計的另一半是事實與決策的劃分。事實是 skill 自己的工作。當前沿的某個問題需要[環境](https://www.aihero.dev/ai-coding-dictionary/environment)能解決的內容時，agent 會派出[子 agent](https://www.aihero.dev/ai-coding-dictionary/subagent) 去查明，而不是問你。該輪不會等待這項研究；只有依賴它的問題才會等待。決策屬於你，agent 必須等待。執行 `grilling` 的 agent 若自己回答自己的決策，就是違反了這個 skill。當前沿為空時，工作階段結束。接著 agent 會等你確認已達成共識，才會依據你們同意的內容採取行動。

前沿有一個限制。它是由 agent 憑判斷選擇，而不是從圖計算出來的。因此它可能把兩個問題放進同一輪，事後才發現其中一個答案本應改變另一個。唯一的防範方式是告訴它。這會在下一輪重新開啟受影響的分支。

## 這裡負責什麼，包裝層負責什麼

這一頁涵蓋機制。包裝層 skills 的頁面則回答人們最常問的問題。

| 問題 | 在哪裡回答 |
| --- | --- |
| 樹、前沿、輪次、問題格式、事實與決策 | 這裡 |
| 工作階段該進行多久、遇到無法靠談話回答的問題該怎麼辦、如何避免一味附和 | [grill-me](https://aihero.dev/skills-grill-me) |
| 什麼會寫入 `GLOSSARY.md`、什麼會成為 ADR | [grill-with-docs](https://aihero.dev/skills-grill-with-docs) |

## 常見問題

**我可以回到一次一個問題嗎？**
可以，而且有很大一部分使用者這麼做。將這段加入你的全域 `CLAUDE.md`：

```
When grilling, ask one question at a time.
```

並非每個人都偏好以輪次為基礎的預設行為。閱讀速度較慢、以第二語言工作，或利用循序格式幫助專注的使用者回報，一次一個問題對他們比較有效。這個退出選項是受支援的設定，而非變通辦法。

**`/batch-grill-me` 去哪了？**
併入這個 skill 了。以輪次為基礎的提問曾短暫作為獨立的 skill 發布，之後被併入 `grilling` 本身，因此所有建立在這個基本元件之上的東西（`grill-me`、`grill-with-docs`、`triage`、`wayfinder`）一次全都獲得了它。沒有 `batch-grill-me` 可以安裝，也沒有另外的循序 skill；上面那行 `CLAUDE.md` 就是回到一次一個問題的方法。

**一次問完一整輪，一定會漏掉我先前的回答本來會引出的問題，不是嗎？**
這是對輪次最常見的反對意見，而前沿回答了它。一輪只包含彼此不相依的問題，所以一輪中沒有任何答案會使同一輪的另一個問題失效。你的回答仍會改變之後的內容，因為 agent 會從頭推導每一個下一輪。你確實會失去一些東西，但比「一次問完所有問題」所暗示的少。請參閱上面前沿的限制。

**它問完問題就開始動工了。**
確認關卡就是為此存在。這個 skill 在你說共識已達成時才算完成，而不是前沿清空時。較弱且較快的[模型](https://www.aihero.dev/ai-coding-dictionary/model)仍會跳過這道關卡。使用者最常在低推理強度或非前沿的模型上回報這種情況，它們會把「訪談直到達成共識」壓縮成幾個問題加上一份大綱。如果你的模型這樣做，可靠的修正是在你自己的 `AGENTS.md` 或 `CLAUDE.md` 中加一行，告訴 agent 未經許可不得實作。

**它自己回答了自己的問題，而不是問我。**
這是該次執行中的錯誤，也是 skill 文字把事實與決策分開的原因。最常發生在另一個 skill 執行 `grilling` 來解決工單，而 agent 把該任務當成繼續前進的許可時。同樣的限制也是沒有非同步模式的原因。有人要求一個能讀取 GitHub issue 並發布一份整合決策備忘錄的變體，那是另一個 skill，因為沒有人回答的拷問會談，產出的是 agent 的意見，而不是你的。

**我可以限制問題數量嗎？**
不行，而且上限刻意不在範圍內。有些計畫只需三個問題，有些需要五十個；固定的上限不是截斷困難的案例，就是對簡單的案例顯得武斷。預期的控制方式是白話語言。告訴它收尾，或停下來並接受計畫目前的樣子。如果工作階段進行得非常久，原因通常是範圍太大；請拆分工作並逐一拷問各個部分。

**我單獨安裝了 `grill-me`，什麼都沒發生。**
`grill-me` 是只有一行的 skill，整個本文就是「執行一次 `/grilling` 工作階段」，所以它需要同時安裝這個 skill。`grill-with-docs` 也是如此，它另外還需要 [domain-modeling](https://aihero.dev/skills-domain-modeling)。安裝整組就能避免這個問題；選擇性安裝則意味著也要安裝基本元件。

**`grill-with-docs` 執行了，但從未載入 `grilling`。**
這是真實的錯誤，仍未修復，使用者在不同的[執行環境（harness）](https://www.aihero.dev/ai-coding-dictionary/harness)與模型上都有回報。指名另一個 skill 的 skill，並不能可靠地讓該 skill 被載入，而 `grill-with-docs` 指名了兩個。徵兆是工作階段一次問完所有問題而且沒有建議。這表示模型在即興發揮訪談，而不是執行這一套。直接問 agent 是否載入了 `grilling` 與 `domain-modeling`，通常就能恢復。

## 運作正常的跡象

- 一輪以編號清單的形式送達，每個問題的建議放在獨立的 `➡️` 行上，你可以用編號回答整輪。
- 一輪之中沒有任何東西需要先回答同一輪的另一個問題。
- 後面的輪次問的是第一輪不可能問出的事。
- 它會自己去查事實（讀取檔案、派出子 agent），而不是問你它本來可以查明的事。
- 在背景執行的研究不會讓該輪停滯；只有依賴它的問題才會等待。
- 它在最後停下來，請你確認共識已達成，而不是開始動工。
- 問題數量維持高檔，而輪次數量維持低檔。

## 定位

`grilling` 是**基本元件（primitive）**，而不是你要排程的步驟：它是訪談技巧的唯一真實來源，集中在一處，讓每個需要訪談的 skill 都直接取用，而不是各自發明一套。[grill-me](https://aihero.dev/skills-grill-me) 與 [grill-with-docs](https://aihero.dev/skills-grill-with-docs) 是它的兩個由使用者呼叫的入口，而 `grill-with-docs` 是主要建構鏈的起點，位於 [to-spec](https://aihero.dev/skills-to-spec) 之前。[wayfinder](https://aihero.dev/skills-wayfinder) 用它來解決決策工單，[triage](https://aihero.dev/skills-triage) 用它把模糊的回報拷問成可處理的回報，[improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) 則在你選定要加深的候選項目之後，用它走訪那棵樹。當你不確定哪個入口適合時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你導路。
