# 在評判面向代理程式之寫作的技能中延遲載入 `writing-for-agents`

`retro` 在每次執行時都會載入 `writing-for-agents`，而不只是在它寫入之前。要求將該載入延後到技能編輯某個技能、`AGENTS.md`/`CLAUDE.md` 或文件時才進行，不在範圍之內。

## 為何不在範圍之內

`writing-for-agents` 不只是風格指南。它定義了什麼是無作用的指示，以及什麼造就好的技能，而 `retro` 在寫入任何東西之前，就用這些定義來評判它所讀取的引導檔案。一個只讀取並回報的 retro 仍然需要它。若延遲載入，「無作用」與「技能」這些候選項目就會在沒有衡量標準的情況下被評判。

## 先前的請求

- #1238：「retro: load writing-for-agents only before writing」（已關閉）
