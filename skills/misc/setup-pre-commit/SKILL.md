---
name: 'setup-pre-commit'
description: '在目前的儲存庫中設定 Husky pre-commit hook，搭配 lint-staged（Prettier）、型別檢查與測試。當使用者想要新增 pre-commit hook、設定 Husky、設定 lint-staged，或新增提交時的格式化/型別檢查/測試時使用。'
---

# 設定 Pre-Commit Hook

## 這會設定什麼

- **Husky** pre-commit hook
- **lint-staged** 對所有暫存檔案執行 Prettier
- **Prettier** 設定（若缺少）
- pre-commit hook 中的 **typecheck** 與 **test** 指令碼

## 步驟

### 1. 偵測套件管理員

檢查 `package-lock.json`（npm）、`pnpm-lock.yaml`（pnpm）、`yarn.lock`（yarn）、`bun.lockb`（bun）。使用存在的那一個。若不明確，預設使用 npm。

### 2. 安裝相依套件

安裝為 devDependencies：

```
husky lint-staged prettier
```

### 3. 初始化 Husky

```bash
npx husky init
```

這會建立 `.husky/` 目錄，並將 `prepare: "husky"` 加入 package.json。

### 4. 建立 `.husky/pre-commit`

寫入此檔案（Husky v9+ 不需要 shebang）：

```
npx lint-staged
npm run typecheck
npm run test
```

**調整**：將 `npm` 替換為偵測到的套件管理員。如果儲存庫的 package.json 中沒有 `typecheck` 或 `test` 指令碼，請省略那些行並告知使用者。

### 5. 建立 `.lintstagedrc`

```json
{
  "*": "prettier --ignore-unknown --write"
}
```

### 6. 建立 `.prettierrc`（若缺少）

只有在不存在 Prettier 設定時才建立。使用這些預設值：

```json
{
  "useTabs": false,
  "tabWidth": 2,
  "printWidth": 80,
  "singleQuote": false,
  "trailingComma": "es5",
  "semi": true,
  "arrowParens": "always"
}
```

### 7. 驗證

- [ ] `.husky/pre-commit` 存在且可執行
- [ ] `.lintstagedrc` 存在
- [ ] package.json 中的 `prepare` 指令碼為 `"husky"`
- [ ] `prettier` 設定存在
- [ ] 執行 `npx lint-staged` 以驗證它能運作

### 8. 提交

暫存所有已變更/已建立的檔案，並以此訊息提交：`Add pre-commit hooks (husky + lint-staged + prettier)`

這會經過新的 pre-commit hook 執行：這是確認一切正常運作的良好冒煙測試。

## 備註

- Husky v9+ 不需要在 hook 檔案中使用 shebang
- `prettier --ignore-unknown` 會略過 Prettier 無法解析的檔案（圖片等）
- pre-commit 會先執行 lint-staged（快速，僅限暫存檔案），然後是完整的型別檢查與測試
