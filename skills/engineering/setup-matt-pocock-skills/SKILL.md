---
name: 'setup-matt-pocock-skills'
description: '為工程技能設定此儲存庫：設定其議題追蹤器、分流標籤詞彙，以及領域文件的配置。在首次使用其他工程技能之前執行一次。'
disable-model-invocation: true
---

# 設定 Matt Pocock 的技能

建立工程技能所假設的每個儲存庫設定：

- **議題追蹤器**：議題所在之處（預設為 GitHub；也內建支援本機 markdown）
- **分流標籤**：五種標準分流角色所使用的字串
- **領域文件**：`GLOSSARY.md` 與 ADR 的所在位置，以及讀取它們的使用者規則

這是由提示驅動的技能，而不是確定性的指令碼。探索、呈現你的發現、與使用者確認，然後才寫入。

## 流程

### 1. 探索

檢視目前的儲存庫以了解其起始狀態。讀取現有的任何內容；不要假設：

- `git remote -v` 與 `.git/config`：這是 GitHub 儲存庫嗎？是哪一個？
- 儲存庫根目錄的 `AGENTS.md` 與 `CLAUDE.md`：兩者是否存在？其中是否已有 `## Agent skills` 區段？
- 儲存庫根目錄的 `GLOSSARY.md` 與 `GLOSSARY-MAP.md`，以及舊版的 `CONTEXT.md` / `CONTEXT-MAP.md`。如果舊版檔案存在，提議用 `git mv` 把它改成 `GLOSSARY` 名稱，並在 `docs/agents/domain.md` 中改寫這些名稱。
- `docs/adr/` 與任何 `src/*/docs/adr/` 目錄
- `docs/agents/`：此技能先前的輸出是否已存在？
- `.scratch/`：表示本機 markdown 議題追蹤器慣例已在使用的跡象
- 是否已安裝 `triage` 技能？（與本技能並列的 `triage` 技能資料夾，或你可用技能中的 `triage`。）這決定 B 區段是否要執行。
- Monorepo 的跡象：`pnpm-workspace.yaml`、`package.json` 中的 `workspaces` 欄位，或帶有自己 `src/` 且已有內容的 `packages/*`。這些只出現在真正龐大的多套件儲存庫；沒有它們代表單一脈絡，而幾乎所有儲存庫都是如此。

### 2. 呈現發現並詢問

摘要現有與缺少的內容。然後依序處理各區段。一個區段、一個答案，然後下一個。

每個區段以建議答案開頭，讓使用者能用一個字接受。只有在選擇確實有分歧時才給一行說明；如果探索已經決定了結果，就完全跳過該區段（`triage` 未安裝時跳過 B 區段，沒有 monorepo 時跳過 C 區段）。

**A 區段：議題追蹤器。**

> 說明：「議題追蹤器」是此儲存庫議題所在之處。像 `to-tickets`、`triage` 與 `to-spec` 這類技能會對它讀取與寫入。它們需要知道該呼叫 `gh issue create`、在 `.scratch/` 下寫一個 markdown 檔案，還是遵循你描述的其他工作流程。請選擇你實際上為此儲存庫追蹤工作的地方。

預設立場：這些技能是為 GitHub 設計的。如果 `git remote` 指向 GitHub，就提議 GitHub。如果 `git remote` 指向 GitLab（`gitlab.com` 或自行代管的主機），就提議 GitLab。否則（或使用者偏好時），提供：

