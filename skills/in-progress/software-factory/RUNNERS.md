# 執行器（Runners）

> 調查於 2026-10，不保證為最新。請用它來掌握概況，然後自行研究目前的選項：產品、價格、限制與測試版變動很快。

執行器是**用完即棄的**：每次執行都從一台全新的機器開始，且不留下任何東西。有五種類型可以填補這個位置。它們的差別主要在於誰擁有代理程式迴圈、誰擁有機器：

| 類型 | 代理程式迴圈 | 機器 | 同時填補 |
| --- | --- | --- | --- |
| CI 執行器 | 你的，位於 CI 作業內 | CI 供應商的，或你的 | 協調器、可觀測性平台 |
| MicroVM API | 你的，位於協調器或執行器上 | 供應商的 | 無 |
| 套裝代理程式平台 | 供應商的 | 供應商的 | 部分協調器、可觀測性平台 |
| 自帶工作者（Bring-your-own worker） | 供應商的 | 你的 | 部分協調器、可觀測性平台 |
| 自有 VPS 或容器 | 你的 | 你的 | 無 |

執行器的選擇是依每次執行而定：審查執行使用便宜的 CI 執行器，實作者執行使用 microVM，是很常見的設計。

## CI 執行器

每個 CI 作業一台全新的 VM 或 pod，由 git 主機自己的工作流程引擎啟動；代理程式 CLI 是作業中的一個步驟。協調器以工作流程觸發條件（議題、PR、排程、手動派送）啟動一次執行，並以並行群組（concurrency group）防止兩次執行處理同一張工單。託管的執行器依其構成就是用完即棄的；自行託管的執行器則透過暫時性（ephemeral）模式達成，每個作業一個 pod，用完刪除。成本以分鐘計。

**適合選用的情況**：git 主機是 GitHub 或 GitLab，且所有觸發條件都是 git 主機事件或時鐘：工作流程檔案就是協調器，執行頁面就是可觀測性平台，因此一個產品就填補三個位置。

