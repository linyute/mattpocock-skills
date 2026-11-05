# 工程

我每天用於程式碼工作的技能。

## 使用者呼叫

只有在你輸入時才能觸發（Claude Code：`disable-model-invocation: true`；Codex：`agents/openai.yaml` 中的 `policy.allow_implicit_invocation: false`）。

- **[ask-matt](./ask-matt/SKILL.md)**：詢問哪個技能或流程適合你的情況。這是針對此儲存庫中使用者呼叫技能的路由器。
- **[grill-with-docs](./grill-with-docs/SKILL.md)**：同時建立專案領域模型的拷問工作階段，內嵌地釐清術語並更新 `GLOSSARY.md` 與 ADR。
- **[triage](./triage/SKILL.md)**：透過分流角色的狀態機處理議題。
- **[improve-codebase-architecture](./improve-codebase-architecture/SKILL.md)**：掃描程式碼庫尋找深化的機會，以視覺化 HTML 報告呈現，然後針對你選擇的項目進行拷問。
- **[setup-matt-pocock-skills](./setup-matt-pocock-skills/SKILL.md)**：為工程技能設定此儲存庫（議題追蹤器、分流標籤、領域文件配置）。每個儲存庫執行一次。
- **[to-spec](./to-spec/SKILL.md)**：將目前的對話轉成規格，並發布到議題追蹤器。
- **[to-tickets](./to-tickets/SKILL.md)**：將任何計畫、規格或對話拆解成一組曳光彈式票券，每張票券宣告其阻擋關係，無論是本機檔案中的文字，還是真實追蹤器上的原生阻擋連結。
- **[implement](./implement/SKILL.md)**：建構由規格或票券集合所描述的工作，在預先約定的接縫處驅動 `/tdd`，並在提交前以 `/code-review` 收尾。
- **[implement-spec](./implement-spec/SKILL.md)**：在一個整合分支上實作整份規格。將票券當作任務圖來處理，在就緒前線上執行實作子代理程式以達到最大並行度，然後以 `/code-review` 收尾。
- **[wayfinder](./wayfinder/SKILL.md)**：將一大塊工作（超出一個代理程式工作階段所能容納）規劃為議題追蹤器上決策票券的共用地圖，一次解決一張，直到通往目的地的路徑明朗為止。
- **[retro](./retro/SKILL.md)**：在工作階段之後，針對程式碼代理程式的環境（導覽、自動化檢查、程式碼標準、引導檔案、工具）提出改進建議，最嚴重的優先。

## 模型呼叫

模型或使用者皆可觸發（具備豐富的觸發措辭，讓模型能夠使用它們）。

- **[prototype](./prototype/SKILL.md)**：建構用過即丟的原型來回答設計問題：用於狀態/邏輯的單一可分享 HTML 檔案，或數個可切換的 UI 變體。

- **[diagnosing-bugs](./diagnosing-bugs/SKILL.md)**：針對困難錯誤與效能退化的嚴謹診斷迴圈：建立一個在此錯誤上變紅的回饋迴圈 → 最小化 → 假設 → 加入檢測 → 修正 → 回歸測試。
- **[research](./research/SKILL.md)**：針對高可信度的第一手來源調查問題，並將發現整理成儲存庫中附引用的 Markdown 檔案，以背景代理程式執行。
- **[tdd](./tdd/SKILL.md)**：以紅-綠-重構迴圈進行測試驅動開發。一次一個垂直切片地建構功能或修正錯誤。
- **[domain-modeling](./domain-modeling/SKILL.md)**：透過質疑術語、以情境進行壓力測試，並內嵌地更新 `GLOSSARY.md` 與 ADR，主動建立並釐清專案的領域模型。
- **[codebase-design](./codebase-design/SKILL.md)**：設計深層模組的共同紀律與詞彙：小型介面、乾淨的接縫、可透過介面測試。
- **[code-review](./code-review/SKILL.md)**：針對自固定點以來差異的雙軸審查：**Standards**（是否遵循儲存庫的程式碼標準，加上 Fowler 異味基準？）與 **Spec**（是否忠實地實作了原始議題/規格？），以平行子代理程式執行。
- **[pr](./pr/SKILL.md)**：拉取請求內文應有的形式：以能讓變更清楚呈現的最小視覺內容作為摘要、證明其可運作的前後對照證據，以及合併危險性的判斷（單向或雙向門，加上影響範圍）。
- **[wizard](./wizard/SKILL.md)**：產生互動式 bash 精靈，引導人類完成只有他們能執行的步驟：佈建基礎架構、設定憑證或 CI 機密、走過不熟悉的第三方儀表板，或執行一次性的遷移或切換。
