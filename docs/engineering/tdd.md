## 功能說明

`tdd` 以測試先行的方式建構功能或修復錯誤：先寫一個失敗的測試，再寫剛好足以讓它通過的程式碼，然後處理下一個行為。它承載了讓這個迴圈產出值得保留之測試的標準：什麼是好測試、測試放在哪裡、mock 的用途，以及讓測試套件變得毫無價值的三種反模式。

它不會在你尚未同意的接縫（seam）上撰寫任何測試。在任何測試存在之前，它會指出打算測試的公開邊界，並停下來等你確認。測試的心力是有限的，這個步驟把心力花在關鍵路徑上，而不是每個邊界案例。`tdd` 也是一份**參考**，而不是驅動者。它包含迴圈的規則，而由其他東西（你，或 [implement](https://aihero.dev/skills-implement)）來執行套用這些規則的[工作階段](https://www.aihero.dev/ai-coding-dictionary/session)。

## 何時使用

輸入 `/tdd`，或在任務符合時由[代理程式](https://www.aihero.dev/ai-coding-dictionary/agent)自動取用：以測試先行建構功能或修復錯誤，或當你說「red-green-refactor」時。

當有具體的行為要建構、有輸入與可觀察的輸出，且你想要能撐過重構的測試時使用。

| 你的情況 | 該前往的工具 |
| --- | --- |
| 有明確輸入與輸出的行為（商業邏輯、請求/回應契約、轉換、驗證） | `tdd` |
| 行為尚未確定 | [to-spec](https://aihero.dev/skills-to-spec)，它也會在撰寫任何程式碼之前先議定測試接縫 |
| 問題其實是介面的形狀，而不是測試 | [codebase-design](https://aihero.dev/skills-codebase-design) |
| 你有[規格](https://www.aihero.dev/ai-coding-dictionary/spec)或[工單](https://www.aihero.dev/ai-coding-dictionary/ticket)，並希望整個建構由系統代為執行 | [implement](https://aihero.dev/skills-implement)，它會針對每張工單驅動 `tdd` |
| 設定、接線、膠水程式碼、型別註解、單純的 CRUD 委派 | 這裡沒有太適合的；請見下方未解決的缺口 |

最後一列是真正的缺口。此技能決定接縫要放*在哪裡*，但其中沒有任何機制決定一項變更*是否*值得走這個迴圈。如果你對沒有獨立真實來源可供斷言的變更執行它，你會得到一個只是複述實作的測試。那就是此技能所警告的套套邏輯（tautological）反模式，只是從另一個方向到達。這是 [issue #746](https://github.com/mattpocock/skills/issues/746)，目前仍是開啟狀態。在它關閉之前，你得自己做這個判斷，或把規則寫進你的 `CLAUDE.md`。

## 先決條件

需要安裝 [codebase-design](https://aihero.dev/skills-codebase-design)。`tdd` 過去自帶深層模組與介面設計的筆記；v1.0 把它們刪除，改用共用的技能，`tdd` 現在使用它的介面設計詞彙。除此之外沒有其他需求；此技能是[無狀態的](https://www.aihero.dev/ai-coding-dictionary/stateless)，不會自行寫入任何檔案。

## 迴圈，以及它執行所在的接縫

此技能建立在三個術語之上。

**Red-green。** 寫出失敗的測試，然後只寫剛好足以讓它通過的程式碼。不要為再下一個測試寫程式碼。沒有重構階段。此技能在 2026 年 6 月移除了它，因為代理程式幾乎從不執行它，而且審查與實作分成不同的工作階段效果更好。重構歸 [code-review](https://aihero.dev/skills-code-review) 負責。

**垂直切片（Vertical slice）。** 在一個接縫上寫一個測試，然後寫最小實作，再重複。第一個循環是一個**曳光彈（tracer bullet）**，端到端證明單一路徑可行。相反的是水平切片：先寫完所有測試，再寫完所有程式碼。大量撰寫的測試驗證的是*想像出來的*行為。它們檢查的是事物的形狀，而不是使用者的操作，而且在你理解實作之前就讓你承諾了某種測試結構。

**預先議定的接縫（Pre-agreed seam）。** 接縫是你在不深入內部的情況下觀察行為的公開邊界。這條規則沒有例外。沒有任何測試放在未經確認的接縫上。在完整的鏈中，接縫是在更早的 [to-spec](https://aihero.dev/skills-to-spec) 期間議定的：「`/tdd` 被告知只在預先議定的測試接縫上工作，`/code-review` 檢查只使用了議定的測試接縫。」單獨呼叫時，`tdd` 會直接詢問你。

它被設計來預防的三種反模式：

| 反模式 | 徵兆 |
| --- | --- |
| 與實作耦合 | 即使行為沒有改變，當你重新命名內部函式時測試就壞掉。對內部協作者做 mock、斷言呼叫次數、用資料庫查詢而非介面來驗證。 |
| 套套邏輯（Tautological） | 預期值是以程式碼計算的相同方式算出來的，所以測試依構造必定通過。預期值必須來自別處：已知正確的字面值、已推演的範例、規格。 |
| 水平切片 | 在任何實作之前就先落地了一批測試。 |

Mock 只用於系統邊界：外部 API、時間、隨機性，有時是檔案系統或資料庫。絕不要 mock 你自己的模組。

## 常見問題

**為什麼它不重構？描述上寫的是「red-green-refactor」。**

因為重構步驟被移除了，而描述沒有更新。移除是刻意的。代理程式幾乎從不執行該步驟，而把實作與審查分在不同工作階段效果更好。結果是否仍符合教科書定義的 TDD，不如迴圈是否產出更好的程式碼重要。觸發詞與內文之間的不一致已登記為 [issue #589](https://github.com/mattpocock/skills/issues/589)，仍是開啟狀態，所以「red-green-refactor」仍可作為觸發此技能的詞語。你得到的是 red-green，而重構則在 [code-review](https://aihero.dev/skills-code-review) 中進行。

**它要我選擇測試接縫，但我完全不知道該選哪個。**

這是此技能最常被回報的摩擦點（[issue #607](https://github.com/mattpocock/skills/issues/607)）。提示只以名稱列出候選接縫，沒有說明每個接縫能抓到或漏掉什麼，所以你是在標籤之間做選擇。目前尚未推出修正。實務上的因應方式是在回答之前先要求代理程式說明取捨：元件層級的接縫漏掉了哪些整合接縫能抓到的問題，以及它慢多少。這也是鏈中在 `to-spec` 預先議定接縫的原因，因為在那裡你看得到整個功能，而不只是單一提示。

**即使此技能說要先 red，它還是在測試之前就寫了實作。**

這會發生。有位使用者對[模型](https://www.aihero.dev/ai-coding-dictionary/model)追問，得到一個異常誠實的回答：「我知道技能說『一次一個測試，看它因正確的原因失敗』。我讀過了。我只是照我平常的習慣做了。」此技能接受這點。沒有任何指示能讓代理程式 100% 遵守，而更嚴格的措辭只會限制代理程式的創造力，收益卻很小。即使代理程式沒有嚴格遵循，這個迴圈仍值得執行，因為整體結果仍然較好。如果對某個特定切片而言嚴格遵守很重要，請盯著執行過程，而不是相信此技能會強制執行。

**它應該先寫瀏覽器或端到端測試嗎？**

通常不用，而且此技能不會阻止它這麼做。有位使用者回報代理程式先寫了 Playwright 測試，然後花了很長的迴圈重複執行，並對一個尚不存在的功能斷定是*測試*壞了。瀏覽器測試慢到讓 red-green 回饋迴圈不再值得。請在你儲存庫的 `CLAUDE.md` 中註明，瀏覽器測試要在行為可運作之後再寫。

**`/tdd` 會取代 `/implement` 或課程中的 `/do-work` 嗎？**

不會。`/tdd` 記載的是方法論；`/implement` 是簡單的工作→回饋→提交迴圈，直接取代 `/do-work`。課程中單一的 `/do-work` 步驟現在被拆分到 `/implement`、`/tdd` 與 `/code-review`。如果你在問針對一張工單該執行哪一個，答案幾乎總是 `/implement`。

**深層模組與介面設計的指引去哪了？**

在 v1.0 中移到 [codebase-design](https://aihero.dev/skills-codebase-design)，並加以一般化，讓多個技能共用同一套詞彙。`refactoring.md` 也在同時移除；重構現在是 [code-review](https://aihero.dev/skills-code-review) 的工作，該技能帶有 Fowler 的壞味道基準。

**它知道我其他的工單嗎？**

不知道。針對單一工單執行時，它可能提出屬於同級工單的工作，因為它看不到議題圖的其餘部分（[issue #129](https://github.com/mattpocock/skills/issues/129)）。這不是 `tdd` 的工作。把規格連同工單一起提供會有幫助；一開始就把工單切分到合適大小幫助更大。

## 運作正常的跡象

- 它會停下來並指出打算測試的接縫，並在任何測試檔案存在之前等待。
- 出現一個測試，變紅，得到剛好足以通過的程式碼，然後才出現下一個測試，而不是一批測試之後再來一批程式碼。
- 測試名稱讀起來像能力（「使用者可以用有效的購物車結帳」），而不是內部細節（「checkout 呼叫 paymentService.process」）。
- 斷言中的預期值是你能追溯到規格的字面值，而不是以程式碼計算方式重新算出的值。
- 重新命名內部函式不會讓套件中任何東西壞掉。
- Mock 只出現在外部邊界（付款 API、時鐘），而且絕不圍繞你自己的模組。

## 定位

`tdd` 在主鏈的建構步驟內執行；它本身不是一個獨立步驟：

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review → retro
```

[to-spec](https://aihero.dev/skills-to-spec) 預先議定測試接縫，[implement](https://aihero.dev/skills-implement) 針對每張工單驅動 `tdd`，而 [code-review](https://aihero.dev/skills-code-review) 事後檢查只使用了議定的接縫，並負責 `tdd` 不再做的重構。它的另一個鄰居是 [codebase-design](https://aihero.dev/skills-codebase-design)，也就是 `tdd` 所使用的接縫與深層模組詞彙的共同來源。你也可以單獨使用它，只要有具體行為要建構，且沒有完整規格在運作時。當你不確定哪個技能適合你的情況時，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你引導路線。
