## 功能說明

`ask-matt` 是這個儲存庫中各 skills 的路由器。你描述自己所處的情況（無從下手的想法、堆積如山的錯誤回報、執行過久的[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)），它會指出適合的 skill 或 skills 序列，以及該序列中人類決策所在的位置。

它只推薦，然後停止。它不會進行拷問、撰寫[規格](https://www.aihero.dev/ai-coding-dictionary/spec)、開啟檔案，也不會觸發它剛指名的 skill；你得到的是下一步要輸入的內容，然後由你自己輸入。它也是一份手寫的本儲存庫 skills 地圖，而不是對你已安裝內容的掃描，因此不會替你在你自己的 skills 或其他作者的 skills 之間導路。

## 何時使用

你需要輸入 `/ask-matt` 來呼叫它；agent 不會自行取用。

| 你的情況 | 路由器給你的回應 |
| --- | --- |
| 有個想法，但不知從何開始 | 主要流程的起點，以及建構規模是否小到可以跳過規格 |
| 其他人送來的錯誤與需求 | [triage](https://aihero.dev/skills-triage) 的切入路徑，以及為何你自己產生的[工單](https://www.aihero.dev/ai-coding-dictionary/ticket)不屬於這條路徑 |
| 兩個看似可互換的 skills | 兩者之間的界線，通常是一項具體的測試，而非品味問題。[grill-me](https://aihero.dev/skills-grill-me) 或 [grill-with-docs](https://aihero.dev/skills-grill-with-docs) 取決於你是否位於工作目錄；[grill-with-docs](https://aihero.dev/skills-grill-with-docs) 或 [wayfinder](https://aihero.dev/skills-wayfinder) 取決於該工作是否能在一個工作階段內完成 |
| 長時間的工作階段，以及關於[情境](https://www.aihero.dev/ai-coding-dictionary/context)的決定 | 在階段邊界上，針對五個選項的有序決策樹 |
| 你已選定的 skill | 沒有什麼幫助。直接呼叫該 skill。 |

## 前置條件

路由器只會指名 skills，不會安裝它們。它所指向的一切都必須已安裝，建議才能付諸執行，而且它只認得本儲存庫中已推廣（promoted）的 skills。

依賴追蹤器的路徑（triage、`to-spec`、`to-tickets`、`implement`）假設 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 已在儲存庫中設定好問題追蹤器。即使尚未設定，路由器也會推薦它們。

## 是流程，不是 skills

這個 skill 的主導詞是**流程（flow）**，即穿越這些 skills 的路徑，而不是單一的 skill。當你說出你的情況時，路由器會把你放在某個流程的某個步驟上。這與「這是符合你關鍵字的 skill」是不同的答案。路由共有五種，skill 本身有完整的描述：

- **主要流程**，從想法到出貨。拷問、規格、工單、實作（一次一張工單，或使用 [implement-spec](https://aihero.dev/skills-implement-spec) 以平行方式處理整個任務圖）、審查，然後是 [retro](https://aihero.dev/skills-retro)，它會把這次建構所學到的回饋到 agent 的環境中。它有兩個分支。一個是原型岔路，用於問題需要可執行的程式碼才能解決時。另一個是規格與工單的拆分，只有當建構跨越多個工作階段時才值得付出其成本。
- **切入路徑（on-ramps）**，用於會產生工作、然後匯入主要流程的情況：湧入的錯誤回報、出了問題的東西，或太模糊又太龐大而無法在一個工作階段中容納的工作。
- **程式碼庫健康**，是維護而非功能開發。[improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) 會調查程式碼中可加深的機會，它找到的每一項都會以想法的形式重新進入主要流程。
- **獨立項目**，不在任何流程中，單獨使用：原型、問卷、研究執行。
- **底層的詞彙層**，當問題出在用詞而非流程時，其他 skills 會引入的兩份參考資料。

## 階段邊界

這個 skill 的另一個關鍵概念是**階段邊界（phase boundary）**。階段是工作階段中的一段工作（[拷問](https://www.aihero.dev/ai-coding-dictionary/grilling)、實作、QA），兩個階段之間的邊界，是「我要怎麼處理這份情境？」這個問題唯一該出現的地方。階段中途沒有什麼要決定的：繼續，或把剩下的工作拆給[子 agent](https://www.aihero.dev/ai-coding-dictionary/subagent)。

| 選項 | 何時採用 |
| --- | --- |
| **繼續** | 下一階段需要原封不動地使用這個階段，或你還有[智慧區](https://www.aihero.dev/ai-coding-dictionary/smart-zone)可用。這是唯一能讓工作階段保持為[第一手來源](https://www.aihero.dev/ai-coding-dictionary/primary-source)的做法，所以要最先排除它 |
| **`/clear`** | 你身後的一切都可丟棄。成本最低，而且如果你判斷錯了就無法復原 |
| **[handoff](https://aihero.dev/skills-handoff)** | 有東西必須隨之移動：新的[執行環境（harness）](https://www.aihero.dev/ai-coding-dictionary/harness)、新的目錄、同事、階段中途分出的支線任務 |
| **子 agent** | 任務的範圍夠明確，可以在你[離開鍵盤](https://www.aihero.dev/ai-coding-dictionary/afk)時執行 |
| **`/compact`** | 以上皆非。這是預設做法，決策樹常常就止於此 |

人們常常搞錯其中兩項，這就是路由器不只給清單、還給順序的原因。`/handoff` 看起來像是在情境視窗之間移動的通用方式，但並非如此。它只提供可攜性。`/compact` 是決策樹中的最後一個選項，而不是第一個，因為它上面的四個選項每一個都更便宜或更精確。

## 常見問題

**不是只要有一份依正確順序排列的 skills 清單就好了嗎？**

人們一直要求在 README 中放一份。這個 skill 就是那份清單。靜態表格會寫 `wayfinder → to-spec → to-tickets → implement → code-review → retro`，卻在大多數情況下是錯的。重要的是分支：有沒有程式碼庫、建構是否跨越多個工作階段、光靠談話能否解決這個問題。代價是路由器由人手維護，所以會落後於儲存庫。`/grilling` 早在路由器提到它之前就已經發布了。

**它告訴我有一半的 skills 沒有安裝。**

這是已知的錯誤，尚未修復。路由器帶你經過的大多數 skills 都設定了 `disable-model-invocation: true`，這表示 harness 會把它們排除在注入 agent 情境的 skill 清單之外。Agent 把那份清單當作完整清單，因此回報它們不存在。在一次回報的工作階段中，它宣稱整個規格與工單流程都不存在，並改走單純的 `/grilling` 與 `/tdd`。外掛程式的二十七個 skills 中有十六個帶有這個旗標，所以這是常見情況，而非邊緣案例。它們都已安裝。還是照樣輸入斜線命令，或查看 `.claude-plugin/plugin.json`，那才是現有內容的權威依據。

**它描述了某個 skill 的行為，但該 skill 並不會那樣做。**

這同樣是真實的錯誤，同樣尚未修復。路由器是依據它對每個 skill 自己的一行摘要來回答，而不是依據 skill 本身。一份詳細的報告在單一工作階段中追蹤到三個案例，包括僅根據摘要「把討論串轉成規格」就建議跳過 [to-spec](https://aihero.dev/skills-to-spec)。路由器從未開啟 `to-spec/SKILL.md`。在每個案例中，它都是在使用者反駁之後才查證，從未主動查證。在那次跳過 `to-spec` 讓人少做了一次真正的接縫檢查，產出的工單也低估了工作量。當路由器陳述了關於另一個 skill 的內容、而你將據以行動時，請要求它先開啟該 `SKILL.md`。對於地圖完全沒有涵蓋的問題也一樣，例如是否該使用[規劃模式](https://www.aihero.dev/ai-coding-dictionary/agent-mode)：那個答案是[模型](https://www.aihero.dev/ai-coding-dictionary/model)的推論，並非這裡寫下的內容。

**為什麼是散文而不是編號清單？**

這是合理的抱怨。有一個開放的 issue 主張，大部分的路由是確定性的，而敘述式讓它難以掃讀。沒有任何東西阻止你要求精簡形式：「直接給我序列」就會得到序列。散文承載的是條件性的部分：分支、預期需要人類決策的位置，以及步驟之間該清除或壓縮的位置。扁平的檢查清單恰好會丟掉這些。

**它能在我自己的 skills 或其他作者的 skills 之間導路嗎？**

不能。已有三個不同的提案要求一個能讀取你本機 `skills/` 目錄、並依已安裝內容推薦的路由器。`ask-matt` 不是那樣的東西。它是一組 skills 的地圖，由人手維護，對你自己撰寫或從其他地方安裝的 skills 一無所知。

**它叫我編輯 SKILL.md。**

這個建議通常是正確的，但編輯很少能持久。有人問它如何讓 [implement](https://aihero.dev/skills-implement) 關閉工單，被告知要在 skill 中加一行，然後立刻看出問題。`npx skills update` 會覆寫該檔案，而外掛程式的安裝是唯讀的。把長期有效的行為放在你自己的 `CLAUDE.md` 或 `AGENTS.md`，或在呼叫時直接說明。你在提示中做的變更不會被更新覆蓋。人們就是這樣讓流程指向 Linear 而非 GitHub，或詢問它哪些開放的工單可以平行執行。

**它指名了我沒有的 skill，或漏掉了我有的 skill。**

在假設它已消失之前，請先查看變更日誌是否有更名。`writing-great-skills` 變成 [writing-for-agents](https://aihero.dev/skills-writing-for-agents)，沒有別名；`to-prd` 變成 [to-spec](https://aihero.dev/skills-to-spec)；`pathfinder` 變成 [wayfinder](https://aihero.dev/skills-wayfinder)。有四個 skills 被直接退役，併入吸收它們的 skills：`ubiquitous-language`、`design-an-interface`、`qa` 與 `request-refactor-plan`。如果它漏掉了你有的 skill，那就是上述路由器本身的落後。

## 運作正常的跡象

- 它以指出要輸入什麼作結並停在那裡，而不是自己開始做事。
- 它給出的路由會提到該在哪裡清除或壓縮情境、以及預期你在哪裡審查，而不只是 skill 名稱的清單。
- 當兩個 skills 很接近時，它會說明是哪一個，以及為什麼另一個不適合你。
- 它對另一個 skill 行為所做的任何陳述，在追蹤紀錄中都會顯示它讀取了該 skill 的 `SKILL.md`。
- 你在它給你的回應中認出自己的處境，而不是最接近的通用情境。

## 定位

`ask-matt` 是位於整組 skills 之上的**獨立路由器**。它絕不是鏈中的某個步驟。它指向每一條鏈，而其他文件頁面會連回它，因此沒有任何一頁需要重畫這張圖。從這裡你最常會落在 [grill-with-docs](https://aihero.dev/skills-grill-with-docs)（主要流程的起點），或 [triage](https://aihero.dev/skills-triage)（針對送上門而非你自己發起的工作的切入路徑）。

它是它所描述的 skills 的[二手來源](https://www.aihero.dev/ai-coding-dictionary/secondary-source)。當路由器與 `SKILL.md` 不一致時，以 `SKILL.md` 為準。
