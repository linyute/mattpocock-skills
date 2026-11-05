# 生產力

通用的工作流程工具，不限於程式碼。

## 使用者呼叫

只有在你輸入時才能觸發（Claude Code：`disable-model-invocation: true`；Codex：`agents/openai.yaml` 中的 `policy.allow_implicit_invocation: false`）。

- **[grill-me](./grill-me/SKILL.md)**：針對計畫或設計被不留情面地訪談，直到設計樹的每個分支都解決為止。
- **[handoff](./handoff/SKILL.md)**：將目前的對話壓縮成交接文件，讓另一個代理程式可以繼續工作。
- **[teach](./teach/SKILL.md)**：跨多個工作階段教導使用者新技能或概念，並以目前目錄作為有狀態的教學工作區。
- **[to-questionnaire](./to-questionnaire/SKILL.md)**：將你無法獨自回答的決策，轉成交給唯一能回答的那個人的 Markdown 問卷（非同步填寫，或在會議中一起完成）。
- **[wait-what](./wait-what/SKILL.md)**：在某則訊息沒能傳達的當下觸發它。代理程式會以白話、並使用你 `GLOSSARY.md` 的詞彙，連同你所缺少的上下文重新說明。

## 模型呼叫

模型或使用者皆可觸發（具備豐富的觸發措辭，讓模型能夠使用它們）。

- **[grilling](./grilling/SKILL.md)**：不留情面地訪談使用者關於計畫、決策或構想，直到設計樹的每個分支都解決為止。
- **[writing-for-agents](./writing-for-agents/SKILL.md)**：為代理程式撰寫文件：技能、AGENTS.md/CLAUDE.md，以及代理程式透過指標存取的任何文件。
