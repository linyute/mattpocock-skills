# Git 主機

> 調查於 2026-10，不保證為最新。請用它來掌握概況，然後自行研究目前的選項：產品、價格、限制與測試版變動很快。

## 類型

### 一體式平台

git 主機與工單追蹤器、作為協調器的 CI 系統，以及託管的執行器綁在一起，全都共用一個事件串流與一套權限模型。一個產品就填補了 git 主機、工單追蹤器、協調器與執行器，其 CI 執行頁面通常也涵蓋了可觀測性平台。每個 PR、審查、標籤與檢查事件既是 webhook 也是原生觸發條件，因此這種類型擁有最豐富的觸發條件目錄。

**適合選用的情況**：工廠剛起步、程式碼已經放在那裡，或使用者想要一張帳單、一組登入。這就是 [SKILL.md](SKILL.md) 中的「全部放在 GitHub」設計。這些供應商也推出自己的代理程式，它們若不是與使用者的執行互相競爭，就是成為其中之一。

- [GitHub](https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api)：預設選擇；Issues、Actions、Apps 與最大的整合生態系。
- [GitLab](https://about.gitlab.com/pricing/)：議題、合併請求、CI/CD 與執行器合為一個產品，SaaS 或自行管理。

### 套件式 git 主機

git 主機作為更廣泛套件中的一個模組販售，其工單追蹤器是同系列的產品（Jira、Azure Boards），以連結與 webhook 結合。追蹤器事件從第二個串流抵達，因此協調器要結合兩個事件來源。

**適合選用的情況**：組織已在使用該套件，且其人員都在 Jira 或 Azure Boards 中工作。工廠繼承該追蹤器作為它的人類介面。

- [Bitbucket Cloud](https://support.atlassian.com/bitbucket-cloud/docs/api-request-limits/)：Atlassian 的 git 主機，搭配 Jira 與 Bitbucket Pipelines。
- [Azure DevOps (Azure Repos)](https://learn.microsoft.com/en-us/azure/devops/integrate/concepts/rate-limits)：Repos、Boards、Pipelines 與 Entra 身分識別在同一個組織中，因此填補了全部四個位置。
- [AWS CodeCommit](https://aws.amazon.com/blogs/devops/aws-codecommit-returns-to-general-availability/)：具有 IAM 身分識別的純 git 主機；需搭配外部追蹤器與 CI。

### 自行託管的 git 主機

使用者在自己的基礎結構上執行的 git 主機，通常與協調器和執行器位於同一個網路。速率限制由操作者設定，因此上限就是硬體。使用者要為它填補的每個位置負責升級、備份與正常運作時間。

**適合選用的情況**：程式碼必須留在地端或隔離網路（air-gapped）、使用者想要零席位成本，或 SaaS API 預算限制了繁忙的工廠。Forgejo 與 Gitea 適合小型團隊，並內含議題以及與 GitHub Actions 相容的 CI；自行管理的 GitLab 與 GitHub Enterprise Server 適合組織，並保留其 Apps 與服務帳戶。

- [Forgejo](https://forgejo.org/2026-10-release-v17-0/)：社群治理、輕量，帶有 Forgejo Actions。
- [Gitea](https://about.gitea.com/)：輕量，帶有 Gitea Actions；也有託管版本販售。
- [自行管理的 GitLab](https://about.gitlab.com/install/) 與 [GitHub Enterprise Server](https://docs.github.com/en/enterprise-server@latest)：在使用者自己的基礎結構上的完整平台。

### 審查優先與去中心化的 git 主機

審查模型偏離分支加 PR 形態的 git 主機：每個提交的修補集（patchset）搭配投票標籤，或在使用者營運的節點之間聯邦化的儲存庫。大多數工廠工具都假設使用 PR，因此預期要自行建構更多銜接程式碼。在 Gerrit 中，自動化檢查執行會從機器人帳戶投下 `Verified` 票，人類則投下 `Code-Review` 票。

**適合選用的情況**：使用者的團隊已經這樣審查，或重視聯邦化勝過生態系。

- [Gerrit](https://www.gerritcodereview.com/)：帶有標籤投票的修補集審查；Android 與 Chromium 的模式。
- [Tangled](https://blog.tangled.org/ci/)：建立在 AT Protocol 上的 git 託管，具有堆疊式 PR 與自己的 CI 執行器。

### 代理程式原生的 git 主機

以代理程式作為主要作者而建構的新 git 主機：高提交吞吐量、以伺服器端讀取取代複製，以及逐代理程式歸屬。整個類型都還很早期（截至 2026-10），因此閘門與速率限制可能尚未公布：請詢問供應商。

**適合選用的情況**：工廠針對一個大型儲存庫執行許多並行的執行，且複製時間或 API 限制佔主導。在單一儲存庫的鏡像上試行其中一個，並保留 GitHub 作為後備。

- [Cursor Origin](https://cursor.com/origin)：來自 Graphite 團隊，具有 GitHub 同步，以及已簽署的 PR、審查與推送 webhook。
- [GitLab next-gen SCM](https://about.gitlab.com/blog/gitlab-next-gen-scm/)：重建的 GitLab 後端，具有免複製的代理程式 API。

### 供執行使用的 git 儲存

無介面、API 優先、可大量（以千計）建立的 git 儲存庫：分支、提交與差異，沒有 PR、審查或閘門。它們只填補一半的位置，並為每次執行鑄造短效的逐儲存庫權杖。

**適合選用的情況**：執行需要便宜的逐次執行暫存儲存庫或分叉（每張工單一個分叉、代理程式的工作狀態），而 PR 仍然落在上述類型中的完整 git 主機上。

- [Cloudflare Artifacts](https://www.cloudflare.com/product/artifacts/)：建立在 Workers 上與 git 相容的儲存；每個任務分叉一個基準。
- [Pierre code.storage](https://code.storage/docs)：具有暫時性分支的白標 git API。

## 進一步研究

依下列問題檢查每個候選項：

1. **觸發條件**：哪些事件（PR 開啟、推送、審查送出、標籤新增、檢查完成）會以 webhook 形式送達協調器，且遞送是否經過簽署？
2. **身分識別**：一次執行能否以專用的機器人或應用程式身分識別行動？這能讓執行可追溯、讓自動化審查執行能核准由另一個身分識別撰寫的 PR，並決定一次執行自己的推送是否會觸發下一次執行。
3. **閘門**：必要檢查、必要核准與分支保護，在使用者的方案與儲存庫可見度下是否可用，機器人能否位於略過清單上？
4. **速率限制**：每個執行器上的每次執行共用多少 API 預算，以什麼為單位（安裝、權杖、使用者、工作區），以及它如何擴展？
5. **填補的位置**：同一個產品涵蓋了工單追蹤器、協調器、執行器與可觀測性平台中的哪幾個？

請在第一手來源中尋找答案：REST API 與 webhook 參考、速率限制頁面、定價與方案比較頁面、存取權杖或應用程式文件，以及變更記錄或版本說明。

最快過時的內容：測試版與預覽版狀態（整個代理程式原生與 git 儲存類型）、速率限制數字、哪個方案解鎖閘門，以及收購、關閉與重新開放之後的可用性。例如截至 2026-10，AWS CodeCommit 已重新對新客戶開放，而 Bitbucket Data Center 僅以與 Cloud 搭配的混合授權販售。

## 持久的陷阱

在設計依賴它們之前，請驗證每一項是否仍然成立。

- **GitHub `GITHUB_TOKEN` 會終止鏈結。** 由內建 Actions 權杖引發的事件不會啟動新的工作流程執行（`workflow_dispatch` 與 `repository_dispatch` 除外），因此以它推送的執行會悄悄地讓下一次執行停止。從第一天起就為執行提供 GitHub App 身分識別。
- **閘門經常位於付費方案之後。** 截至 2026-10，私有儲存庫上的 GitHub ruleset 需要 Pro、Team 或 Enterprise，GitLab 核准規則需要 Premium，強制執行的 Bitbucket 合併檢查需要 Premium。
- **速率限制是逐身分識別的，而機器人的類型會改變它們。** 截至 2026-10，GitHub App 安裝每小時可有 5,000 次請求，而 `GITHUB_TOKEN` 為 1,000 次；Bitbucket 使用者權杖維持基本速率，而存取權杖會擴展；Azure DevOps 會隨機器人的存取層級提高其預算。
- **套件式追蹤器意味著兩個事件串流。** 協調器要自行結合 git 主機與工單追蹤器的事件。
