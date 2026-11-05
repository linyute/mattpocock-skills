#!/usr/bin/env bash
#
# 精靈（wizard）逐步引導使用者完成手動流程。
# 由 /wizard 技能產生。
#
# 「STAGES」標記以上的所有內容都是精靈函式庫：請勿手動編輯。
# 請在標記以下撰寫各步驟的階段（stage）。

set -euo pipefail

# ──────────────────────────────────────────────────────────────────────────
# 精靈函式庫：愉悅且一致的使用者體驗，在每個精靈中完全相同。
# ──────────────────────────────────────────────────────────────────────────

if [[ -t 1 ]] && command -v tput >/dev/null 2>&1 && [[ "$(tput colors 2>/dev/null || echo 0)" -ge 8 ]]; then
  BOLD=$(tput bold); DIM=$(tput dim); RESET=$(tput sgr0)
  BLUE=$(tput setaf 4); GREEN=$(tput setaf 2); YELLOW=$(tput setaf 3)
else
  BOLD=""; DIM=""; RESET=""; BLUE=""; GREEN=""; YELLOW=""
fi

# 作者在階段區段的開頭設定此值。
TOTAL_STAGES=0

_STAGE_INDEX=0
ENV_FILE="${ENV_FILE:-.env}"
WRITTEN_ENV=()    # 本次執行寫入 ENV_FILE 的 KEY
WRITTEN_SECRET=() # 本次執行設定的 secret NAME
SKIPPED=()        # 無法完成的事項（例如缺少 gh）

# _clear 會清除終端機畫面，使畫面上只顯示目前的步驟。當輸出不是終端機時
# 不做任何事，讓經由管線輸出的記錄仍保持可讀。
_clear() {
  [[ -t 1 ]] || return 0
  if command -v tput >/dev/null 2>&1 && tput clear 2>/dev/null; then return 0; fi
  printf '\033[2J\033[3J\033[H'
}

# banner "標題" 顯示開場畫面：此精靈的用途。
banner() {
  _clear
  printf '\n%s%s  %s%s\n' "$BOLD" "$BLUE" "$1" "$RESET"
  printf '%s  %s stages%s\n\n' "$DIM" "$TOTAL_STAGES" "$RESET"
  printf '%s  由你操作瀏覽器；此精靈會明確告訴你該做什麼，並\n' "$DIM"
  printf '  擷取你複製回來的值。隨時可按 Ctrl-C 停止，之後再重新執行，\n'
  printf '  因為它會記住已儲存的值。%s\n' "$RESET"
  pause "準備好開始了嗎？"
}

# stage "名稱" 會清除畫面，接著宣告一個階段並顯示進度。
# 清除畫面可讓螢幕上只保留目前的步驟。
stage() {
  _clear
  _STAGE_INDEX=$((_STAGE_INDEX + 1))
  printf '\n%s%s▸ 階段 %s/%s · %s%s\n' \
    "$BOLD" "$BLUE" "$_STAGE_INDEX" "$TOTAL_STAGES" "$1" "$RESET"
}

# say "..." 印出一行純文字指示。
say()  { printf '  %s\n' "$1"; }
# step "..." 是使用者在瀏覽器中要採取的動作，帶有編號的感覺。
step() { printf '  %s•%s %s\n' "$BLUE" "$RESET" "$1"; }
note() { printf '  %s%s%s\n' "$DIM" "$1" "$RESET"; }
warn() { printf '  %s⚠ %s%s\n' "$YELLOW" "$1" "$RESET"; }

# open_url URL 在使用者的瀏覽器中開啟網址，跨平台，包含 WSL。
open_url() {
  local url="$1"
  printf '  %s↗ 正在開啟%s %s\n' "$GREEN" "$RESET" "$url"
  { if   command -v wslview     >/dev/null 2>&1; then wslview "$url"
    elif command -v explorer.exe >/dev/null 2>&1; then explorer.exe "$url"
    elif command -v xdg-open    >/dev/null 2>&1; then xdg-open "$url"
    elif command -v open        >/dev/null 2>&1; then open "$url"
    else false; fi
  } >/dev/null 2>&1 || warn "無法開啟瀏覽器，請手動前往：$url"
}