起點：
- [GitHub Actions](https://docs.github.com/en/actions/reference/limits)：全 GitHub 工廠的預設選擇；[定價](https://docs.github.com/en/billing/reference/actions-runner-pricing)。
- [Claude Code GitHub Action](https://code.claude.com/docs/en/github-actions)：將 Claude Code 作為工作流程步驟。
- [GitLab 託管執行器](https://docs.gitlab.com/ci/runners/hosted_runners/linux/)：每個作業一台暫時性 VM。
- [Actions Runner Controller](https://docs.github.com/en/actions/concepts/runners/actions-runner-controller)：自行託管，在使用者的 Kubernetes 上每個作業一個暫時性 pod。

## MicroVM API

一次 SDK 呼叫在大約一秒內建立一個隔離的 microVM（供應商稱為「sandbox」）；協調器對它執行命令，或在其中啟動代理程式 CLI。成本以 vCPU 與 RAM 的每秒計算。協調器每次執行建立一個，結束時終止它，並設定逾時作為最後防線。供應商也販售持久性功能（暫停/恢復、快照、磁碟機）；工廠將它當作快取使用，並把執行之間的記憶存放在工單追蹤器、git 主機與協調器中。

**適合選用的情況**：工廠有自己的協調器（伺服器、佇列），且想要許多短暫、平行的執行，又不必管理機器。比較時請看最大執行時間長度、並行上限，以及等待模型的時間是否計費：截至 2026-10，Vercel 只對作用中的 CPU 計費，因此在那裡等待模型的時間幾乎免費。

起點：[E2B](https://e2b.dev/pricing)、[Daytona](https://www.daytona.io/pricing)、[Modal Sandboxes](https://modal.com/docs/guide/sandboxes)、[Vercel Sandbox](https://vercel.com/docs/vercel-sandbox/pricing)。

## 套裝代理程式平台

一個內含執行器的託管程式碼撰寫代理程式：供應商為每次執行佈建一台全新的 VM 或容器，在那裡執行自己的代理程式迴圈，並推送一個分支或 PR。只有分支會留存。執行從 git 主機或工單追蹤器中的 @ 提及或指派、聊天訊息、排程或 HTTP 呼叫開始，因此該平台填補了大部分的協調器；它的逐字稿檢視則填補可觀測性平台。成本包含在席位或訂閱中，或依每次執行計費。

**適合選用的情況**：使用者想要最少的活動零件，且滿意該供應商的代理程式。請確認它的觸發條件涵蓋使用者的工單追蹤器。

起點：
- [Claude Code cloud](https://code.claude.com/docs/en/claude-code-on-the-web)，以及用於 cron、API 與 GitHub 事件觸發的[排程任務](https://code.claude.com/docs/en/routines)。
- [Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)：API 優先；針對某個環境建立一次執行並串流事件。
- [Codex cloud](https://developers.openai.com/codex/cloud)：每個任務一個容器。
- [Copilot coding agent](https://docs.github.com/en/copilot/concepts/agents/coding-agent/about-coding-agent)：將議題指派給 Copilot；它的執行器是 GitHub Actions 執行器。

## 自帶工作者（Bring-your-own worker）

套裝平台保有它的代理程式迴圈與執行佇列，但工具呼叫在使用者託管的工作者上執行。工作者向供應商發出外送輪詢、領取一次執行、執行它，然後結束：與自行託管的 CI 執行器形態相同。用完即棄是使用者的責任：在 Kubernetes 或 microVM API 下執行工作者，讓每次執行都獲得全新的磁碟。成本是供應商的席位或用量，加上使用者的機器。

**適合選用的情況**：使用者想要套裝代理程式，但執行必須連到私有網路、把資料保留在使用者的機器上，或使用自訂硬體。

起點：[Claude Code 自行託管環境](https://code.claude.com/docs/en/self-hosted-environments)、[Cursor 自行託管集區](https://cursor.com/docs/cloud-agent/self-hosted-pool)、[ARC 上的 Copilot coding agent](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/coding-agent/customize-the-agent-environment)。

## 自有 VPS 或容器

使用者租用或執行的一台機器，每次執行使用一個全新的容器（或機器）：機器可能存活數月，容器只存活一次執行。最大執行時間長度就是協調器設定的任何期限。用完即棄來自 `docker run --rm`、帶有 `ttlSecondsAfterFinished: 0` 的 Kubernetes Job，或結束時銷毀的機器；每個快取都放在下一次執行視為可有可無的路徑上。成本是固定月費，或執行期間每秒計費。

**適合選用的情況**：執行時間長、穩定或繁重，每小時成本佔主導，或已有伺服器託管協調器。

起點：[Fly Machines](https://docs.fly.io/machines/overview)（[定價](https://docs.fly.io/about/pricing)）、[Hetzner Cloud](https://www.hetzner.com/cloud/) 加 Docker、[Kubernetes Jobs](https://kubernetes.io/docs/concepts/workloads/controllers/job/)。

## 進一步研究

### 決定位置的問題

以工廠的執行情況為依據，逐一對照下列問題檢查每個候選項：

1. **協調器如何啟動一次執行？** 工作流程觸發條件、SDK 呼叫、@ 提及、HTTP 呼叫，或由工作者領取的供應商佇列。這符合設計中已指定的協調器嗎？
2. **最大執行時間長度與並行上限是多少？** 找出各方案層級的預設逾時與上限，以及達到上限時會發生什麼。拿它們與設計中最長的執行及最繁忙的突發情況相比。
3. **成本形態是什麼？** 每分鐘、每秒 vCPU 與 RAM、僅作用中 CPU、每次執行、每席位，或固定月費。等待模型的時間是否計費？模型 token 包含在價格內，還是另外計算？
4. **如何達成用完即棄？** 預設全新、暫時性旗標，或協調器自己的拆除。有哪些持久性功能，設計能否將它們限制在快取上？
5. **一次執行能連到什麼？** 私有網路存取、外送防火牆或允許清單、機密如何傳到執行器，以及還有誰能讀取它們。
6. **它還填補其他哪些位置？** 將它能讀取的觸發條件計為協調器的涵蓋範圍，並將它的執行頁面或逐字稿計為可觀測性平台的涵蓋範圍。

### 答案在哪裡

- 供應商的**限制或配額頁面**與**定價頁面**，優先於登陸頁面。
- 建立呼叫的 **SDK 或 API 參考**：它的逾時、生命週期與網路參數。
- 關於防火牆、允許清單與機密處理的**安全性或網路文件**。
- 關於測試版、預覽版與 GA 狀態，以及方案限制（Team、Enterprise）的**變更記錄或版本說明**。
- 對於 CI 執行器，git 主機的**計費文件**。

### 最快過時的內容

- **價格與免費額度。** 截至 2026-10，GitHub 曾宣布對自行託管的執行器收取每分鐘費用，之後又延後。
- **測試版、預覽版與搶先體驗狀態**，以及哪些方案可解鎖某項功能。截至 2026-10，Claude Managed Agents 與 Claude Code 自行託管環境都還在測試版。
- 各層級的**預設逾時與最大執行時間長度**。
- 套裝平台上的**觸發整合**：哪些工單追蹤器與聊天工具可以啟動一次執行。
- **啟動時間**，這是供應商的宣稱；若重要，請自行量測。

上述的類型特徵（誰擁有迴圈、誰擁有機器、它填補哪些位置）變化緩慢；請信任它們勝過這裡的任何數字。
