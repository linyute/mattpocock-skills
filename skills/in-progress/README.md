# 進行中

測試版。這些技能刻意公開：試用它們，並告訴我哪裡壞了。在它們升級到穩定的分類之前，它們不包含在外掛與最上層 README 中，也沒有文件頁面，而且可能在沒有預警的情況下變更或消失。

外掛不會提供這些。請直接安裝其中一個：

```bash
npx skills@latest add mattpocock/skills --skill=<name>
```

- **[loop-me](./loop-me/SKILL.md)**：跨多個工作階段，將自己拷問成可實作的工作流程規格，並以目前目錄作為有狀態的工作區。使用者呼叫。
- **[writing-beats](./writing-beats/SKILL.md)**：將文章塑造成節拍的旅程，採選擇你自己的冒險風格。挑選一個起始節拍，只寫該節拍，然後轉向下一個，直到文章自然結束。
- **[writing-fragments](./writing-fragments/SKILL.md)**：拷問工作階段，從你身上挖掘片段（各式各樣的寫作碎塊），並將它們附加到單一文件中，作為未來文章的原始素材。
- **[writing-shape](./writing-shape/SKILL.md)**：取得一個包含原始素材的 markdown 檔案，逐段將它塑造成文章，並在每一步爭論格式的選擇。
- **[claude-handoff](./claude-handoff/SKILL.md)**：將目前的對話交接給全新的背景代理程式，讓它立即接手工作，並透過 `claude --bg` 以交接摘要作為起點。使用者呼叫。
- **[setup-ts-deep-modules](./setup-ts-deep-modules/SKILL.md)**：將 dependency-cruiser 接進 TypeScript 儲存庫，讓每個套件都是深層模組：實作隱藏在子資料夾中，只能透過其進入點檔案存取，測試也透過這些進入點來演練它。使用者呼叫。
- **[software-factory](./software-factory/SKILL.md)**：設計軟體工廠的共同語言：它執行的任務，以及它所接入的服務。與拷問工作階段一起呼叫。使用者呼叫。