# pause "訊息" 等待使用者確認已完成手動操作的部分。
pause() {
  printf '  %s%s%s ' "$DIM" "${1:-按 Enter 繼續}" "$RESET"
  read -r _ || true
}

# confirm "問題" 是 y/N 確認關卡；回答 yes 時回傳成功。
confirm() {
  local reply=""
  printf '  %s? %s [y/N] ' "$YELLOW" "$1"
  read -r reply || true
  [[ "$reply" =~ ^[Yy] ]]
}

# _existing KEY：KEY 在 ENV_FILE 中目前的值（若有），並還原 write_env 所加的單引號，
# 或一般 dotenv 雙引號值的引號。
_existing() {
  [[ -f "$ENV_FILE" ]] || return 1
  local line value sq="'\\''"; line=$(grep -E "^${1}=" "$ENV_FILE" | tail -n1) || return 1
  value="${line#*=}"
  if [[ "$value" == \'*\' ]]; then value="${value:1:${#value}-2}"; value="${value//"$sq"/\'}"
  elif [[ "$value" == \"*\" ]]; then
    value="${value:1:${#value}-2}"
    [[ "$value" == *[\\\$\"]* ]] && return 1   # 含跳脫字元、$ 或 "：無法安全解碼；重新詢問
  fi
  printf '%s' "$value"
}

# ask KEY "提示" 將輸入的值讀入 $KEY。重新執行時會提供現有的 .env 值作為
# 預設值（按 Enter 保留）。輸入內容可見（非機密），以 Readline
# 編輯。若遇到 EOF 且沒有輸入則失敗。
ask() {
  local key="$1" prompt="$2" current input s=$'\001' e=$'\002' p rc=0
  current=$(_existing "$key" || true)
  # Readline 需要將色彩碼包在 \001..\002 之間才能正確放置游標。
  p="  $s$BOLD$e$prompt$s$RESET$e "
  [[ -n "$current" ]] && p+="$s$DIM$e[按 Enter 保留目前值]$s$RESET$e "
  read -e -r -p "$p" input || rc=1
  if (( rc )) && [[ -z "$input" ]]; then return 1; fi
  [[ -z "$input" && -n "$current" ]] && input="$current"
  printf -v "$key" '%s' "$input"
}

# ask_secret KEY "提示" 類似 ask，但輸入內容會被隱藏。
ask_secret() {
  local key="$1" prompt="$2" current input rc=0
  current=$(_existing "$key" || true)
  if [[ -n "$current" ]]; then
    printf '  %s%s%s %s[按 Enter 保留目前值]%s ' "$BOLD" "$prompt" "$RESET" "$DIM" "$RESET"
  else
    printf '  %s%s%s ' "$BOLD" "$prompt" "$RESET"
  fi
  read -rs input || rc=1
  printf '\n'
  if (( rc )) && [[ -z "$input" ]]; then return 1; fi
  [[ -z "$input" && -n "$current" ]] && input="$current"
  printf -v "$key" '%s' "$input"
}

# write_env KEY VALUE 會將 KEY='VALUE' 更新或插入 ENV_FILE（取代任何既有的
# 行）並設定 $KEY。具冪等性。以 0600 權限模式建立 ENV_FILE；會透過
# 符號連結寫入，並保留既有檔案的權限模式。
write_env() {
  local key="$1" value="$2" tmp sq="'\\''"
  [[ -e "$ENV_FILE" ]] || (umask 077 && : > "$ENV_FILE")
  tmp=$(mktemp)
  grep -vE "^${key}=" "$ENV_FILE" > "$tmp" || true
  printf "%s='%s'\n" "$key" "${value//\'/$sq}" >> "$tmp"
  cat "$tmp" > "$ENV_FILE"
  rm -f "$tmp"
  printf -v "$key" '%s' "$value"
  WRITTEN_ENV+=("$key")
  printf '  %s✓ 已寫入%s %s → %s\n' "$GREEN" "$RESET" "$key" "$ENV_FILE"
}

# set_secret NAME VALUE 透過 gh 設定 GitHub Actions 儲存庫 secret。若 gh 無法使用或未驗證，
# 則退而顯示警告（並記錄下來）。
set_secret() {
  local name="$1" value="$2"
  if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
    if printf '%s' "$value" | gh secret set "$name" >/dev/null 2>&1; then
      WRITTEN_SECRET+=("$name")
      printf '  %s✓ 已設定%s GitHub secret %s\n' "$GREEN" "$RESET" "$name"
      return
    fi
  fi
  SKIPPED+=("GitHub secret $name（請手動設定：gh secret set $name）")
  warn "已略過 GitHub secret $name：gh 尚未就緒；請稍後再設定"
}

# set_var NAME VALUE 設定 GitHub Actions 儲存庫變數（非機密）。
set_var() {
  local name="$1" value="$2"
  if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
    if gh variable set "$name" --body "$value" >/dev/null 2>&1; then
      printf '  %s✓ 已設定%s GitHub 變數 %s\n' "$GREEN" "$RESET" "$name"
      return
    fi
  fi
  SKIPPED+=("GitHub 變數 $name")
  warn "已略過 GitHub 變數 $name，gh 尚未就緒；請稍後再設定"
}

# finish 會清除畫面，接著顯示所有已設定項目的結尾摘要。
finish() {
  _clear
  printf '\n%s%s  ✓ 設定完成%s\n' "$BOLD" "$GREEN" "$RESET"
  (( ${#WRITTEN_ENV[@]} ))    && note "已將 ${#WRITTEN_ENV[@]} 個值寫入 $ENV_FILE：${WRITTEN_ENV[*]}"
  (( ${#WRITTEN_SECRET[@]} )) && note "已設定 ${#WRITTEN_SECRET[@]} 個 GitHub secret：${WRITTEN_SECRET[*]}"
  if (( ${#SKIPPED[@]} )); then
    printf '\n'; warn "仍需手動完成："
    for s in "${SKIPPED[@]}"; do note "  - $s"; done
  fi
  printf '\n'
}

# ──────────────────────────────────────────────────────────────────────────
# STAGES：請撰寫此區段。使用者每個步驟對應一個 stage()。
# 請取代下方的範例。將 TOTAL_STAGES 設為與你撰寫的階段數相符。
# 請將每個階段都放在 run_wizard 內，且最後一行保持原樣：這樣 bash 會在第一個提示前
# 先解析整個檔案，因此執行中途編輯也不會造成損壞。
# ──────────────────────────────────────────────────────────────────────────

run_wizard() {

TOTAL_STAGES=1

banner "Stripe 設定"

# ── 範例階段：請替換為你實際的步驟 ───────────────────────────
stage "Stripe：API 金鑰"
say "我們將取得你的 Stripe 測試金鑰，並儲存供本機開發與 CI 使用。"
open_url "https://dashboard.stripe.com/test/apikeys"
step "在 API 金鑰頁面，複製 Publishable key（以 pk_test_ 開頭）。"
ask STRIPE_PUBLISHABLE_KEY "貼上 publishable key："
step "點擊 Secret key 該列的「Reveal test key」，然後複製。"
ask_secret STRIPE_SECRET_KEY "貼上 secret key："
write_env STRIPE_PUBLISHABLE_KEY "$STRIPE_PUBLISHABLE_KEY"
write_env STRIPE_SECRET_KEY "$STRIPE_SECRET_KEY"
set_secret STRIPE_SECRET_KEY "$STRIPE_SECRET_KEY"   # CI 需要這一個
# ──────────────────────────────────────────────────────────────────────────

finish
}

run_wizard "$@"; exit
