---
name: git-guardrails-claude-code
description: '設定 Claude Code 掛鉤，在危險的 git 指令（push、reset --hard、clean、branch -D 等）執行之前將其封鎖。適用於使用者想防止具破壞性的 git 操作、加入 git 安全掛鉤，或在 Claude Code 中封鎖 git push/reset 時。'
---

# 設定 Git 護欄

設定一個 PreToolUse 掛鉤，在 Claude 執行危險的 git 指令之前攔截並封鎖它們。

## 會被封鎖的項目

- `git push`（所有變體，包括 `--force`）
- `git reset --hard`
- `git clean -f` / `git clean -fd`
- `git branch -D`
- `git checkout .` / `git restore .`

被封鎖時，Claude 會看到一則訊息，告知它沒有權限存取這些指令。

## 步驟

### 1. 詢問範圍

詢問使用者：要安裝在**僅此專案**（`.claude/settings.json`），還是**所有專案**（`~/.claude/settings.json`）？

### 2. 複製掛鉤指令碼

隨附的指令碼位於：[scripts/block-dangerous-git.sh](scripts/block-dangerous-git.sh)

依範圍將它複製到目標位置：

- **專案**：`.claude/hooks/block-dangerous-git.sh`
- **全域**：`~/.claude/hooks/block-dangerous-git.sh`

以 `chmod +x` 使其可執行。

### 3. 將掛鉤加入設定

加入到適當的設定檔：

**專案**（`.claude/settings.json`）：

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/block-dangerous-git.sh"
          }
        ]
      }
    ]
  }
}
```

**全域**（`~/.claude/settings.json`）：

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/block-dangerous-git.sh"
          }
        ]
      }
    ]
  }
}
```

如果設定檔已經存在，請將掛鉤合併到既有的 `hooks.PreToolUse` 陣列中。不要覆寫其他設定。

### 4. 詢問是否要自訂

詢問使用者是否想從封鎖清單中新增或移除任何模式。並據此編輯複製過去的指令碼。

### 5. 驗證

執行快速測試：

```bash
echo '{"tool_input":{"command":"git push origin main"}}' | <path-to-script>
```

應以結束碼 2 結束，並將 BLOCKED 訊息輸出到 stderr。
