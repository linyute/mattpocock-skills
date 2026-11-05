## 功能說明

`setup-matt-pocock-skills` 針對一個儲存庫回答三個問題：議題存放在哪裡、分流標籤叫什麼名稱，以及領域文件放在哪裡。它將答案記錄為 `docs/agents/` 底下的 markdown 檔案。

這些檔案是各儲存庫之間唯一會不同的東西。技能本身在任何地方都完全相同。它們在執行時讀取 `docs/agents/issue-tracker.md`，並照其內容行事。這就是為什麼這套技能不受限於 GitHub，也是你從不需要編輯技能檔案來指向其他追蹤器的原因。以「將技能連結到自訂議題追蹤器」來呼叫它，對任何你能以程式方式連線的東西都有效，且不需要更動技能。

它是由提示驅動的技能，而非確定性的指令碼。它會讀取你的 `git remote`、`CLAUDE.md` 與 `GLOSSARY.md`，提出它的發現，並在寫入任何內容之前等待你確認。

## 何時使用

你需要輸入 `/setup-matt-pocock-skills` 來呼叫它；[代理程式（agent）](https://www.aihero.dev/ai-coding-dictionary/agent)不會自行使用它。它的 Metadata 刻意標記為不可呼叫，所以其他技能無法替你觸發它。

每個儲存庫使用一次，並在第一次使用任何其他工程技能之前執行。如果 [triage](https://aihero.dev/skills-triage)、[to-spec](https://aihero.dev/skills-to-spec)、[to-tickets](https://aihero.dev/skills-to-tickets) 或 [wayfinder](https://aihero.dev/skills-wayfinder) 開始猜測你的議題該放哪裡，或套用你的追蹤器沒有的標籤，就表示這個儲存庫尚未完成設定。你可以在專案進行到一半時於儲存庫中執行它。此技能會讀取已經存在的內容，所以不會失去先前的任何工作。

## 先決條件

它會寫入你執行它的儲存庫：

| 它寫入的內容 | 位置 |
| --- | --- |
| `issue-tracker.md` | `docs/agents/` |
| `domain.md` | `docs/agents/` |
| `triage-labels.md` | `docs/agents/`，僅在已安裝 `triage` 技能時 |
| 一個 `## Agent skills` 區塊 | `CLAUDE.md` 或 `AGENTS.md` 中已存在的那一個 |

你將這一切都以 markdown 提交。沒有使用者層級或全域模式。設定檔存在於儲存庫中，所以每個儲存庫都有自己的副本。

## 三項決定

每個段落一開始都會先給出建議的答案，並略過它的探索已經回答的任何問題。多數執行只需要兩次確認。

| 決定 | 它提出的建議 | 何時詢問 |
| --- | --- | --- |
| **議題追蹤器** | 與你的 `git remote` 相符的那一個 | 一律詢問，因為這是唯一真正的選擇 |
| **分流標籤** | 保留五個標準名稱（`needs-triage`、`needs-info`、`ready-for-agent`、`ready-for-human`、`wontfix`） | 僅在已安裝 `triage` 技能時 |
| **領域文件** | 單一上下文：根目錄一份 `GLOSSARY.md` 加上 `docs/adr/` | 僅在它發現 monorepo 的跡象時，此時它會提供多上下文的 `GLOSSARY-MAP.md` |

追蹤器選項：

| 選項 | 議題存放位置 | 需要 |
| --- | --- | --- |
| **GitHub** | 儲存庫的 GitHub Issues | `gh` CLI |
| **GitLab** | 儲存庫的 GitLab Issues | `glab` CLI |
| **本機 markdown** | 此儲存庫中 `.scratch/<feature>/` 底下的檔案 | 不需要任何東西，甚至不需要遠端 |
| **其他** | 你指定的任何地方 | 你以一段文字描述工作流程 |

前三者以範本形式隨技能提供，開箱即用。本機 markdown 是完整的選項，而不是備援方案。此技能支援沒有遠端的個人專案。有一個注意事項：如果你使用 GitHub，就不要使用本機 markdown。它們是互相替代的，請擇一。

「其他」也是完整的選項。Jira、Linear、Azure DevOps 與 Beads 都是這樣運作的。你描述工作流程，技能會將你的文字記錄在 `docs/agents/issue-tracker.md` 中，下游技能便依照該文字行事。使用者已經建構出這類東西：透過 [MCP](https://www.aihero.dev/ai-coding-dictionary/mcp) 的 Jira 變體、形狀類似 `gh` 的 Gitea CLI，以及手工建構的本機儀表板。

## 常見問題

**我一定要使用 GitHub 嗎？**

不用。GitHub、GitLab 以及 `.scratch/` 底下的本機 markdown 都以現成範本提供，其他任何東西則透過「其他」路徑運作。這是最常被重複詢問的問題，大致的說法像是：*"hard locked to github"*、*"can I use GitLab / Jira"*、*"what about Azure DevOps"*。答案始終相同：由設定來選擇追蹤器，而不是由技能。

**更新技能之後需要重新執行嗎？**

v1.1 之後的直接答案是需要。技能本身的結尾訊息則較為寬鬆，它告訴你只有在切換追蹤器或重新開始時才需重新執行。兩種說法都站得住腳。種子範本會隨版本變動，所以來自舊版的 `docs/agents/issue-tracker.md`，可能與現在讀取它的技能不一致。如果下游技能的行為與文件所描述的不同，請重新執行設定。成本很低。

**它寫入了 `CLAUDE.md`，但我用的是 Codex。**

這是已知的缺口，且仍未解決。檔案選擇規則是「若 `CLAUDE.md` 存在就編輯它，否則編輯 `AGENTS.md`」。它檢查的是哪個檔案存在，而不是正在執行的是哪個[執行框架（harness）](https://www.aihero.dev/ai-coding-dictionary/harness)。在一個留有 Claude Code 遺留 `CLAUDE.md` 的儲存庫中，此技能會將它的 `## Agent skills` 區塊寫入 Codex 永遠不會讀取的檔案。使用者有兩種變通方法：手動將該區塊移到 `AGENTS.md`，或以 `AGENTS.md` 為主，並讓 `CLAUDE.md` 成為指向它的單行指標。如果兩個檔案都不存在，技能會詢問你要建立哪一個，而不是自行挑選。這讓期望它自行決定的人感到困惑。

**它沒有建立我的分流標籤。**

確實不會。`docs/agents/triage-labels.md` 是一份*對應*：它告訴 `/triage` 你的追蹤器中哪些字串對應到五個標準角色。它不會執行 `gh label create`。在全新的 GitHub 儲存庫上，這些標籤尚不存在，使用者已不只一次將此回報為錯誤。有兩點後果：

- 如果你的追蹤器已經使用標準名稱，對應就是一張恆等表，沒有什麼需要設定的。這是預期中的常見情況，而不是遺漏的步驟。
- 此技能也不會建立 [wayfinder](https://aihero.dev/skills-wayfinder) 的 `wayfinder:map` 與 `wayfinder:<type>` 標籤，而且 `gh issue create --label <missing>` 會失敗，而不是建立標籤。在 GitHub 儲存庫上第一次執行 wayfinder 之前，請手動建立它們。

**我可以在這裡設定其他技能的行為（[拷問（grilling）](https://www.aihero.dev/ai-coding-dictionary/grilling)的節奏、問題格式、語氣）嗎？**

不行。它只設定三件事：追蹤器、標籤、文件配置。使用者曾要求讓它成為存放個人偏好的地方。答案是技能保持有主見的設計，不接受個人設定。偏好應以一般指示的形式寫在你的 `CLAUDE.md` 中，每個技能本來就會讀取它。

**我可以把設定放在 `~/.claude`，而不是提交到每個儲存庫嗎？**

目前不行。一位在許多儲存庫中使用這些技能的使用者提出了這項需求，仍未解決，但目前不存在使用者層級的模式。每個儲存庫都帶有自己的 `docs/agents/`。

**有一個用來設定其他技能的技能，不覺得奇怪嗎？**

一項長期存在的抱怨認為奇怪，原話是：*"having a skill to set up the other skill does not feel right to me: that means the LLM is configuring its own skills."* 這個取捨是真實的。如果沒有設定步驟，每個涉及議題的技能都需要自己一份追蹤器指示的副本。輸出是你可以閱讀與編輯的 markdown，這限制了風險。你可以閱讀它寫入的每個檔案，並手動修改。日常的變更請這樣做，而不是再執行一次。

## 運作正常的跡象

- `docs/agents/issue-tracker.md` 與 `docs/agents/domain.md` 存在，若已安裝 `triage` 則另有 `triage-labels.md`。
- 在你的執行框架所讀取的指示檔案中出現 `## Agent skills` 段落，並附有指向各個檔案的單行摘要。
- 它提出的追蹤器與你使用的遠端相符，且標籤字串與你的追蹤器中實際存在的標籤相符。
- 之後，`/to-tickets` 發佈時不會詢問你議題該放哪裡，而 `/triage` 會套用標籤而不是自行發明。
- 技能檔案本身沒有任何變更。如果設定編輯了某個 `SKILL.md`，就是哪裡出了問題。

## 在流程中的位置

`setup-matt-pocock-skills` 是工程流程的**一次性設定**，是其他一切所假設的前提條件，而不是流程鏈中的一個步驟。它的鄰近技能就是它的讀取者：[triage](https://aihero.dev/skills-triage)，套用此處寫入的標籤詞彙；[to-spec](https://aihero.dev/skills-to-spec) 與 [to-tickets](https://aihero.dev/skills-to-tickets)，發佈到此處指定的追蹤器；以及 [wayfinder](https://aihero.dev/skills-wayfinder)，它讀取同一份追蹤器檔案的「Wayfinding operations」段落，以了解如何儲存地圖與子[工單（ticket）](https://www.aihero.dev/ai-coding-dictionary/ticket)。[domain-modeling](https://aihero.dev/skills-domain-modeling) 稍後會填入設定所記錄的領域文件配置。它只有在你解決某個詞彙或決定時，才會建立 `GLOSSARY.md` 與 ADR，所以設定之後儲存庫沒有領域文件是正常的。至於下一步該使用哪個技能，[ask-matt](https://aihero.dev/skills-ask-matt) 會為整套技能指路。
