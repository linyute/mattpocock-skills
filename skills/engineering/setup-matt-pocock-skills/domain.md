# 領域文件

工程技能在探索程式碼庫時，應如何使用此儲存庫的領域文件。

## 探索之前，先讀這些

- 儲存庫根目錄的 **`GLOSSARY.md`**，或
- 若儲存庫根目錄存在 **`GLOSSARY-MAP.md`**：它會指向每個情境各一個 `GLOSSARY.md`。讀取與該主題相關的每一個。
- **`docs/adr/`**：讀取涉及你即將處理之區域的 ADR。在多情境的儲存庫中，也要檢查 `src/<context>/docs/adr/` 中限於該情境的決策。

如果這些檔案有任何一個不存在，**默默繼續**。不要標示它們的缺席；不要預先建議建立它們。`/domain-modeling` 技能（透過 `/grill-with-docs` 與 `/improve-codebase-architecture` 觸及）會在用語或決策真正被解決時，延遲建立它們。

## 檔案結構

單一情境的儲存庫（大多數儲存庫）：

```
/
├── GLOSSARY.md
├── docs/adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
└── src/
```

多情境的儲存庫（根目錄存在 `GLOSSARY-MAP.md`）：

```
/
├── GLOSSARY-MAP.md
├── docs/adr/                          ← 全系統的決策
└── src/
    ├── ordering/
    │   ├── GLOSSARY.md
    │   └── docs/adr/                  ← 特定情境的決策
    └── billing/
        ├── GLOSSARY.md
        └── docs/adr/
```

## 使用詞彙表的詞彙

當你的輸出指名某個領域概念時（在議題標題、重構提案、假設、測試名稱中），請使用 `GLOSSARY.md` 中所定義的用語。不要偏移到詞彙表明確避免的同義詞。

如果你需要的概念還不在詞彙表中，那是個訊號：要嘛你正在發明專案不使用的語言（請重新考慮），要嘛確實有缺口（記下來交給 `/domain-modeling`）。

## 標示 ADR 衝突

如果你的輸出與既有的 ADR 相矛盾，請明確指出，而不是默默覆寫：

> _與 ADR-0007（event-sourced orders）相矛盾，但值得重新開啟，因為……_
