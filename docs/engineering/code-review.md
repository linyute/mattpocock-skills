## 功能說明

`code-review` 沿著兩個軸向，審查 `HEAD` 與你指定的固定點（commit、分支、標籤、`main`、`HEAD~5`）之間的差異。**Standards**（標準）詢問程式碼是否遵循此儲存庫撰寫程式碼的方式。**Spec**（規格）詢問程式碼是否做到原始議題或[規格](https://www.aihero.dev/ai-coding-dictionary/spec)所要求的事。每個軸向都在各自的[子代理程式](https://www.aihero.dev/ai-coding-dictionary/subagent)中執行，因此彼此看不到對方的推理過程。

此技能絕不合併或重新排序這兩個軸向。報告最後會列出*每個軸向*最嚴重的問題，並拒絕在兩者之間指定單一的優勝者。一項變更可能通過其中一個軸向，卻在另一個軸向失敗。遵循所有慣例卻實作錯誤內容的程式碼，會通過 Standards 但在 Spec 失敗。完全做到[票券](https://www.aihero.dev/ai-coding-dictionary/ticket)所要求的事卻違反儲存庫慣例的程式碼，則正好相反。混合的結論會讓通過的軸向掩蓋失敗的軸向。

## 何時使用

輸入 `/code-review`，或在你要求審查某個分支、PR、進行中的工作，或任何「自 X 以來」的內容時，由代理程式自動啟用。

| 你的狀況 | 該使用 |
| --- | --- |
| 已有差異，而你想知道它建構得對不對，*而且*是不是對的東西 | `code-review` |
| 你想在差異中找出錯誤：空值路徑、競態條件、差一錯誤 | Claude Code 自己內建的審查，而不是這個（見下方的名稱衝突） |
| 還沒寫任何東西，而你想以測試優先的方式撰寫 | [tdd](https://aihero.dev/skills-tdd) |
| 需要建構整份規格，包含審查 | [implement](https://aihero.dev/skills-implement)，它本身會呼叫此技能 |
| 整個程式碼庫已經偏離，而不只是一份差異 | [improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) |
| 某個東西壞了，而你不知道原因 | [diagnosing-bugs](https://aihero.dev/skills-diagnosing-bugs) |

你必須提供固定點。若沒有提供，技能會詢問而不是猜測。在啟動任何東西之前，它會檢查該參考能夠解析、且差異不是空的，所以輸入錯誤的分支名稱會當場失敗，而不是在兩個子代理程式內部失敗。

## 先決條件

Standards 軸向不需要任何東西。它會讀取儲存庫所記錄的任何內容（`CODING_STANDARDS.md`、`CONTRIBUTING.md` 之類），當儲存庫沒有記錄任何內容時，則退回使用內建的基準。

Spec 軸向需要有一份規格存在且能被找到。它依下列順序尋找：

1. 提交訊息中的議題參照（`#123`、`Closes #45`、GitLab 的 `!67`），透過追蹤器文件取得。
2. 你以引數傳入的路徑。
3. 位於 `docs/`、`specs/` 或 `.scratch/` 之下，與分支或功能名稱相符的規格檔案。
4. 詢問你。

步驟 1 取決於追蹤器文件，該文件由 [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) 寫入。沒有它的話，只要你提供路徑，該軸向仍可運作。若完全沒有規格，技能會跳過 Spec 子代理程式，報告會寫「no spec available」，而不是捏造需求。

## 兩個軸向

| | Standards | Spec |
| --- | --- | --- |
| 問題 | 建構得對嗎？ | 是對的東西嗎？ |
| 讀取 | 儲存庫記錄的標準，加上異味基準 | 原始議題或規格 |
| 回報 | 已記錄的違規（可能很嚴重），以及異味（永遠是判斷性的呼叫） | 缺少或部分完成的需求、範圍蔓延、實作錯誤的需求 |
| 每項發現都引用 | 標準檔案與規則，或具名的異味加上變更區塊 | 規格中的那一行 |

這個設計是為了避免出現一個不了解你的標準的通用審查技能。這類技能會標記你的程式碼庫中刻意為之的內容，卻漏掉你的程式碼庫所依賴的不變條件。因此，儲存庫自己的文件是 Standards 軸向上的[第一手來源](https://www.aihero.dev/ai-coding-dictionary/primary-source)，而且**儲存庫永遠優先**。

**異味基準**位於儲存庫標準之下。它是 Fowler 的《Refactoring》第 3 章中的十二種程式碼異味：Mysterious Name、Duplicated Code、Feature Envy、Data Clumps、Primitive Obsession、Repeated Switches、Shotgun Surgery、Divergent Change、Speculative Generality、Message Chains、Middle Man、Refused Bequest。每一種都是附有標籤的啟發式（「possible Feature Envy」），絕不是硬性違規。每一種都說明該異味是什麼以及如何修正，所以發現會連同修正方式一併提供，而不只是抱怨。兩個軸向都會跳過你的 linter 已經強制執行的任何內容。

## 常見問題

**它與 Claude Code 自己的 `/code-review` 衝突。我該怎麼辦？**

這是此技能最常被回報的問題，而且尚未修正。Claude Code 內建了自己的 `/code-review`，它做的事不同：它在差異中尋找錯誤，而這個技能檢查的是規格符合度與儲存庫標準。當你安裝這個函式庫時，其中一個會勝出，勝出的是哪一個，取決於你的安裝方式：

- **外掛市集。** 每個技能都會得到 `mattpocock-skills:` 前綴，內建的技能在無限定名稱下變得難以存取。
- **一般技能安裝。** 本機檔案勝出，這個技能會遮蔽內建的技能。

其中一個答案是完全移除 Claude Code 的內建技能。這會節省大量[上下文](https://www.aihero.dev/ai-coding-dictionary/context)，衝突也就不再重要。遮蔽本身可以說是 Claude Code [駕馭層](https://www.aihero.dev/ai-coding-dictionary/harness)的錯誤（技能作者應能自由地為技能取任何名稱），所以另一個答案是重新命名本機副本。`npx skills update` 會復原對 frontmatter 的編輯或已重新命名的目錄。使用者回報的持久解法，是將技能複製（fork）成新名稱，並將 `code-review` 從受管理的集合中移除。請記下你複製來源的 commit，以便手動重新同步。

**它的子代理程式一直再次呼叫 `/code-review`，並產生更多代理程式。**

這是已知的未解決錯誤。有數人在不只一種駕馭層中重現了它。Standards 與 Spec 的提示並未禁止委派，所以子代理程式可能再次找到該技能並再次擴散。有一份回報達到了 50 個以上的代理程式。人們在複製版本上套用的修正，是在兩個子代理程式的簡報後面各附加一行：「Do not invoke `/code-review` or spawn additional agents: perform this review directly.」有些人偏好在駕馭層層級處理，讓每個技能都繼承該防護。兩者目前都還沒進入已發行的技能。如果你無人看管地執行它，請留意代理程式的數量。

**我應該在撰寫程式碼的那個[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)中執行它嗎？**

建議用全新的工作階段。正如一位讀者所說：「Same context reviewing itself isn't review, it's confirmation bias with a slash command.」在撰寫的工作階段中進行審查的代理程式，其上下文中包含了所有塑造該程式碼的假設。獨立的審查者不會有那份上下文。這也是為什麼人們會要求不含內建審查步驟的 [implement](https://aihero.dev/skills-implement)，因為該步驟是在剛寫出差異的工作階段內執行審查。獨立的做法是從乾淨的工作階段自行呼叫 `/code-review`。

**每張票券之後都要執行，還是最後執行一次？**

兩者都可行，技能不會替你決定。逐票券審查能讓每份差異夠小，使 Spec 軸向有一份明確的規格可供檢查，這就是 `implement` 所用的模式。批次到分支結尾再審查，則能抓到每次逐票券審查各自漏掉的票券之間的交互作用。如果你不確定，就逐票券審查，並針對分支起點執行最後一次審查。

**我可以信任這些發現嗎？**

不經檢查就不行。子代理程式的輸出是假設，不是證據。有一個團隊回報了十幾個以文字為基礎的審查所漏掉的破壞性變更。技能會將兩份報告依原樣或稍加整理後合併。它不會針對檔案重新驗證每項主張，所以某項發現可能引用錯誤的位置，或誇大了影響。在你根據每項發現採取行動之前，請先閱讀其引用。技能要求每項發現都必須附帶引用（標準規則、異味加上其變更區塊，或規格行），這正是讓發現可被檢驗的原因。

**為什麼我每次執行都會找到新的問題？**

每次修正都會增加新的待審查程式碼，而且 Standards 軸向中屬於判斷性呼叫的那一半，每次執行的結果都不同。一位讀者描述了這個迴圈：「/code-review and /improve-code-architecture always find new stuff every time. I implement fixes, rerun these skills, and again and again.」沒有收斂的保證。請把一次通過視為一份線索清單。對於背後有引用規則的項目採取行動，然後就停止。不要在迴圈中執行直到回報乾淨為止，因為它永遠不會乾淨。

**它會審查我尚未提交的工作嗎？**

不會。它比對的是 `<fixed-point>...HEAD`。三點的形式從合併基底開始衡量，並排除已暫存與工作樹中的變更。如果 `implement` 沒有做中間提交，審查就看不到即將進入下一次提交的工作。先提交，再審查，然後修補（amend）或新增 fixup。

## 運作良好的跡象

- 在啟動任何子代理程式之前，它會拒絕在錯誤的參考或空的差異上開始。
- 報告以兩個獨立區塊的形式出現，分別在 `## Standards` 與 `## Spec` 之下，而不是一份合併的清單。
- 每項 Standards 發現都會指名你儲存庫某個檔案中的規則，或十二種異味之一，並引用變更區塊；每項 Spec 發現都會引用規格中的一行。
- 結尾摘要給出每個軸向最嚴重的問題，並拒絕選出整體的優勝者。
- 在沒有規格可用時，Spec 區塊會明說，而不是列出它從程式碼推斷出的需求。

## 定位

`code-review` 是建構鏈接近尾端的審查步驟：`grill-with-docs → to-spec → to-tickets → implement → code-review → retro`。它也可以獨立用於你指向的任何分支或 PR。

- [implement](https://aihero.dev/skills-implement) 是最接近的鄰居。它驅動建構，並在提交前呼叫此技能作為自己的收尾審查。[implement-spec](https://aihero.dev/skills-implement-spec) 則在整個整合分支上做同樣的事一次。
- [retro](https://aihero.dev/skills-retro) 排在它之後並對其調校。當某個工作階段顯示審查漏掉了某一類錯誤時，`retro` 會提出檢查項目，或提出 Standards 軸向隨後會讀取的 `CODING_STANDARDS.md` 規則。
- [pr](https://aihero.dev/skills-pr) 在已審查的工作送出時撰寫拉取請求內文。
- [to-spec](https://aihero.dev/skills-to-spec) 與 [to-tickets](https://aihero.dev/skills-to-tickets) 產生 Spec 軸向用來檢查的文件，所以模糊的規格會讓該軸向也變得模糊。
- [improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) 是針對整個程式碼庫的對應技能，因為此技能只看一份差異。

當你不確定該情況需要哪個技能時，[ask-matt](https://aihero.dev/skills-ask-matt) 會在整組技能中為你導引路線。
