技能依儲存桶資料夾組織於 `skills/` 之下：

- `engineering/`：日常程式碼工作
- `productivity/`：日常非程式碼的工作流程工具
- `misc/`：保留但很少使用，不加以推廣
- `in-progress/`：測試版：刻意公開、希望獲得回饋，不隨外掛發行
- `deprecated/`：已不再使用

`engineering/` 或 `productivity/`（**被推廣的**儲存桶）中的每個技能，都必須在頂層 `README.md` 中有所參照，並在 `.claude-plugin/plugin.json` 的 `skills` 陣列中有一個項目（Claude Code 外掛恰好發行被推廣的那一組）。`misc/`、`in-progress/` 與 `deprecated/` 中的技能則不得出現在這兩者之中。

安裝指令逐字複製自 [.agents/install-block.md](./.agents/install-block.md)。`.claude-plugin/marketplace.json` 是本儲存庫自己的市集。除 Claude Code 之外的每個代理都從它安裝以取得自動更新，而 Claude Code 使用 `claude-plugins-official`。在動到任一清單檔之後，請執行 `claude plugin validate . --strict`。[ADR 0002](./.agents/adr/0002-ship-as-a-claude-code-plugin.md) 記錄了原因。

頂層 `README.md` 中的每個技能項目，都必須將技能名稱連結到其 `SKILL.md`。

每個儲存桶資料夾都有一份 `README.md`，列出該儲存桶中的每個技能與一行描述，並將技能名稱連結到其 `SKILL.md`。被推廣儲存桶的 `README.md` 與頂層 `README.md` 會將項目分為**使用者呼叫**與**模型呼叫**；未被推廣的儲存桶 `README.md`（`misc/`、`in-progress/`）則使用扁平清單。

`engineering/` 與 `productivity/` 中的技能還有一個供人閱讀的文件頁面，位於 `docs/<bucket>/<skill-name>.md`（文件樹鏡射 `skills/` 之下的這兩個儲存桶資料夾）。無論儲存桶為何，發佈的 URL 都是 `https://aihero.dev/skills-<skill-name>`：文件路徑只是儲存庫的組織方式。當你新增、重新命名，或變更 `engineering/` 或 `productivity/` 中技能的行為時，請依照 [.agents/writing-docs.md](./.agents/writing-docs.md) 建立或重新同步它的文件頁面。完成的頁面包含四個章節：**功能說明**、**何時使用**、**常見問題**與**運作良好的跡象**。`writing-docs.md` 持有範本、章節順序，以及尋找問題的地方。未被推廣儲存桶（`misc/`、`in-progress/`、`deprecated/`）中的技能**沒有**文件頁面。唯一的例外是被完全移除的推廣技能：它的頁面會保留，並標示為已封存（參見 `writing-docs.md`）。

每個 `SKILL.md` 不是由使用者呼叫（`disable-model-invocation: true` 加上 `agents/openai.yaml` 中的 `policy.allow_implicit_invocation: false`，只有人類能觸及），就是由模型呼叫（模型或使用者皆可觸及）。參見 [.agents/invocation.md](./.agents/invocation.md)。

[`ask-matt`](./skills/engineering/ask-matt/SKILL.md) 是對應每個使用者可觸及技能及其相互關係的路由器。與重新同步文件頁面相同的觸發條件也適用於它：每當你新增、重新命名、移除，或變更某個使用者可觸及技能在流程中的定位時，請重新閱讀 `ask-matt` 的 `SKILL.md` 並更新它，讓地圖保持準確：一個它從未提及的新技能，或一個它仍然導向的過時技能，就是說謊的路由器。

若要（重新）將 `deprecated/` 與 `misc/` 之外的每個技能連結到本機駕馭環境的技能目錄（`~/.claude/skills`、`~/.agents/skills`），請執行 `scripts/link-skills.sh`。每個項目都是指向本儲存庫的符號連結，因此 `git pull` 能讓已安裝的技能保持最新；在新增、移除或重新命名技能之後，請重新執行該指令碼。

本儲存庫的散文中任何地方都不得使用破折號（em-dash）（`SKILL.md` 檔案、文件、`README.md`、`CHANGELOG.md`、ADR、changeset、程式碼註解）。凡是句子想用破折號之處，就改寫它，依句子真正需要的，使用逗號、冒號、句點、括號或連接詞；絕不要盲目地替換字元。

每個派遣子代理的技能，都要說明以全新的上下文視窗啟動它。某些駕馭環境（例如 Codex）預設會分叉父對話，而分叉會繼承父代理的上下文，這正是子代理原本要擺脫的東西。

## 代理技能

### 分流標籤

標準名稱，不變。參見 `docs/agents/triage-labels.md`。議題依據 [`SCOPE.md`](./SCOPE.md) 進行判斷。