- **GitHub**：議題存在於儲存庫的 GitHub Issues（使用 `gh` CLI）
- **GitLab**：議題存在於儲存庫的 GitLab Issues（使用 [`glab`](https://gitlab.com/gitlab-org/cli) CLI）
- **本機 markdown**：議題以檔案形式存在於此儲存庫的 `.scratch/<feature>/` 下（適合個人專案或沒有遠端的儲存庫）
- **其他**（Jira、Linear 等）：請使用者用一段話描述工作流程；此技能會把它記錄為自由格式的文字

把選擇記錄在 `docs/agents/issue-tracker.md`。GitHub 與 GitLab 範本帶有「以 PR 作為請求入口」的旗標，預設為**關閉**。保持關閉，且不要提起：想把外部 PR 放進分流佇列的使用者，之後可以在檔案中切換該旗標。

GitHub 或 GitLab 追蹤器需要可連線的儲存庫。當使用者選了其中之一，而沒有任何 `git remote` 指向該主機時，請向他們取得儲存庫 URL 並設定好（必要時 `git init`，`git remote add origin <url>`），再繼續進行。完成的標準是在此目錄內執行 `gh repo view` / `glab repo view` 能印出該專案；如果不行，就停下來告訴使用者缺少什麼。

**B 區段：分流標籤詞彙。** 如果 `triage` 技能未安裝（探索已告訴你），就完全跳過此區段，因為未安裝的技能不需要標籤。

如果已安裝，只問一個問題：

> 你要保留預設的分流標籤嗎？（建議：**是**）

預設是五種標準角色，每個標籤字串都等於其名稱：`needs-triage`、`needs-info`、`ready-for-agent`、`ready-for-human`、`wontfix`。回答**是**時，原樣寫入。只有在使用者說不要時（通常是因為他們的追蹤器已使用其他名稱，例如以 `bug:triage` 代表 `needs-triage`），才收集覆寫設定，讓 `triage` 套用既有標籤，而不是建立重複的標籤。

**C 區段：領域文件。** 預設為**單一脈絡**（儲存庫根目錄有一個 `GLOSSARY.md` + `docs/adr/`）。這適合幾乎所有儲存庫；不必詢問就寫入。

只有在探索發現 monorepo 跡象時，才提供**多脈絡**（根目錄的 `GLOSSARY-MAP.md` 指向各脈絡的 `GLOSSARY.md` 檔案）。然後確認他們想要哪種配置。

### 3. 確認與編輯

向使用者展示以下內容的草稿：

- 要加入 `CLAUDE.md` / `AGENTS.md` 中被編輯那一個的 `## Agent skills` 區塊（選擇規則見步驟 4）
- `docs/agents/issue-tracker.md`、`docs/agents/domain.md` 與 `docs/agents/triage-labels.md` 的內容（最後一個僅在已安裝 `triage` 時）

在寫入之前讓他們編輯。

### 4. 寫入

**選擇要編輯的檔案：**

- 如果 `CLAUDE.md` 存在，就編輯它。
- 否則如果 `AGENTS.md` 存在，就編輯它。
- 如果兩者都不存在，詢問使用者要建立哪一個；不要替他們選。

當 `CLAUDE.md` 已存在時，絕不要建立 `AGENTS.md`（反之亦然）；一律編輯已經存在的那一個。

如果所選檔案中已有 `## Agent skills` 區塊，就就地更新其內容，而不是附加重複的區塊。不要覆寫使用者對周圍區段所做的編輯。

該區塊：

```markdown
## Agent skills

### Issue tracker

[議題追蹤位置的一行摘要]。請見 `docs/agents/issue-tracker.md`。

### Triage labels

[標籤詞彙的一行摘要]。請見 `docs/agents/triage-labels.md`。

### Domain docs

[配置的一行摘要："single-context" 或 "multi-context"]。請見 `docs/agents/domain.md`。
```

只有在已安裝 `triage` 且 B 區段已執行時，才包含 `### Triage labels` 子區塊並寫入 `docs/agents/triage-labels.md`。若未安裝，兩者都省略。

當 B 區段在 GitHub 或 GitLab 上執行時，建立追蹤器缺少的每個已設定標籤（`gh label create` / `glab label create`）。

然後以此技能資料夾中的種子範本為起點，寫入文件檔案：

- [issue-tracker-github.md](./issue-tracker-github.md)：GitHub 議題追蹤器
- [issue-tracker-gitlab.md](./issue-tracker-gitlab.md)：GitLab 議題追蹤器
- [issue-tracker-local.md](./issue-tracker-local.md)：本機 markdown 議題追蹤器
- [triage-labels.md](./triage-labels.md)：標籤對應（僅在已安裝 `triage` 時）
- [domain.md](./domain.md)：領域文件使用者規則 + 配置

對於「其他」議題追蹤器，根據使用者的描述從頭撰寫 `docs/agents/issue-tracker.md`。

### 5. 完成

告訴使用者設定已完成，以及哪些工程技能現在會讀取這些檔案。提醒他們之後可以直接編輯 `docs/agents/*.md`；只有在想切換議題追蹤器或從頭重來時，才需要重新執行此技能。
