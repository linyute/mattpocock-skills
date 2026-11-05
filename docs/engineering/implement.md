## 功能說明

`implement` 負責建構已經決定好的工作。你將它指向一張[工單（ticket）](https://www.aihero.dev/ai-coding-dictionary/ticket)、一份[規格（spec）](https://www.aihero.dev/ai-coding-dictionary/spec)，或是你剛在對話中達成共識的計畫，它就會撰寫程式碼、在接縫處驅動 [tdd](https://aihero.dev/skills-tdd)、邊做邊進行型別檢查、在最後執行 [code-review](https://aihero.dev/skills-code-review)，並提交到目前的分支。

它絕不會重新開啟計畫。沒有訪談、沒有釐清回合，也不會提出不同的做法。上游已確定的內容就是輸入，而此技能的全部工作就是將其轉換為一次提交。這正是它與對全新的[代理程式（agent）](https://www.aihero.dev/ai-coding-dictionary/agent)直接輸入「建構這個」的差別，後者往往會在建構時重新設計工作內容。

## 何時使用

你需要自行輸入 `/implement` 來呼叫它，代理程式不會自行使用它。它附帶 `disable-model-invocation: true`，因此其他技能也無法呼叫它。凡是 [ask-matt](https://aihero.dev/skills-ask-matt) 或 [to-tickets](https://aihero.dev/skills-to-tickets) 說「然後對每張工單執行 `/implement`」之處，那是給你的指示，而不是代理程式會主動去做的事。

工作目前所在的位置，決定了這是否為合適的技能：

| 工作是… | 該使用 |
| --- | --- |
| 追蹤器上的一張工單 | `/implement #42`，每個[工作階段（session）](https://www.aihero.dev/ai-coding-dictionary/session)處理一張工單，在工單之間[清除](https://www.aihero.dev/ai-coding-dictionary/clearing)上下文 |
| 尚未拆分的規格，且建構橫跨多個工作階段 | 先用 [to-tickets](https://aihero.dev/skills-to-tickets)，再對每張工單執行 `/implement` |
| 一份規格，且建構規模小 | 直接針對該規格執行 `/implement` |
| 只存在於你剛才的對話中，且規模仍小 | 就在同一個視窗內直接 `/implement` |
| 尚未寫在任何地方 | [grill-with-docs](https://aihero.dev/skills-grill-with-docs)，若沒有程式碼庫則用 [grill-me](https://aihero.dev/skills-grill-me) |
| 你想以測試先行方式處理的某個具體行為，且沒有規格 | 直接使用 [tdd](https://aihero.dev/skills-tdd) |
| 已經建構完成，而你想要檢查 | 直接使用 [code-review](https://aihero.dev/skills-code-review) |

同一工作階段的情況值得特別點出，因為此技能自己的第一行並未涵蓋它。`SKILL.md` 寫的是「規格或工單」，這會促使[模型（model）](https://www.aihero.dev/ai-coding-dictionary/model)去尋找一個不存在的檔案。如果計畫只存在於對話串中，呼叫時請明說。

## 先決條件

`implement` 會提交到你目前所在的分支。它不會建立分支，也不會詢問。開始之前，請確認你位於想要放置這些工作的分支上。

如果工單來自 [to-tickets](https://aihero.dev/skills-to-tickets)，則 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 已設定好它們所在的追蹤器。`code-review` 在收尾時會讀取同一份設定，以找出原始規格。

## 一次執行做了什麼

一次執行依序包含五個步驟：

1. 讀取工單或規格，並找出接縫。
2. 在預先約定的接縫處驅動 [tdd](https://aihero.dev/skills-tdd)，一次一個紅綠切片。
3. 頻繁進行型別檢查，並邊做邊執行單一測試檔案。
4. 在最後執行一次完整的測試套件。
5. 執行 [code-review](https://aihero.dev/skills-code-review)，然後提交到目前的分支。

一次執行涵蓋一張工單。[to-tickets](https://aihero.dev/skills-to-tickets) 產生的工單是曳光彈式（tracer-bullet）的垂直切片，大小以能放入單一全新的[上下文視窗（context window）](https://www.aihero.dev/ai-coding-dictionary/context-window)為準，因此預期的節奏是：清除上下文、實作一張工單、提交、再次清除。每張工單都是自給自足的，所以你可以捨棄前一張工單的上下文。

## 預先約定的接縫

此技能的核心概念是**接縫（seam）**，也就是你不必深入內部就能觀察行為的公開邊界。測試就存在於接縫處。當接縫在任何程式碼出現之前就已約定，測試便能長久有效，而你可以在不更動測試的情況下重寫底層實作。

「預先約定」這一點很重要，同時也是此技能最薄弱之處。`implement` 內部沒有任何機制來約定接縫。會詢問的是 `tdd` 技能，它拒絕在未經確認的接縫處撰寫測試。所以實務上，這項約定要嘛發生在上游的規格中，要嘛發生在執行的第一次交流中。如果哪裡都沒有發生，這次執行就會變成「直接寫程式碼」，而且沒有任何警告。在規格中明列接縫，就是避免這種情況的方法。

## 常見問題

**它完成了，但我的工單仍然是開啟狀態，驗收條件也仍未勾選。**

沒錯，這是預期中的行為。`implement` 沒有完成步驟。它在提交時就結束，從不碰觸工作項目。在 GitHub Issues 與本機 markdown 追蹤器上都是如此，所以這不是追蹤器整合的問題。它也不會依據 `code-review` 產生的發現採取行動，也不會勾選原始議題上的 `- [ ]` 核取方塊。請自行關閉工單並核對驗收條件。這在相依鏈上最為重要，因為 `to-tickets` 將前沿（frontier）定義為所有阻擋項目都已關閉的工單。如果沒有任何東西被關閉，就不會有任何東西明顯地解除阻擋。

**我可以一次將它指向我所有的工單，或平行執行多個嗎？**

`/implement` 不行：一次呼叫，一張工單。若要在一次執行中處理整份規格，請使用 [implement-spec](https://aihero.dev/skills-implement-spec)，它會將就緒前沿上的每張工單交給在各自 worktree 中的[子代理程式（subagent）](https://www.aihero.dev/ai-coding-dictionary/subagent)，然後將結果合併到單一整合分支。在同一個檢出目錄中並排執行多個 `/implement` 工作階段，情況比不支援還糟。一份實地回報描述了，在一個下午、三個議題之間，某個工作階段中的 `git commit --amend` 落在另一個工作階段的提交上、stash 從 `refs/stash` 消失，以及提交落到錯誤的分支上。這些工作階段共用同一個工作目錄、同一個索引，以及同一個 HEAD。使用者以 git worktree 來繞過這個問題，但 `refs/stash` 在各 worktree 之間也是共用的，所以光靠 worktree 並不能解決 stash 的問題。

**它可以開啟 pull request 而不是直接提交嗎？**

沒有內建。它會直接提交到目前的分支。有些人覺得這樣太急躁，因為程式碼在他們能驗證其運作之前就已落地。沒有設定旗標，也沒有 PR 模式。大家會在呼叫時覆寫（「提交到一個分支並開啟 PR」），或是編輯自己本機的技能副本。當代理程式撰寫 PR 時，由 [pr](https://aihero.dev/skills-pr) 來塑造其內文。

**`code-review` 說它看不到我的變更。**

`code-review` 審查的是 `git diff <fixed-point>...HEAD`，這不包含已暫存與工作樹中的變更。`implement` 在提交之前執行它，所以除非已經存在中途的提交，否則該 diff 中沒有任何東西可供審查。多人回報過這個問題，且雙方都尚未修正。請先提交，再針對你分出分支的那個點進行審查。

另外，有些人根本不想在執行過程中進行審查，因為代理程式審查它剛寫好的程式碼，會偏袒自己的解決方案。在全新的工作階段中針對固定點執行 [code-review](https://aihero.dev/skills-code-review) 是一個有效的替代方案。同樣的偏誤，也是該技能將其兩個面向交由不同的子代理程式執行的原因。

**一張工單燒掉了 150k 個 token。我是不是用錯了？**

大概不是。更可能是工單太大。一次執行包含程式碼庫探索、每個接縫的紅綠迴圈、完整測試套件，以及一次審查，因此一張非瑣碎的工單超過 100k 個 [token](https://www.aihero.dev/ai-coding-dictionary/token) 是正常的，並不代表出了問題。解決方法在上游。在 [to-tickets](https://aihero.dev/skills-to-tickets) 中將工單切成適當大小，讓每張都能放入一個全新的視窗。如果單張工單持續超標，就將它拆分，而不是提高[投入程度（effort）](https://www.aihero.dev/ai-coding-dictionary/effort)等級。

**在全新工作階段中執行 `/implement #2`，結果處理了完全無關的東西。**

代理程式將 `#2` 對應到了上下文中的另一份編號清單，例如待辦檔案或檢查清單，而不是已設定的追蹤器。`implement` 現在會從議題追蹤器擷取傳入的參照，並在開始前說明其標題，且在參照有歧義時會詢問。請確認該標題與你想要的工單相符；傳入議題 URL 或 `owner/repo#2` 可以完全消除歧義。

## 運作正常的跡象

- 工作階段一開始就是讀取工單或規格，並重述它將建構的內容，而不是詢問你要建構什麼。
- 你可以在追蹤紀錄中看到實際的 `tdd` Skill 工具呼叫，而不只是 diff 中出現測試。
- 型別檢查與單一測試檔案在執行期間重複執行，而完整測試套件在接近結尾時執行一次。
- 執行過程在不需你提示它繼續的情況下，就到達你目前分支上的一次提交。
- diff 只有一張工單份量的變更：一個貫穿每一層的垂直切片，而不是把好幾張工單一併掃進來。

## 在流程中的位置

`implement` 是主要流程鏈中的建構步驟：

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review → retro
```

它的鄰近技能有：[to-tickets](https://aihero.dev/skills-to-tickets)，產出它所消耗的工單，並宣告決定順序的阻擋關係；[tdd](https://aihero.dev/skills-tdd)，它在每個接縫處於內部驅動；以及 [code-review](https://aihero.dev/skills-code-review)，它在提交之前執行。它位於規劃技能的下游，並信任它們。它不會重新驗證所收到內容的形狀，所以結構不良的地圖或水平分層的工單，會照原樣被建構出來。

這種信任正是 [wayfinder](https://aihero.dev/skills-wayfinder) 在 [to-spec](https://aihero.dev/skills-to-spec) 處併入流程鏈，而不是將其地圖直接迴圈送入 `implement` 的原因。只有在該工作事實上規模很小時，才從地圖直接進入 `implement`。

當你不確定自己處於哪種流程時，[ask-matt](https://aihero.dev/skills-ask-matt) 是整套技能的路由器。
