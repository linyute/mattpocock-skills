# 防止子代理程式遞迴進入技能的防護

技能不會加入防止子代理程式遞迴呼叫技能或產生巢狀代理程式的防護（`/code-review` 子代理程式重新呼叫 `/code-review`、`/research` 代理程式產生另一個代理程式）。要求加入葉節點代理程式指示、深度限制或「不要呼叫此技能」之類語句，都屬於範圍之外。

## 為什麼這屬於範圍之外

停止無限的子代理程式迴圈應由框架負責，而不是技能。框架決定子代理程式能觸及哪些工具與技能，以及巢狀能有多深，所以在那裡設定的限制對每個技能同時生效。寫進某一個技能文字中的防護只涵蓋該技能，每次執行都要耗費 token，而且仍然取決於模型是否選擇遵守。

如果子代理程式無限制地遞迴或扇出，請向框架回報。

## 先前的請求

- #530: "research skill: spawned background agent can recursively re-spawn another agent (uncontrolled nesting)"
- #573: "code-review sub-agents recursively invoke /code-review and fan out" (PR #1186, "code-review: make the Standards and Spec sub-agents leaf reviewers", closed)
