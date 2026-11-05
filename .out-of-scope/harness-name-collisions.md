# 為了迴避框架內建指令而重新命名技能

技能名稱不會因為框架內建了同名的指令或技能（`/prototype`、`/research`、`/code-review` 等等）而更動。為了避免衝突而要求重新命名技能或新增別名，都屬於範圍之外。

## 為什麼這屬於範圍之外

框架隨時都在新增內建項目，而且每個框架各自挑選名稱。每次有其中一個撞上我們已在使用的名稱就重新命名，意味著要在 Claude Code、Copilot、Devin 與其他框架之間追逐一個移動的目標，而且每次都會破壞每位使用者的肌肉記憶，以及技能之間的每個交叉參照。

框架如何處理兩個同名事物，是框架的行為，不是技能的。無論哪種情況，技能文字都是正確的。

出路是帶命名空間的呼叫。Claude Code 外掛會以其外掛名稱公開每個技能，所以你永遠可以明確地觸及我們的技能：

```
/mattpocock-skills:research
/mattpocock-skills:code-review
```

如果你是用 skills.sh 安裝的，這些檔案是你的：在你的副本中重新命名資料夾與 `name:` 欄位。

如果框架完全沒給你任何方式觸及帶命名空間或已重新命名的技能，請向該框架回報。

## 先前的請求

- #423: "/code-review shadows Claude Code own review skill"
- #483: "/code-review name clash with Claude Code built-in"
- #857: "Rename the research skill to avoid conflict with Copilot's built-in /research command"
- #1019: "Shorthand `/prototype` conflicts with hidden new Claude Code built-in skill `/prototype`"
- #1037: "Skill name overlap with devin cli inbuilt commands"
