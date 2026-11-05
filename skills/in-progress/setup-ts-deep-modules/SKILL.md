---
name: 'setup-ts-deep-modules'
description: '將 dependency-cruiser 接入 TypeScript 儲存庫，使每個套件成為深模組，實作隱藏在子資料夾中，只能透過其進入點檔案存取。由使用者呼叫。'
disable-model-invocation: true
---

# 設定 TS 深模組

讓此儲存庫中的每個套件都成為**深模組**：小巧的介面背後藏著大量行為。套件的公開表面是它的**進入點**（位於套件根目錄的檔案），子資料夾中的一切都是隱藏的。此技能會安裝 [dependency-cruiser](https://github.com/sverweij/dependency-cruiser) 以及讓進入點成為唯一入口的規則，然後證明這些規則確實有效。

關於詞彙（深模組、介面、接縫、深度），呼叫 Skill 工具並傳入 "codebase-design"，並全程使用其用語。

## 此技能強制的結構

```
src/packages/
  <name>/
    index.ts        ← 進入點（公開）。從外部匯入這個。
    client.ts       ← 另一個進入點。套件可以公開數個。
    lib/            ← 實作：對外隱藏，內部可自由互相匯入。
    tests/          ← 同位置的測試與測試資料（子資料夾，因此為私有）。
```

公開表面是套件的**根檔案**，而不是某個指定的 `index.ts`。依慣例，實作放在 `lib/`，測試放在 `tests/`，讓每個套件都有相同的雙資料夾結構。不過規則本身是通用的：*任何*子資料夾中的*任何東西*都是私有的，因此你永遠不必為了新增資料夾而擴充設定。

四條規則，全部為 `error`：

1. **進入點邊界**：套件之外的程式碼（應用程式程式碼或其他套件）只能匯入該套件的進入點（其根檔案），絕不能匯入其子資料夾中的任何東西。
2. **套件內自由**：套件自己的檔案可以自由地互相匯入。
3. **測試經由進入點**：`<pkg>/tests/` 下的檔案可以匯入任何套件的進入點以及自己的 `tests/` 測試資料，但絕不能匯入任何套件的子資料夾內部（連自己的也不行）。跨套件的整合測試沒問題；深層匯入不行。
4. **無循環**：沒有相依循環。

**是進入點，不是 barrel。** 因為公開表面是*每一個*根檔案，套件可以公開數個小的進入點（`index.ts`、`client.ts`、`server.ts`），而不是把一切都導入一個巨大的 `index.ts`。不鼓勵重新匯出整個子樹的 barrel 檔案；讓進入點保持小巧，並把實作隱藏在子資料夾中。

分層（哪些套件可以相依於哪些）是*不同*的關注點，在設定中留作註解掉的樁，由此儲存庫自行填寫。

## 步驟

### 1. 偵測環境

- **套件管理員**：`pnpm-lock.yaml` → pnpm，`yarn.lock` → yarn，`bun.lockb` → bun，否則為 npm。以下每個指令都使用它（`pnpm`/`yarn`/`npm run`/`bunx`）。
- **套件根目錄**：如果 `src/` 存在就用 `src/packages`，否則用 `packages`。如果儲存庫已有不同的明顯慣例，向使用者確認你的選擇。
- **既有設定**：檢查是否有 `.dependency-cruiser.*` 檔案。如果有，**不要**覆寫：把四條規則與選項合併進去，並告訴使用者你加了什麼。

**完成條件：** 套件管理員、套件根目錄與既有設定狀態都已知。

### 2. 安裝 dependency-cruiser

以偵測到的套件管理員將 `dependency-cruiser` 安裝為 devDependency。

**完成條件：** `dependency-cruiser` 位於 `devDependencies`。

### 3. 撰寫設定

將 [`dependency-cruiser.config.cjs`](./dependency-cruiser.config.cjs) 複製到儲存庫根目錄，命名為 `.dependency-cruiser.cjs`。將 `PACKAGES_ROOT` 設為步驟 1 偵測到的根目錄。這些規則以路徑深度為基礎且與副檔名無關，因此不需要再調整其他東西。

**完成條件：** `.dependency-cruiser.cjs` 存在且 `PACKAGES_ROOT` 正確，並且四條 forbidden 規則都在。

### 4. 接入檢查流程

- 新增 `lint:boundaries` 指令碼：`depcruise <packages-root>`（或 `depcruise src`）。
- 將它併入儲存庫的總括檢查指令，也就是已經執行型別檢查的那個（例如 `check` / `ci` / `validate` 指令碼）。**不要**動 `tsconfig` 或新增路徑別名。
- 如果沒有總括指令碼，就新增 `lint:boundaries` 並告訴使用者把它納入 CI。

**完成條件：** `lint:boundaries` 存在，並與型別檢查在同一個指令中執行。

### 5. 建立範例套件的骨架

建立一個要提交的 `<packages-root>/example/` 作為可複製的範本：

- `index.ts` 是進入點。匯出一個委派給內部檔案的函式（讓套件明顯是*深*的，而不是單純的轉手）。
- `lib/impl.ts`：位於**子資料夾**中的內部檔案，由 `index.ts` 匯入，外部無法存取。
- `tests/example.test.ts` **只**匯入 `../index`（進入點），並對公開函式進行斷言。

告訴使用者這是供複製或刪除的起始範本。

**完成條件：** 範例套件存在，透過根進入點公開其行為，並將 `impl` 隱藏在子資料夾中。

### 6. 證明規則確實有效

這是整個技能的完成準則：遇到違規卻不失敗的設定一文不值。

1. 執行 `lint:boundaries`。它在乾淨的範例上必須**通過**。
2. 暫時在 `tests/example.test.ts` 中加入深層匯入（例如 `import { thing } from "../lib/impl"`）。再次執行 `lint:boundaries`；它必須以 `tests-through-entrypoints` **失敗**。
3. 還原深層匯入。再執行一次，它必須**通過**。

**完成條件：** 你已觀察到通過、接著因深層匯入而失敗、然後再次通過。如果步驟 2 沒有失敗，表示規則接得不正確，因此在結束前先修正。

### 7. 記錄慣例

在套件資料夾**中**撰寫一份 `README.md`（`<packages-root>/README.md`，緊鄰它所管轄的套件），涵蓋：`src/packages/<name>/` 的版面配置（進入點在根目錄、`lib/` 放實作、`tests/` 放測試）、「只能透過套件的進入點（其根檔案）匯入」，以及如何執行 `lint:boundaries`。要明確**不鼓勵 barrel 檔案**：改為公開數個小的進入點，而不是透過單一 index 重新匯出整個子樹。內容限於可複製的片段，加上四條規則各一段。

接著從儲存庫的代理程式指示檔案（有 `CLAUDE.md` 就用它，否則用 `AGENTS.md`，兩者都沒有就建立 `AGENTS.md`）加入一個指向它的**上下文指標**。一行就夠，例如 `Packages are deep modules: see [src/packages/README.md](./src/packages/README.md) before adding or importing one.` 這能讓代理程式發現邊界規則，而不是意外踩到。

**完成條件：** `<packages-root>/README.md` 存在並且不鼓勵 barrel，且儲存庫的 `CLAUDE.md`/`AGENTS.md` 連結到它。

## 備註

- 設定中的 `$1` 反向參照（dependency-cruiser 的群組比對）讓套件能存取自己的內部，而外人不行。不要把它們攤平成各個套件各自的規則。
- 公開或私有由**深度**決定：套件的根檔案是進入點；子資料夾中的任何東西都是私有的。慣例上的子資料夾是 `lib/`（實作）與 `tests/`，但規則並未寫死它們：任何子資料夾都是私有的，因此新資料夾永遠不需要變更設定。新增進入點就只是新增一個根檔案（不需要 barrel）。
- 套件是**扁平**的：根目錄下僅有一層直接子項。套件的內部可以巢狀得任意深；套件不可包含另一個套件。
- 使用 `.cjs`（而非 `.js`），讓設定的 `module.exports` 即使在 `"type": "module"` 的儲存庫中也能運作。
