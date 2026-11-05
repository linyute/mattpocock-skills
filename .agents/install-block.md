# 標準安裝區塊

一種安裝說法，一種措辭。`README.md`、`.changeset/*` 以及 `docs/` 下的每個頁面都必須說**這個**，不能有其他內容。請先在這裡修改，再向外傳播。

## 優先使用受管理的安裝

優先採用會自行更新的安裝方式。只有對沒有此類安裝方式的代理程式，才退而使用標示為「手動更新」的 skills.sh。只有在不需使用者執行任何命令即可更新時，才稱某條路徑為受管理的。將任何一次性選擇加入的設定放在其安裝命令旁邊。絕不承諾「即時」。

Claude Code 從其官方市集 `claude-plugins-official` 安裝。其他所有受管理的路徑都從此儲存庫自己的市集安裝，即 `.claude-plugin/marketplace.json` 與 `plugin.json`。這些路徑只有在 `plugin.json` 中的 `version` 變更時才會重新安裝。Release 工作流程會執行 `npm run version`，它會從 `package.json` 複製該欄位，因此使用者會在「chore: version skills」PR 合併時取得發行版本。

| 代理程式 | 路徑 | 會自行更新嗎？ |
| ------------- | -------------------------------- | ---------------------------------------------------------------- |
| Claude Code   | `@claude-plugins-official`       | 是，預設如此                                                  |
| Codex         | `@mattpocock` 市集        | 是，於啟動時，預設如此                                      |
| Copilot CLI   | `@mattpocock` 市集        | 是，在一次性設定 `autoUpdate: true` 之後                         |
| VS Code       | Chat: Install Plugin From Source | 是，每日，預設如此                                           |
| Gemini CLI    | `gemini skills install`（複製） | 否。Gemini 擴充功能需要扁平的 `skills/<name>/` 版面配置 |
| 其他所有代理程式 | skills.sh                        | 否。請執行 `npx skills update`，並為新技能重新執行 `add`     |

來源（2026-10-08）：Codex `core-plugins/src/manager.rs`；Copilot [cli-config-dir-reference](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-config-dir-reference)；VS Code `pluginAutoUpdate.ts`；Gemini `skillLoader.ts`。

尚無人針對此儲存庫執行過 Auggie、Droid、Qwen 或 Goose，因此在有人執行之前，它們仍使用 skills.sh。

## Claude Code

<canonical-block name="claude-code">

```bash
claude plugin install mattpocock-skills@claude-plugins-official
```

預設會自行更新。

</canonical-block>

## Codex

<canonical-block name="codex">

```bash
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock
```

於啟動時自行更新。

</canonical-block>

## GitHub Copilot（CLI 與 VS Code）

請使用市集，而不是 `copilot plugin install mattpocock/skills`。Copilot 已棄用直接儲存庫安裝，且它們無法自動更新。`extraKnownMarketplaces` 項目遵循文件記載的結構描述，但尚無人執行過。

<canonical-block name="copilot">

```bash
copilot plugin marketplace add mattpocock/skills
copilot plugin install mattpocock-skills@mattpocock
```

然後，一次性地加入 `~/.copilot/settings.json`：

```json
{
  "extraKnownMarketplaces": {
    "mattpocock": { "source": { "source": "github", "repo": "mattpocock/skills" }, "autoUpdate": true }
  }
}
```

在 VS Code 中，執行 **Chat: Install Plugin From Source** 並輸入 `https://github.com/mattpocock/skills`。它會每日更新。

</canonical-block>

## Gemini CLI

Gemini 不會讀取 `.claude-plugin`，而且 `--path` 只接受一個分類資料夾。每個推廣的分類資料夾安裝一次，剛好就是推廣的那一組（27 個技能，2026-10-07 驗證）。

<canonical-block name="gemini">

```bash
gemini skills install https://github.com/mattpocock/skills.git --path skills/engineering
gemini skills install https://github.com/mattpocock/skills.git --path skills/productivity
```

重新執行這兩個命令即可更新。

</canonical-block>

## 其他所有代理程式，或可編輯的檔案（skills.sh）

`-a` 會預先選取代理程式。註解中的每個代理程式都在 2026-10-07 執行過。比起代理程式自己的儲存庫安裝程式（例如 `amp skill add` 或 `pi install git:…`），請優先使用 skills.sh，因為那些也會拉入 `misc/` 與 `in-progress/`。`npx skills update` 會略過自 `add` 之後上游新增的技能，所以此區塊告訴使用者重新執行 `add`。

<canonical-block name="other-agents">

```bash
npx skills@latest add mattpocock/skills -a <agent>  # cursor, opencode, devin, windsurf, amp, pi; 省略 -a 即可自行選擇
```

當安裝程式詢問要取用哪些技能時，請包含 `setup-matt-pocock-skills`。若要更新，請執行 `npx skills@latest update`，並重新執行 `add` 以取得新技能。

</canonical-block>

凡是單獨指名某一個技能的地方，都使用單一技能形式。`docs/` 頁面不使用此區塊，因為 ai-hero 會在頁面本文上方呈現安裝小工具。請見 [writing-docs.md](./writing-docs.md)。

<canonical-block name="skills-sh-one-skill">

```bash
npx skills@latest add mattpocock/skills --skill=<name>
```

```bash
npx skills@latest update <name>
```

</canonical-block>

`skills@latest` 是各處釘選的寫法。

## 兩條路徑互斥

外掛程式是你訂閱的、受管理的唯讀套組。skills.sh 寫入的是你擁有並可編輯的檔案。兩者都安裝會讓使用者每個技能都有兩份：務必說「擇一」。
