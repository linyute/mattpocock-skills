<p>
  <a href="https://www.aihero.dev/s/skills-newsletter">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skills-repo-dark_2x.png">
      <source media="(prefers-color-scheme: light)" srcset="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skill-repo-light_2x.png">
      <img alt="Skills" src="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skill-repo-light_2x.png" width="369">
    </picture>
  </a>
</p>

# 給真正工程師的 Skills

[![skills.sh](https://skills.sh/b/mattpocock/skills)](https://skills.sh/mattpocock/skills)

這些是我每天用來做真正工程的 agent skills，不是憑感覺寫程式（vibe coding）。

開發真正的應用程式很困難。GSD、BMAD 與 Spec-Kit 等方法試圖掌控整個流程來幫忙，但這麼做會奪走你的控制權，也讓流程中的錯誤難以排解。

這些 skills 設計得小巧、易於調整且可組合。它們適用於任何模型，並以數十年的工程經驗為基礎。盡情改造它們，讓它們成為你自己的東西。享受吧。

如果想持續關注這些 skills 的變更，以及我建立的任何新 skills，可以訂閱我的電子報，與其他約 60,000 位開發者一起追蹤：

[訂閱電子報](https://www.aihero.dev/s/skills-newsletter)

## 安裝（30 秒完成設定）

外掛程式（plugin）會自動更新。[skills.sh](https://skills.sh/mattpocock/skills) 則會把可編輯的檔案複製到你的專案中，由你手動更新。每個 agent 請擇一使用，因為兩者都安裝會讓每個 skill 出現兩次。

### 1. 取得 skills

<details>
<summary><strong>Claude Code</strong></summary>

```bash
claude plugin install mattpocock-skills@claude-plugins-official
```

預設會自動更新。

</details>

<details>
<summary><strong>Codex</strong></summary>

```bash
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock
```

啟動時會自動更新。

</details>

<details>
<summary><strong>GitHub Copilot</strong>（CLI 與 VS Code）</summary>

```bash
copilot plugin marketplace add mattpocock/skills
copilot plugin install mattpocock-skills@mattpocock
```

接著，只需一次，將以下內容加入 `~/.copilot/settings.json`：

```json
{
  "extraKnownMarketplaces": {
    "mattpocock": { "source": { "source": "github", "repo": "mattpocock/skills" }, "autoUpdate": true }
  }
}
```

在 VS Code 中，執行 **Chat: Install Plugin From Source** 並輸入 `https://github.com/mattpocock/skills`。每天會自動更新。

</details>

<details>
<summary><strong>Gemini CLI</strong>（手動更新）</summary>

```bash
gemini skills install https://github.com/mattpocock/skills.git --path skills/engineering
gemini skills install https://github.com/mattpocock/skills.git --path skills/productivity
```

重新執行這兩個命令即可更新。

</details>

<details>
<summary><strong>任何其他 agent，或可編輯的檔案</strong>（手動更新）</summary>

```bash
npx skills@latest add mattpocock/skills -a <agent>  # cursor, opencode, devin, windsurf, amp, pi; omit -a to choose
```

安裝程式詢問要取用哪些 skills 時，請包含 `setup-matt-pocock-skills`。要更新時，執行 `npx skills@latest update`，並重新執行 `add` 以取得新的 skills。

</details>

### 2. 執行 `/setup-matt-pocock-skills`

在你的 agent 中，每個儲存庫執行一次。它會：

- 詢問你想使用哪種問題追蹤器（GitHub、GitLab、本機檔案，或你描述的任何其他工具）
- 詢問你在分流（triage）工單時套用哪些標籤（`/triage` 會使用標籤）
- 詢問你想把我們建立的文件儲存在哪裡

### 3. 搞定，開始使用吧。

## 為什麼會有這些 Skills

我建立這些 skills，是為了修正在 Claude Code、Codex 與其他程式設計 agent 上常見的失敗模式。

### #1：Agent 沒有做我想要的事

> 「沒有人確切知道自己想要什麼」
>
> David Thomas 與 Andrew Hunt，[The Pragmatic Programmer](https://www.amazon.co.uk/Pragmatic-Programmer-Anniversary-Journey-Mastery/dp/B0833F1T3V)

**問題**。軟體開發中最常見的失敗模式是認知不一致。你以為開發者知道你要什麼，然後看到他們做出來的東西，才發現他們根本沒理解你。

在 AI 時代也是如此。你和 agent 之間存在溝通落差。解法是進行**拷問會談（grilling session）**，讓 agent 就你正在建構的東西詢問你詳細的問題。

**解法**是使用：

- [`/grill-me`](./skills/productivity/grill-me/SKILL.md) - 用於非程式碼的情境
- [`/grill-with-docs`](./skills/engineering/grill-with-docs/SKILL.md) - 與 [`/grill-me`](./skills/productivity/grill-me/SKILL.md) 相同，但多了更多好用的功能（見下文）

這些是我最受歡迎的 skills。它們幫助你在開工前先與 agent 對齊，並深入思考你正在做的變更。每次想做變更時，都請使用它們。

### #2：Agent 太冗長了

> 有了通用語言（ubiquitous language），開發者之間的對話與程式碼的表達，都源自同一個領域模型。
>
> Eric Evans，[Domain-Driven-Design](https://www.amazon.co.uk/Domain-Driven-Design-Tackling-Complexity-Software/dp/0321125215)

**問題**：在專案初期，開發者與他們為之建構軟體的人（領域專家）通常使用不同的語言。

我在我的 agent 身上也感受到同樣的張力。Agent 通常是被丟進專案裡，然後被要求邊做邊弄懂行話。所以它們用 20 個字講一個字就能表達的事。

**解法**是共用語言。這是一份幫助 agent 解讀專案中行話的文件。

<details>
<summary>
範例
</summary>

這是一份範例[詞彙表](https://github.com/mattpocock/course-video-manager/blob/076a5a7a182db0fe1e62971dd7a68bcadf010f1c/CONTEXT.md)（在該固定的 commit 中仍名為 `CONTEXT.md`，那是 skills 重新命名慣例之前），來自我的 `course-video-manager` 儲存庫。哪一個比較容易閱讀？

- **之前**：「當課程某個章節內的一堂課被變成『實體』（即在檔案系統中取得一個位置）時，會出現問題」
- **之後**：「實體化串接（materialization cascade）出了問題」

這種簡潔性在每一次工作階段都會帶來回報。

</details>

這已內建於 [`/grill-with-docs`](./skills/engineering/grill-with-docs/SKILL.md)。它是一場拷問會談，但能幫你與 AI 建立共用語言，並把難以解釋的決策記錄在 ADR 中。

很難形容這有多強大。它可能是這個儲存庫中最酷的單一技巧。試試看就知道。

> [!TIP]
> 共用語言除了減少冗長之外，還有許多其他好處：
>
> - **變數、函式與檔案的命名一致**，都使用共用語言
> - 因此，agent 更容易**瀏覽程式碼庫**
> - Agent 也會**花更少的 token 在思考上**，因為它能使用更簡潔的語言

### #3：程式碼無法運作

> 「永遠採取小而審慎的步驟。回饋的速率就是你的速度上限。切勿接下太大的任務。」
>
> David Thomas 與 Andrew Hunt，[The Pragmatic Programmer](https://www.amazon.co.uk/Pragmatic-Programmer-Anniversary-Journey-Mastery/dp/B0833F1T3V)

**問題**：假設你和 agent 已就要建構的內容達成一致。如果 agent _仍然_產出一堆垃圾，會怎麼樣？

這時該檢視你的回饋迴圈了。若沒有關於它所產生的程式碼實際執行情況的回饋，agent 就像在盲飛。

**解法**：你需要一套常見的回饋迴圈：靜態型別、瀏覽器存取，以及自動化測試。

對於自動化測試，紅綠重構（red-green-refactor）迴圈至關重要。也就是 agent 先寫一個會失敗的測試，再修正使其通過。這能提供 agent 一致的回饋水準，進而產出好得多的程式碼。

我建立了一個可以放進任何專案的 **[`/tdd`](./skills/engineering/tdd/SKILL.md) skill**。它鼓勵紅綠重構，並提供 agent 大量關於好測試與壞測試的指引。

在除錯方面，我也建立了 **[`/diagnosing-bugs`](./skills/engineering/diagnosing-bugs/SKILL.md)** skill，把最佳除錯實務包裝成一個嚴謹、逐階段把關的迴圈。

### #4：我們蓋出了一團泥球

> 「_每天_都要投入系統設計。」
>
> Kent Beck，[Extreme Programming Explained](https://www.amazon.co.uk/Extreme-Programming-Explained-Embrace-Change/dp/0321278658)

> 「最好的模組是深的。它們讓你透過簡單的介面就能存取大量功能。」
>
> John Ousterhout，[A Philosophy Of Software Design](https://www.amazon.co.uk/Philosophy-Software-Design-2nd/dp/173210221X)

**問題**：多數用 agent 建構的應用程式都很複雜且難以變更。因為 agent 能大幅加速寫程式碼，也同時加速了軟體熵增。程式碼庫以前所未有的速度變得更複雜。

**解法**是一種全新的、徹底的 AI 驅動開發方法：在乎程式碼的設計。

這已內建於這些 skills 的每一層：

- [`/to-spec`](./skills/engineering/to-spec/SKILL.md) 在建立規格之前，會先考問你將動到哪些模組

而最關鍵的是，[`/improve-codebase-architecture`](./skills/engineering/improve-codebase-architecture/SKILL.md) 會調查程式碼庫中可加深（deepening）的機會，並交給你候選項目。我建議每隔幾天對你的程式碼庫執行一次。它是調查，不是救援：對於真正老舊的程式碼庫，它會找到實際的候選項目，但無法替你理清那團泥球。

### 總結

軟體工程的基本功比以往更重要。這些 skills 是我把這些基本功濃縮成可重複實踐的最大努力，幫助你交付你職涯中最棒的應用程式。享受吧。

## 參考

這些依一個軸線劃分：誰可以呼叫它們。**使用者呼叫**的 skills 只有在你輸入時才能觸及（例如 `/grill-me`），其職責是編排流程。**模型呼叫**的 skills 可由你呼叫，_或_由 agent 在任務適合時自動取用，它們承載可重複使用的紀律。使用者呼叫的 skill 可以呼叫模型呼叫的 skills，但絕不能呼叫另一個使用者呼叫的 skill。

### 工程

我每天用於程式碼工作的 skills。

**使用者呼叫**

- **[ask-matt](./skills/engineering/ask-matt/SKILL.md)**：詢問哪個 skill 或流程適合你的情況。是本儲存庫中使用者呼叫 skills 的路由器。
- **[grill-with-docs](./skills/engineering/grill-with-docs/SKILL.md)**：同時建立專案領域模型的拷問會談，會釐清術語，並隨時更新 `GLOSSARY.md` 與 ADR。
- **[triage](./skills/engineering/triage/SKILL.md)**：透過分流角色的狀態機推進問題（issue）。
- **[improve-codebase-architecture](./skills/engineering/improve-codebase-architecture/SKILL.md)**：掃描程式碼庫以尋找可加深的機會，以視覺化 HTML 報告呈現，接著針對你選的那一項進行拷問。
- **[setup-matt-pocock-skills](./skills/engineering/setup-matt-pocock-skills/SKILL.md)**：為工程類 skills 設定此儲存庫（問題追蹤器、分流標籤、領域文件配置）。在使用其他工程類 skills 之前，每個儲存庫執行一次。
- **[to-spec](./skills/engineering/to-spec/SKILL.md)**：把目前的對話轉成規格並發布到問題追蹤器。不做訪談，只綜整你已經討論過的內容。
- **[to-tickets](./skills/engineering/to-tickets/SKILL.md)**：把任何計畫、規格或對話拆解為一組曳光彈（tracer-bullet）工單，每張工單宣告其阻擋關係，以文字寫在本機檔案中，或在真正的追蹤器上使用原生阻擋連結。
- **[implement](./skills/engineering/implement/SKILL.md)**：建構規格或工單集合所描述的工作，在事先約定的接縫處驅動 `/tdd`，並在提交前以 `/code-review` 收尾。
- **[implement-spec](./skills/engineering/implement-spec/SKILL.md)**：在單一整合分支上實作整份規格。將工單視為任務圖，在就緒前沿上同時執行多個實作者子 agent 以達到最大並行度，最後以 `/code-review` 收尾。
- **[wayfinder](./skills/engineering/wayfinder/SKILL.md)**：規劃一大塊超出單一 agent 工作階段所能容納的工作，將其作為問題追蹤器上決策工單的共用地圖，並逐一解決，直到通往目的地的路徑清晰。
- **[retro](./skills/engineering/retro/SKILL.md)**：在工作階段結束後，建議如何改進程式設計 agent 的環境（導覽、自動化檢查、程式碼標準、引導檔案、工具），依嚴重程度由高至低排列。

**模型呼叫**

- **[prototype](./skills/engineering/prototype/SKILL.md)**：建構用完即丟的原型來回答設計問題，可以是針對狀態／邏輯問題的單一可分享 HTML 檔案，或是可從同一路由切換的數種截然不同的 UI 變體。
- **[diagnosing-bugs](./skills/engineering/diagnosing-bugs/SKILL.md)**：針對棘手錯誤與效能退化的嚴謹診斷迴圈：建立一個會針對此錯誤轉紅的回饋迴圈 → 最小化 → 提出假設 → 加入檢測 → 修正 → 迴歸測試。
- **[research](./skills/engineering/research/SKILL.md)**：針對高可信度的第一手來源調查問題，並將發現整理成儲存庫中附引用的 Markdown 檔案，以背景 agent 執行。
- **[tdd](./skills/engineering/tdd/SKILL.md)**：採用紅綠重構迴圈的測試驅動開發。一次一個垂直切片地建構功能或修正錯誤。
- **[domain-modeling](./skills/engineering/domain-modeling/SKILL.md)**：主動建立並釐清專案的領域模型：對照詞彙表挑戰術語、以邊界案例情境進行壓力測試，並隨時更新 `GLOSSARY.md` 與 ADR。
- **[codebase-design](./skills/engineering/codebase-design/SKILL.md)**：設計深模組的共通紀律與詞彙：小型介面背後承載大量行為，置於乾淨的接縫，並可透過該介面測試。
- **[code-review](./skills/engineering/code-review/SKILL.md)**：針對自某固定時間點以來的差異進行雙軸審查：**標準**（是否遵循儲存庫的程式碼標準，外加 Fowler 的壞味道基準？）與**規格**（是否忠實實作原始問題／規格？），以平行的子 agent 執行，使兩者互不干擾。
- **[pr](./skills/engineering/pr/SKILL.md)**：拉取請求（pull request）內文應有的樣貌：以最小的視覺化呈現讓變更一目了然的摘要、證明其運作的前後對照證據，以及合併危險性判斷（單向門或雙向門，加上影響範圍）。
- **[wizard](./skills/engineering/wizard/SKILL.md)**：產生互動式 bash 精靈，引導人類完成只有人才能執行的步驟：佈建基礎架構、設定憑證或 CI 密鑰、逐步操作不熟悉的第三方儀表板，或執行一次性的遷移或切換。

### 生產力

通用的工作流程工具，與程式碼無關。

**使用者呼叫**

- **[grill-me](./skills/productivity/grill-me/SKILL.md)**：針對計畫或設計被不斷地訪談，直到設計樹的每個分支都解決為止。
- **[handoff](./skills/productivity/handoff/SKILL.md)**：將目前的對話壓縮成交接文件，讓另一個 agent 能繼續工作。
- **[teach](./skills/productivity/teach/SKILL.md)**：跨多個工作階段教導使用者新技能或概念，以目前目錄作為有狀態的教學工作區。
- **[to-questionnaire](./skills/productivity/to-questionnaire/SKILL.md)**：把你無法獨自回答的決策轉成 Markdown 問卷，交給唯一能回答的人，非同步填寫，或在會議中一起完成。它會就寄送本身（對象是誰、你需要什麼回覆）來拷問你，而不是主題本身。
- **[wait-what](./skills/productivity/wait-what/SKILL.md)**：訊息沒有傳達到的當下就觸發它。Agent 會以白話英文、使用你的 `GLOSSARY.md` 詞彙，並補上你缺少的脈絡，重新說明一次。

**模型呼叫**

- **[grilling](./skills/productivity/grilling/SKILL.md)**：針對計畫、決策或想法不斷訪談使用者，直到設計樹的每個分支都解決為止。是 `grill-me`、`grill-with-docs`、`triage`、`wayfinder` 與 `improve-codebase-architecture` 背後可重複使用的訪談基本元件。
- **[writing-for-agents](./skills/productivity/writing-for-agents/SKILL.md)**：為 agent 撰寫文件：skills、AGENTS.md/CLAUDE.md，以及 agent 透過指標取得的任何文件。
