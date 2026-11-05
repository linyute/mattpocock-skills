#!/usr/bin/env bash
# 人機協作（human-in-the-loop）重現迴圈。
# 複製此檔案，編輯下方的步驟後執行。
# 代理程式執行腳本；使用者在自己的終端機中依提示操作。
#
# 用法：
#   bash hitl-loop.template.sh
#
# 兩個輔助函式：
#   step "<指示>"          → 顯示指示，等待按下 Enter
#   capture VAR "<問題>"      → 顯示問題，將回應讀入 VAR
#
# 結束時，擷取到的值會以 KEY=VALUE 格式印出，供代理程式解析。
#
# `capture` 會將其值印回終端機，代理程式會從那裡讀取，
# 因此請擷取觀察結果，並把登入的動作留給使用者以 `step` 完成。

set -euo pipefail

step() {
  printf '\n>>> %s\n' "$1"
  read -r -p "    [完成後按 Enter] " _
}

capture() {
  local var="$1" question="$2" answer
  printf '\n>>> %s\n' "$question"
  read -r -p "    > " answer
  printf -v "$var" '%s' "$answer"
}

# --- 在下方編輯 ---------------------------------------------------------

step "開啟 http://localhost:3000 的應用程式並登入。"

capture ERRORED "點擊「Export」按鈕。是否擲出錯誤？(y/n)"

capture ERROR_MSG "貼上錯誤訊息（或輸入 'none'）："

# --- 在上方編輯 ---------------------------------------------------------

printf '\n--- 已擷取 ---\n'
printf 'ERRORED=%s\n' "$ERRORED"
printf 'ERROR_MSG=%s\n' "$ERROR_MSG"
