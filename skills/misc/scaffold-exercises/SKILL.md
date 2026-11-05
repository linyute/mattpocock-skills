---
name: scaffold-exercises
description: '建立包含章節、問題、解答與說明文件，且能通過 lint 的練習目錄結構。適用於使用者想要建立練習骨架、建立練習樣板，或設定新的課程章節時。'
---

# 建立練習骨架

建立能通過 `pnpm ai-hero-cli internal lint` 的練習目錄結構，然後以 `git commit` 提交。

## 目錄命名

- **章節**：`exercises/` 內的 `XX-section-name/`（例如 `01-retrieval-skill-building`）
- **練習**：章節內的 `XX.YY-exercise-name/`（例如 `01.03-retrieval-with-bm25`）
- 章節編號 = `XX`，練習編號 = `XX.YY`
- 名稱採用 dash-case（小寫、連字號）

## 練習變體

每個練習至少需要下列其中一個子資料夾：

- `problem/` - 含有 TODO 的學員工作區
- `solution/` - 參考實作
- `explainer/` - 概念性教材，沒有 TODO

建立樣板時，除非計畫另有指定，預設使用 `explainer/`。

## 必要檔案

每個子資料夾（`problem/`、`solution/`、`explainer/`）都需要一個 `readme.md`，且該檔案：

- **不可為空**（必須有實際內容，即使只有一行標題也可以）
- 沒有失效連結

建立樣板時，建立一個包含標題與描述的最小 readme：

```md
# Exercise Title

Description here
```

如果子資料夾中有程式碼，還需要一個 `main.ts`（超過 1 行）。但對於樣板而言，只有 readme 的練習也可以。

## 工作流程

1. **解析計畫** - 擷取章節名稱、練習名稱與變體類型
2. **建立目錄** - 對每個路徑執行 `mkdir -p`
3. **建立樣板 readme** - 每個變體資料夾一個含標題的 `readme.md`
4. **執行 lint** - `pnpm ai-hero-cli internal lint` 以進行驗證
5. **修正任何錯誤** - 反覆進行，直到 lint 通過

## Lint 規則摘要

Linter（`pnpm ai-hero-cli internal lint`）會檢查：

- 每個練習都有子資料夾（`problem/`、`solution/`、`explainer/`）
- `problem/`、`explainer/` 或 `explainer.1/` 至少存在一個
- 主要子資料夾中存在 `readme.md` 且不為空
- 沒有 `.gitkeep` 檔案
- 沒有 `speaker-notes.md` 檔案
- readme 中沒有失效連結
- readme 中沒有 `pnpm run exercise` 指令
- 每個子資料夾都需要 `main.ts`，除非它只有 readme

## 移動/重新命名練習

重新編號或移動練習時：

1. 使用 `git mv`（而不是 `mv`）重新命名目錄 - 保留 git 歷史
2. 更新數字前綴以維持順序
3. 移動後重新執行 lint

範例：

```bash
git mv exercises/01-retrieval/01.03-embeddings exercises/01-retrieval/01.04-embeddings
```

## 範例：依計畫建立樣板

給定如下的計畫：

```
Section 05: Memory Skill Building
- 05.01 Introduction to Memory
- 05.02 Short-term Memory (explainer + problem + solution)
- 05.03 Long-term Memory
```

建立：

```bash
mkdir -p exercises/05-memory-skill-building/05.01-introduction-to-memory/explainer
mkdir -p exercises/05-memory-skill-building/05.02-short-term-memory/{explainer,problem,solution}
mkdir -p exercises/05-memory-skill-building/05.03-long-term-memory/explainer
```

然後建立 readme 樣板：

```
exercises/05-memory-skill-building/05.01-introduction-to-memory/explainer/readme.md -> "# Introduction to Memory"
exercises/05-memory-skill-building/05.02-short-term-memory/explainer/readme.md -> "# Short-term Memory"
exercises/05-memory-skill-building/05.02-short-term-memory/problem/readme.md -> "# Short-term Memory"
exercises/05-memory-skill-building/05.02-short-term-memory/solution/readme.md -> "# Short-term Memory"
exercises/05-memory-skill-building/05.03-long-term-memory/explainer/readme.md -> "# Long-term Memory"
```
