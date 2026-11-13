# Home Repo 模式

<iframe width="560" height="315" src="https://www.youtube.com/embed/hWe-j78vNpc?si=ql2AxZ2IPbgXSZvN" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

Home Repo 是一個用來集中存放你的 [skills](https://www.aihero.dev/ai-coding-dictionary/skill)、[AGENTS.md](https://www.aihero.dev/ai-coding-dictionary/agents-md) 以及共用文件的儲存庫。你在 Home Repo 中執行你的 [agent](https://www.aihero.dev/ai-coding-dictionary/agent)。它的 AGENTS.md 裡包含指向其他各個儲存庫的導覽指標，讓代理人能在需要時開啟或複製它們。

![一個名為 acme/home 的 Home Repo，存放著 skills 與工具，並指向其他儲存庫：acme/storefront、acme/payments-api、acme/admin-dashboard 以及另外 20 個儲存庫](https://res.cloudinary.com/total-typescript/image/upload/v1794482183/ai-hero-images/2f7dc1317e0ab8365835c08ca705b27d.png)

## 它解決了什麼問題

當專案橫跨多個儲存庫時，在其中一個儲存庫啟動的代理人只能看到該儲存庫的內容。最後每個儲存庫都會各自留有一份 skills 與代理人設定的複本，而規劃跨儲存庫的功能時，也只能在缺乏全盤視野的情況下進行。

Home Repo 能為你帶來：

1. 集中存放引導檔案（steering files）與工具的單一位置
2. 執行所有代理人的單一位置
3. 在單一 [session](https://www.aihero.dev/ai-coding-dictionary/session) 中跨多個儲存庫進行大規模變更

## 建立一個 Home Repo

在存放你所有儲存庫的資料夾中，為你的程式設計代理人開啟一個新的工作階段並貼上這段提示詞。代理人會自行尋找你的儲存庫及其 skills，分輪向你[反覆確認（grill）](https://www.aihero.dev/ai-coding-dictionary/grilling)各項決策，並且在你核准它的計畫之前不會做任何更動。

```md
請與我一起建立一個 Home Repo：一個集中存放我共用的 skills、
AGENTS.md 與共用文件，並指向我其他儲存庫的 git 儲存庫。我將從這裡執行我的代理人。

## 工作方式

- 所有事實請自行查證（透過檔案系統、git、gh），大範圍搜尋可使用子代理人（subagents）。只將需要決策的事項帶給我。
- 分輪向我提出決策問題。為每個問題編號，提供你的建議答案，並將問題設計成回答「yes」即可接受。若某個問題取決於尚未決定的問題，請留待下一輪再問。
- 在我於步驟 3 核准計畫之前，僅限讀取操作。
- 機密資料保持原狀：不要讀取 .env 及其他機密檔案。

## 步驟 1：盤點儲存庫

找出我主目錄下的所有 git 儲存庫，略過相依套件資料夾。
為每個儲存庫記錄其路徑、遠端（remote）、可見度（公開或私人）以及最後一次提交日期。

在第一輪中，詢問：
- Home Repo 要指向哪些儲存庫（建議納入近期有提交紀錄的儲存庫）
- 它要存放在哪裡，以及它是新建的還是現有的儲存庫（建議在其他儲存庫旁邊建立一個新的私人儲存庫）
- 它是個人使用還是與團隊共用
- 我的開發環境（harness）在工作階段開始時會載入哪個檔案：AGENTS.md、CLAUDE.md 還是兩者皆載入（根據我的設定顯示提出建議）

當找到的每個儲存庫都已標記納入或排除，且其他三個問題都已獲得解答時，即完成此步驟。

## 步驟 2：盤點共用素材

在選定的儲存庫以及我的使用者層級 skill 資料夾（例如 ~/.claude/skills）中，列出每一個 skill（包含 SKILL.md 的資料夾）、每一個 AGENTS.md 與 CLAUDE.md，以及每一份為代理人撰寫的文件：程式設計規範、詞彙表、ADR（架構決策紀錄）。

將每個項目分類到以下其中一個類別：
- shared：跨儲存庫皆適用的共用項目
- duplicate：出現在多個地方的相同項目；比對各複本差異並標記最新版本
- repo-specific：僅與單一儲存庫的程式碼、指令或領域相關
- installed：來自已發佈的 skills 儲存庫或市集（marketplace）

當每個項目都已歸入唯一一個類別時，即完成此步驟。

## 步驟 3：確認計畫

顯示一張表格，列出每個項目、它目前的位置以及目標位置：
- shared 與 duplicate：移至 Home Repo，僅保留一份最新版本
- repo-specific：留在原儲存庫中
- installed：維持已安裝狀態

在表格下方，顯示 Home Repo 的 AGENTS.md：一段簡短介紹，接著是一個「Other Repos」區塊，每個儲存庫對應一條指標：

  <name> (<what it is>): <local path>. Clone from <remote> if missing.

在需要提示的儲存庫加上說明，例如「read its AGENTS.md first」。
若超過約 20 個儲存庫，請依領域將指標分組到各別的檔案中，並改為指向那些檔案。

在後續幾輪中解決尚未確定的項目。當我核准表格與 AGENTS.md 時，即完成此步驟。

## 步驟 4：套用計畫

1. 建立 Home Repo 及其 AGENTS.md。如果我的開發環境會載入不同的檔案，請新增該檔案作為指向 AGENTS.md 的單行指標。
2. 將每個共用項目複製進來，完整保留 skill 資料夾。
3. 在每個子儲存庫中，於新的本機分支上移除已移出的複本。保留儲存庫專屬的素材。
4. 在 Home Repo 中提交變更。是否推送（push）由我決定。

當表格中的每一列都已套用時，即完成此步驟。回報每一列的執行結果、你在各個儲存庫建立的分支，以及任何略過的項目與原因。
```

## 常見問題

### 內容

**Home Repo 裡要放什麼？**
你跨儲存庫使用的 skills、包含指標的 AGENTS.md、引導檔案（steering files），以及共用文件，例如程式設計規範、詞彙表與影響整個系統的決策。程式設計規範是最值得優先共用的文件：一套通用的規範可以跨專案套用。Home Repo 也可以存放一個小型的 Markdown 文件 wiki 以及相關工具。

**各個儲存庫裡要保留什麼？**
任何僅適用於該儲存庫的內容：它自己的 AGENTS.md、建置與測試指令、該儲存庫專屬的文件。Home Repo 會指向它。程式碼留在原地，每個儲存庫也各自保留其歷史紀錄、遠端與議題追蹤器（issue tracker）。

**為什麼用儲存庫，而不是 `~/.claude/skills`？**
理想的最終狀態是每個人都使用相同的 skills，並將它們保存在專案中。使用者資料夾只是達成該目標前的權宜之計。Home Repo 本身就是一個專案：它的 skills 透過 git 進行版本控制，且團隊可以共同分享。

**AGENTS.md 還是 CLAUDE.md？**
本指南使用 AGENTS.md。請將指標放在你的開發環境（harness）於工作階段開始時會載入的任何檔案中。Claude Code 載入的是 CLAUDE.md。
### 導覽指標

**指標長什麼樣子？**
每個儲存庫佔一行，寫明儲存庫名稱與它的所在位置：

```md
For skills, clone mattpocock/skills to ~/repos/skills.
For Sandcastle, clone mattpocock/sandcastle to ~/repos/sandcastle
```

在需要提示的儲存庫加上說明：

```md
## Other Repos

Storefront (Next.js app): ~/repos/acme/storefront. Clone from git@github.com:acme/storefront.git if missing.
Payments API: ~/repos/acme/payments-api. Read its AGENTS.md before changing it.
AI Hero: ~/repos/ai/ai-hero (git pull to view latest, likely out of date)
```

**代理人會複製儲存庫，還是使用磁碟上已有的複本？**
兩者皆可。如果儲存庫已經位於指標指定的路徑，代理人就會在該處工作；如果沒有，代理人就會將它複製到那裡。有些設定則會把儲存庫複製到 Home Repo 裡面，並將它們加入 gitignore。

### 跨儲存庫協作

**工作階段從哪裡開始？**
在 Home Repo 中開始，而不是在單一儲存庫裡面。這裡也是反覆確認（grill）跨儲存庫功能的最佳地點。

**Worktrees 要怎麼搭配使用？**
每個儲存庫只複製一次。每個功能在該複本內建立一個 worktree，這樣多個代理人就能同時在同一個儲存庫中工作。

**議題（issues）要發在哪裡？**
代理人可以存取每個儲存庫的議題追蹤器，因此能將它們整合起來理解。讓它將每個議題建立在最合適的儲存庫中即可。

**團隊可以共用一個 Home Repo 嗎？**
可以。對團隊而言，Home Repo 就是你們共同分享的資源，每個人都在裡面執行自己的代理人。

### 規模與替代方案

**它能處理多少個儲存庫？**
大約 20 個儲存庫運作起來都沒問題。到了約 400 個時，每個儲存庫一條指標會讓代理人面臨過多決策。請改用[漸進式揭露（progressive disclosure）](https://www.aihero.dev/ai-coding-dictionary/progressive-disclosure)：每個業務領域指向一個檔案，並在該檔案中列出該領域的儲存庫。

```md
## Other Repos

Billing (invoices, payments, tax): see repos/billing.md
Storefront (web and mobile apps): see repos/storefront.md
Internal tools: see repos/internal.md
```

到了數千個儲存庫的規模時，skills 的使用者眾多，改用 skills 市集會更合理。

**我應該使用 git submodules 嗎？**
可以。在 5 到 10 個儲存庫的規模下，submodules 風格的設定沒什麼問題。但純文字指標不用 submodules 也能達到同樣的效果。

**它與 monorepo 有什麼關係？**
當你可以採用 monorepo 時，它是很好的選擇。當你無法採用時——例如混合了公開與私人儲存庫，或你的團隊不願導入 monorepo——Home Repo 就能取代它。

### 工具與 CI

**我需要 CLI 或其他工具嗎？**
不需要。AGENTS.md 中的指標加上你現有的工具就足以開始了。之後，Home Repo 會是存放工具的好地方，例如將代理人連接到外部服務的 CLI，並將它所需的環境變數保存在同一個儲存庫中。

**這在 CI 中也能運作嗎？**
可以。在[軟體工廠（software factory）](https://www.aihero.dev/ai-coding-dictionary/software-factory)中，把 Home Repo 放進[沙盒（sandbox）](https://www.aihero.dev/ai-coding-dictionary/sandbox)，它就會在需要時複製其他儲存庫。執行工廠的程式碼可以放在 Home Repo 中，或放在它所指向的其中一個儲存庫裡。

---

[翻譯自 AI Hero](https://www.aihero.dev/the-home-repo-pattern)
