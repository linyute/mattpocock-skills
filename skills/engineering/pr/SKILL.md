---
name: 'pr'
description: '撰寫 PR 內文時使用。'
metadata:
  credits:
    skill: 'show-me'
    author: 'Dex Horthy'
    organisation: 'Humanlayer'
    url: 'https://github.com/humanlayer/skills/blob/main/plugins/show-me/skills/show-me/SKILL.md'
---

撰寫 PR 內文時，請使用此範本：

```markdown
## Summary

<圖表、差異草圖或樹狀圖>

## Evidence

- **Before:** <螢幕截圖／輸出／失敗的測試執行>
  **After:** <螢幕截圖／輸出／通過的測試執行>

## Merge Danger

**Door:** <單向或雙向>

<選填：說明>

**Blast Radius:** <一個字的描述>

<選填：合併可能造成的後果>
```

## 區段

略過所有前言，文字保持簡短。使用 `GLOSSARY.md` 中使用者的領域語言。

### Summary

選擇能讓重點清楚呈現的最小檢視。

- 以虛擬碼呈現邏輯或演算法：

```text
on(save)
  if 內容未變更
    return 快取的結果
  write 新內容
  return 最新的結果
```

- 以呼叫樹呈現執行階段的控制流程：

```text
submitForm
  createSession
    persistPrompt
    launchAgent
  navigateToSession
```

- 以元件樹呈現 UI 結構，包含重要的狀態與模組邊界：

```text
<SessionPage> (apps/example/src/routes/session.tsx)
  useSessionEvents()
  <SessionToolbar>
    <RunSkillButton> (packages/ui)
```

- 以淺層檔案樹呈現檔案職責或大範圍重構：

```text
src/
├── commands/       # 解析使用者動作
├── sessions/       # 擁有工作階段狀態
└── transport/      # 傳送 API 請求
```

- 以 Mermaid 呈現元件互動、控制流程或資料流程：

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant Daemon
    User->>UI: choose command
    UI->>Daemon: send expanded prompt
    Daemon-->>UI: stream result
```

- 當重點是什麼有所變更、且周圍的形狀已經存在時，使用 `diff`。讓差異的形式符合主題。

針對元件變更：

```diff
 <SessionPage>
   useSessionEvents()
   <SessionToolbar>
+    <RunSkillButton />
   <SessionTimeline>
+    <SkillResultCard />
```

針對檔案配置變更：

```diff
 src/
 ├── commands/
+│   └── show-me.ts       # 展開斜線命令
 ├── sessions/
-└── transport.ts
+└── transport/
+    ├── client.ts
+    └── stream.ts
```

針對呼叫樹或呼叫堆疊變更：

```diff
 submitForm
   createSession
     persistPrompt
+    expandSkillMention
     launchAgent
-  navigateToSession
+  navigateToSession
+    subscribeToEvents
```

針對狀態或控制流程變更：

```diff
 on(save)
-  write 內容
+  if 內容未變更
+    return 快取的結果
+  write 新內容
+  invalidate 快取
```

- 當大部分內容都是新的、省略的情境會隱藏歸屬或順序，或使用者需要可複製的目標形狀時，顯示整個區塊：

```ts
function expandSkill(command: string): string {
  const skillName = command.slice(1);
  return `use the ${skillName} skill`;
}
```

#### 指引

將每個視覺內容放在它所支援的簡短文字旁邊。只保留回答使用者當前問題、或解決當前討論重點的選項所需的呼叫、檔案、屬性（props）、狀態與邊界。

你可以使用其中一種，也可以使用數種，但不太可能全部都用。運用你的判斷，不要讓使用者應接不暇。

### Evidence

證明變更有效的具體證據。顯示之前與之後。

螢幕截圖是 S 級：當環境已設定好、且變更是視覺性的時候。

以執行為基礎的證據是 A 級。測試結果、主控台輸出。使用虛擬碼，顯示現在失敗與通過的確切測試。

### Merge Danger

描述這是單向門還是雙向門。雙向門可以走回頭路，單向門則不行。容易回復的 PR 風險較低。涉及破壞性動作或難以逆轉的決策的變更，就是單向門。

影響範圍（blast radius）是此 PR 所帶來變更的潛在影響或範疇。請考慮所有可能性。例如版面位移、對使用者端的破壞、行動裝置響應性等。
