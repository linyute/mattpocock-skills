## 功能說明

當你看不懂某則訊息時，輸入 `wait-what`。[代理程式](https://www.aihero.dev/ai-coding-dictionary/agent)接著會重新說明它剛才說的內容。它會補上你缺少的上下文，以白話書寫，並使用你專案 `GLOSSARY.md` 中的詞彙。

這個技能只有三行。這是設計，不是未完成的草稿。對抗冗長的技能通常會因為變得太長而失敗。一個四百行的精簡技能仍然會讓[模型](https://www.aihero.dev/ai-coding-dictionary/model)冗長，因為模型複製的是技能的篇幅，而不是它的請求。這個技能只有一個精準的引導詞，別無其他。

## 何時使用

輸入 `/wait-what` 來呼叫。代理程式不會自行啟用它，也不應該這樣。只有你知道自己何時跟不上了。

一旦你發現自己在略讀，就使用它。例如，代理程式開始使用它自己發明的行話、在一句話裡塞進五個縮寫，或解釋了一項你從未看過其前提的決策。它修復的是你正在進行的對話。若要從一開始就避免行話出現，請使用 [grill-with-docs](https://aihero.dev/skills-grill-with-docs)，它會預先建立共同的語言。

## 名稱就是機制

引導詞是 **wait**。「Be concise」是關於代理程式輸出的指示，而模型遵守它的方式是刪減字詞，讓你更加迷失。**Wait** 則是關於*你*的狀態。它表示你在這裡停止理解了。聽到「be brief」的代理程式會寫出斷斷續續的片段。聽到「wait, you lost me」的代理程式則會退回去並加以解釋。

這個差異就是整個技能。每個常見的冗長修正方式都是以*輸出*命名：`/tldr`、`/no-fluff`、`/talk-normal`。模型會矯枉過正，變成更短但並未更清楚的斷續片段。以*聽者*命名則同時要求兩個面向：更少的字詞**以及**你所缺少的上下文。

技能說的是重新說明**那個**，而不是「上一則訊息」。讓你迷失的內容通常比一個段落更大，所以由代理程式決定要回溯多遠。

## 它接上你已有的語言

本體重複使用你全域 `CLAUDE.md` 與專案 `GLOSSARY.md` 中已有的引導詞。ASD-STE100 簡化技術英語設定語域。通用語言提供名詞。技能、`CLAUDE.md` 與 `GLOSSARY.md` 使用相同的[詞元](https://www.aihero.dev/ai-coding-dictionary/token)，所以呼叫它並不是新的指示。它是對代理程式已經同意的指示的一次提醒。

如果你沒有 `GLOSSARY.md`（也沒有 `GLOSSARY-MAP.md` 指向當前上下文所用的詞彙表），技能仍然可以運作。你只會失去領域詞彙的那一半。

## 運作良好的跡象

- 重新說明**更短也更清楚**，而不是更短但更生硬。
- 它補上你缺少的前提，而不是只刪除字詞。
- 專案的名詞取代了自創的名詞。你 `GLOSSARY.md` 中的術語回來了。
- 你可以連續使用它兩次，而它不會退化成簡短生硬。

## 定位

你可以在任何時間點、任何對話中、任何其他技能之內使用 `wait-what`。它事後修補一則訊息。真正的解法是預先達成共識的共同語言，而那就是 [grill-with-docs](https://aihero.dev/skills-grill-with-docs)：一個隨進行而執行 [domain-modeling](https://aihero.dev/skills-domain-modeling) 的[拷問](https://www.aihero.dev/ai-coding-dictionary/grilling)工作階段，因此會將你們雙方使用的詞彙記錄在你的 `GLOSSARY.md` 中。如果你不確定哪個技能適合當下的情況，[ask-matt](https://aihero.dev/skills-ask-matt) 會為你導引路線。
