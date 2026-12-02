# 看我用 mattpocock/skills 交付一個 21,000 行的功能

<iframe width="560" height="315" src="https://www.youtube.com/embed/jVBlkOF8sHk?si=NYgIRm7i14L_TDg7" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

你們一再要我展示開發流程是什麼樣子。這是一場真實的實作演練，不是教學：在我的 Course Video Manager 中，從一個模糊的想法開始，到程式碼合併為止，使用的是我的 skills 儲存庫裡的 [skills](https://www.aihero.dev/ai-coding-dictionary/skill)，網址為 [aihero.dev/skills](https://aihero.dev/skills)。

我會把重點放在其中兩個：Grill With Docs 與 Retro。

## 功能

Course Video Manager 是我所有課程與影片的建立之處。它有一個縮圖建立工具：擷取我的臉、去除背景，並讓我在旁邊貼上圖表。

問題出在圖表。我得切換到圖表檢視、截取視窗的一部分、貼上，若位置擺得不對，還得回頭重新截圖。我真正想要的是直接在縮圖上繪圖，讓圖表與我的照片融為一體。

我完全不知道該怎麼建構這個功能，只知道我想要它。

## 選擇 skill

開始一項新工作時，我會走一遍決策樹。我要建立的是舊程式碼庫與新程式碼庫之間的差異（diff）。如果差異很小，大概直接一次搞定就好。這次的差異很大，所以我選了 Grill With Docs。如果結果比預期更大，隨時可以轉向 Wayfinder。我偏好從 Grill With Docs 開始，因為若最後規模較小，就不必承擔 Wayfinder 工作階段的額外負擔。

## 拷問：以「為什麼」下提示

我用語音輸入說明問題，並且花很多心思思考「為什麼」。如果我把原因告訴代理程式，它會更有能力自己產出解決方案，或與我討論解決方案。如果你帶給它的是「什麼」，也就是「我想做 X、Y、Z」，它往往不會想出太有創意的答案。

注意一開始的用語有多鬆散。我們還沒找出事物的正確名稱。隨著[拷問](https://www.aihero.dev/ai-coding-dictionary/grilling)持續進行，想法會愈來愈清晰，直到我們為正在建構的事物找到一組好用的詞彙。而一旦走到這一步，我們就等於已經把功能建構出來了。

你應該主導這場對話。代理程式不是在拷問你；你是在與它對話。所以大可以說「我們談得夠多了，來開始建立一些程式碼吧」。當你處於問題的關鍵時，也可以收斂範圍：「現在，我們只專注在這個問題。一次問我一個問題，直到我另行通知為止。」

## 詞彙表就是資料模型

CVM 有一份 `GLOSSARY.md`，是我的驕傲：約 560 行，定義了儲存庫中的每個主要概念。舉例來說，圖表（diagram）是一組圖表快照（diagram snapshot），每個快照是拍攝片段當下圖表繪圖內容的複本。

因為詞彙表在代理程式的上下文中，我可以用很少的字說出相當豐富的內容：我們要放進縮圖的東西，其實不是圖表，而更像是單一快照。如果你不了解這個專案，這聽起來可能像行話。但模型看得懂。

我們這麼執著於語言，是因為語言形成了資料模型，其他一切都建立在其上。一旦有了這些事物的名稱，我們就有了資料庫資料表的名稱，知道它們如何參照系統的其他部分，並能據此建立資料表與模組。

命名並不容易。代理程式提出了「thumbnail drawing」，我非常討厭：drawing 與 diagram 的衝突實在太嚴重。所以我要求做情境測試：列出一張候選名稱表（thumbnail diagram snapshot、thumbnail diagram、thumbnail scene），拿去對照你會對系統說的真實句子。「Thumbnail scene」獲得全部勾選，但那不是我平常的說法，而且詞彙表其他地方已經有 scene 了。最後我們選定 **thumbnail diagram**，並附上一份 ADR，說明它是 diagram，但又不是 diagram。

## ADR：Chesterton 的柵欄

詞彙表描述的是應用程式目前的樣貌，程式碼也是。ADR 則解釋我們*為什麼*做出那些決定。當你接觸應用程式中老舊而成熟的部分時，沒有它們就只能用猜的。

這就是典型的 Chesterton 柵欄：在弄清楚柵欄為何而設之前，不要拆除它。ADR 記錄了柵欄為什麼被立起來。我投入時間在 ADR 上，讓未來的執行都能理解每個決定的背景，也讓我在這個專案上持續獲得更好的拷問工作階段。

最理想的狀況下，拷問就像與一位了解程式碼庫、值得尊敬的同事進行橡皮鴨除錯。透過把想法說出口，你在寫下任何程式碼之前，就能得到更具體的解決方案。

## 拷問讓你與程式碼庫保持接觸

談論你的系統會浮現一些可以改進的小地方。這次，詞彙表中的「component」與 React 元件相衝突，因此改成 **diagram component**。拷問不只是關於你手上的功能。它是一種儀式，一場思考程式碼的典禮。這就是我花這麼多時間在上面的原因。

## 原型

有些問題關乎感受：看起來如何？用起來感覺如何？在親自試過之前，我不會知道其中的取捨。所以代理程式在[子代理程式](https://www.aihero.dev/ai-coding-dictionary/subagent)中執行了我的原型 skill，並在我們繼續拷問的同時建構了三個變體。

[原型製作](https://www.aihero.dev/ai-coding-dictionary/prototyping)多個選項，在它做出你不喜歡的東西時最有幫助，因為這往往比你喜歡的東西更能告訴你資訊。變體 B 比我預期的還糟。分割檢視簡直是垃圾。變體 A 才是對的，當指標位於畫面框內時會顯示「幽靈臉」。

這段[人在迴圈中](https://www.aihero.dev/ai-coding-dictionary/human-in-the-loop)的時間極為重要，因為它縮小了代理程式的決策空間。我們確切知道它該長什麼樣子，也確切知道資料模型。接下來當我們讓它 AFK 執行時，代理程式要做的就只是把這兩樣東西接起來。

## 智慧區、愚蠢區

原型代理程式在約 260k token 時被重新開啟，這已經深入它的愚蠢區了。我寧可用一個全新的子代理程式，只處理那一個問題。

我還堅持[智慧區與愚蠢區](https://www.aihero.dev/ai-coding-dictionary/smart-zone)的說法嗎？[上下文視窗](https://www.aihero.dev/ai-coding-dictionary/context-window)中的 token 愈多，模型就必須追蹤愈多 token 之間的關係。但對我來說，它已經不太是幻覺風險的問題，而更像是成本與最佳化的問題。代理程式在愚蠢區產出的成果就是比較差，而在智慧區我得到的結果比較好。此外，以 750k token 執行非常昂貴，因為先前所有的 token 都會被重複計費。

## 規格與工單

To Spec 負責撰寫[規格](https://www.aihero.dev/ai-coding-dictionary/spec)：一份目的地文件，描述在所有工作階段結束時我們想要抵達的位置。To Tickets 則界定每個工作階段的範圍：每個子代理程式都會拿到單一[工單](https://www.aihero.dev/ai-coding-dictionary/ticket)作為它的工作單元。我們的成果是一個 GitHub issue，約有 47 個使用者故事、實作決策、不在範圍內的項目、原型連結，以及九個可以平行執行的子 issue。

在實作上，我嘗試不給代理程式任何決策空間。一旦你要求代理程式做決定，它就可能做出糟糕的決定。你給它的決定愈多，它選到糟糕決定的可能性就愈高。

## 壓縮，然後 AFK 執行

接著我進行[壓縮](https://www.aihero.dev/ai-coding-dictionary/compaction)。自動壓縮仍然有點不可靠，但在我們剛把對話轉成文件之後立刻壓縮，安全到幾乎沒有成本，而且我們會回到起始的上下文大小。然後 Implement Spec 取用規格與工單並加以建構，盡可能平行進行。這時我就可以離開，信任它自行執行[AFK](https://www.aihero.dev/ai-coding-dictionary/afk)。

它帶回了一個龐大的 PR，約 21,000 行，以及一份依據我的編碼標準進行的[自動化審查](https://www.aihero.dev/ai-coding-dictionary/automated-review)，找出一項明確違規，以及幾處範圍蔓延的情況。

## 堆疊式 diff：雙向門與單向門

為了在你們觀看時進行審查，我要求代理程式把它拆成堆疊式 diff，每一個都能單獨審查：一連串雙向門，最後以一道單向門收尾。雙向門是你可以隨時合併與還原的 PR。單向門則很難取消合併：它可能會動到資料、與外部服務通訊，或開啟安全漏洞。我在這裡是在扮演正式環境系統，所以我也詢問了功能旗標，讓兩種實作並行執行，直到最後一個 PR 將它開啟。

## 人工審查：我審查的是系統

我不認為你需要親自審查每一行。這裡人工審查的重點在於，我感興趣的不只是程式碼做了什麼，而是產出它的系統。如果我看到不喜歡的模式，並且假設它正在損害代理程式工作的環境，我就想要一條 lint 規則，讓它再也不會發生。

我的意見簡述如下：到處都是太多程式碼註解（代理程式得多更新更多地方，而且往往只是某個工作階段留給自己的筆記）。共用工具之外不要使用 `as`。偏好使用 `interface extends` 而非交集型別。使用具型別的輔助函式，而不是原始的 `fetch`。`useSearchParams` 不要使用魔術字串。「找出一條我們可以棘輪式收緊的 lint 規則」指的是一條確定性的規則，我們不在第一天就強制施行，而是隨著時間逐步收緊。

我唯一會說必須審查的 PR，是那道單向門：`schema.ts` 中針對 thumbnail diagram 的附加式遷移。

## Retro

在合併於背景子代理程式中執行的同時，我對 30 多份工作階段逐字稿與我的 12 則審查意見執行了 Retro skill。壓縮在這裡無關緊要；工作階段都儲存在磁碟上，而它會用 GitHub CLI 取得我的意見。如果你有[軟體工廠](https://www.aihero.dev/ai-coding-dictionary/software-factory)，請把你的工作階段儲存在 Retro 讀得到的地方。

所有 12 則意見都有同一個根本原因：我撰寫的標準中沒有任何內容涵蓋它們，而現有文件教的恰恰相反，main 上有數千個實例。我正試圖讓一艘油輪掉頭。修正措施變成了棘輪式 lint 檢查、文件修正，以及我的 skills 儲存庫上的 issue。我的 skills 經常就是這樣改進的：我根據在 retro 中的發現，對自己的 skills 提出 issue。

關於註解：新功能中有 18% 的行是註解，而儲存庫平均為 12%。解決變通方案旁邊的註解，往往只是遮羞布。如果你被禁止寫那則註解，你可能就不會採用那個變通方案。在被要求更積極之後，稽核找出了 22 則可以直接刪除的註解、18 個需要修改的變通方案，以及三則應該寫成 ADR 的內容。

## 我創造價值之處

這個功能可以運作了：我擷取自己的臉、在旁邊繪圖、插入圖示，縮圖就能準備好上傳 YouTube。接下來我會進行 QA，把發現的問題提交為 issue，並交給代理程式一次搞定。

我最有價值的時候是在早期的對齊階段：我們討論所有事情，我確切了解正在建構什麼，我們一起製作原型。而在最後階段我也很有用，那時我的技術專業派上用場，並且施加我的編碼標準。拷問與 retro 是我與系統互動的兩個主要時間點。接著是 QA，以及投入我的品味。

---

[翻譯自 AI Hero](https://www.aihero.dev/watch-me-ship-a-21-000-line-feature-with-mattpocock-skills~ez95n)
