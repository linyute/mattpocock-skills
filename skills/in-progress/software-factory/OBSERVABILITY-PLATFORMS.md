# 可觀測性平台

> 調查於 2026-10，不保證是最新的。用它來建立方向感，然後自行研究目前的選項：產品、價格、限制與測試版（beta）變動很快。

用於填補可觀測性平台欄位，或刻意決定不使用的方向指引。這些類型是依**人類需要在一次執行內部看到什麼**來劃分：它的日誌、它的 agent 追蹤（每次模型呼叫與工具呼叫都是一個 span），或是該追蹤與使用者系統其餘部分的串接。自行代管（self-hosted）與 SaaS 的差異橫跨後三種類型。當一次執行應該根據平台所見採取行動時，請讓平台成為工單來源：由監控器開立工單，由某次執行讀取它。

## 執行器如何掛接

每種類型都透過五種掛鉤之一接收資料。填補欄位時，請在產品旁一併註明掛鉤。

- **Harness OTel**：agent harness 自行匯出 OpenTelemetry。Claude Code 與 Claude Agent SDK 接受 `CLAUDE_CODE_ENABLE_TELEMETRY=1` 加上 `OTEL_*` 變數，提示與工具輸出需選擇啟用；Codex CLI 則在 `config.toml` 中接受 `[otel]` 區塊。（[Claude Agent SDK](https://code.claude.com/docs/en/agent-sdk/observability)、[Claude Code](https://code.claude.com/docs/en/monitoring-usage)、[Codex config](https://developers.openai.com/codex/config-advanced)）
- **平台推送**：模型平台替你傳送追蹤，就像 Claude Managed Agents 對在 Claude Console 中設定的 OTLP 目的地所做的那樣。（[Claude docs](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api)）
- **SDK 包裝**：在執行器的程式碼中呼叫一次，例如 LangSmith 的 `configure_claude_agent_sdk()`。
- **Hook 外掛程式**：Claude Code hook 在每次 Stop 時讀取工作階段逐字稿並傳送出去，就像 Langfuse 的 Claude Code 外掛程式。
- **閘道（Gateway）**：執行器的模型基底 URL 指向一個記錄用的代理伺服器。執行器端零程式碼，且只能看到模型呼叫：harness 內部的工具呼叫仍然看不見。

OpenTelemetry 是共通的傳輸格式：harness OTel 與平台推送可進入任何 OTLP 後端。GenAI 語意慣例（`invoke_agent`、`chat`、`execute_tool` spans）仍在定案中，因此預期 span 名稱會有所變動。（[OTel GenAI agent spans](https://opentelemetry.io/docs/specs/semconv/gen-ai/gen-ai-agent-spans)）

## 類型 1：無（執行器或編排器產品所顯示的已足夠）

**是什麼**：人類在執行器或編排器本來就顯示的地方閱讀每次執行：CI 執行頁面、沙箱儀表板、儲存為執行成品的 agent 逐字稿。不需要建構掛鉤，自行代管程度與執行器相同，且成本包含在其中。

**工廠何時選擇它**：每天只有少數執行、只有一個人在看，而問題是「它失敗了嗎？它印出了什麼？」大多數工廠都從這裡開始，並在需要跨執行搜尋、每次執行的 token 或成本彙總，或比執行器保留時間更長的保留期限時，才擺脫它。

**起點**：[GitHub Actions run logs](https://docs.github.com/en/organizations/managing-organization-settings/configuring-the-retention-period-for-github-actions-artifacts-and-logs-in-your-organization)、[E2B sandbox logs and metrics](https://e2b.dev/docs)、[Daytona sandbox telemetry](https://www.daytona.io/docs/en/observability/otel-collection/)、[OpenAI Agents SDK traces](https://openai.github.io/openai-agents-python/tracing/)。沙箱產品通常會透過 OTLP 轉送相同的資料，這就是通往類型 2 的路徑。

**需查證**：每個執行器產品的保留天數；有些沙箱保留得很少（Daytona：3 天，截至 2026-10）。

## 類型 2：LLM 與 agent 追蹤平台

**是什麼**：圍繞 agent 追蹤建構的後端：把每次執行呈現為模型呼叫與工具呼叫的樹，包含 token 成本、提示與工作階段，通常還在其上提供評估與資料集。

**工廠何時選擇它**：人類在許多次執行之間詢問「agent 為什麼那樣做？」；retro 執行或人類要比較多次執行；token 花費需要每次執行的彙總。自行代管開源平台可讓逐字稿留在內部。

**此類型的特性**：接受 harness OTel、SDK 包裝或 hook 外掛程式，通常也接受平台推送。依用量計費，而 agent 執行的 span 很多（每次工具呼叫一個 span），因此要以每次執行而不是每個請求來編列預算。

**起點**：[Langfuse](https://langfuse.com/pricing) 與 [Arize Phoenix](https://phoenix.arize.com)（開源，可自行代管）、[LangSmith](https://www.langchain.com/pricing-langsmith)、[Braintrust](https://www.braintrust.dev/pricing)。

**需查證**：免費方案的限制、計費單位（trace、span、unit 或 GB；Braintrust 在 2026-03 改為 GB）、哪個方案層級開放自行代管，以及目前的所有權。

## 類型 3：通用 APM 與日誌後端

**是什麼**：使用者既有的可觀測性堆疊（每項服務的日誌、指標、分散式追蹤），並加上 agent 或 LLM 檢視。

**工廠何時選擇它**：團隊已經在付費使用其中之一；執行需要與應用程式自己的追蹤串接（Agent SDK 會傳遞 `TRACEPARENT`，所以一次執行會巢狀於其呼叫者的追蹤之內）；或是監控器工單來源已經從中讀取。

**此類型的特性**：harness OTel 直接送到廠商的 OTLP 端點。依 GB、事件或主機計價，所以工廠的用量對既有帳單來說微不足道，對新帳單則是個驚喜。

**起點**：[Datadog Agent Observability](https://www.datadoghq.com/product/llm-observability/)、[Grafana Cloud](https://grafana.com/pricing/)、[Honeycomb](https://www.honeycomb.io/pricing)、[SigNoz](https://signoz.io/pricing/)（開源）。

**需查證**：agent 檢視是正式發行（GA）還是預覽版、哪些 harness 有設定指南，以及免費方案的用量。

## 類型 4：具請求記錄的 LLM 閘道

**是什麼**：位於執行器與模型供應商之間的代理伺服器，記錄每個請求與回應，並附帶路由、金鑰、預算與快取。

**工廠何時選擇它**：使用者想要每次執行的花費上限，或為許多執行器提供單一金鑰保管庫，而記錄隨之而來；或是 harness 本身沒有匯出功能。它只能看到模型呼叫，所以工具呼叫要搭配類型 2 或 3。

**起點**：[LiteLLM Proxy](https://docs.litellm.ai/docs/proxy/logging)（開源，將日誌轉送到 Langfuse 或 OTel）、[Portkey](https://portkey.ai/pricing)。

**需查證**：SaaS 的每個請求定價，以及該產品是否仍在積極開發（Helicone 在被收購後進入維護模式，截至 2026-10）。

## 進一步研究

依決定這個欄位的問題檢查每個候選項目：

1. **執行器或編排器是否已顯示足夠資訊？** 將人類的需求（跨執行搜尋、每次執行成本、保留期限）與執行頁面或沙箱儀表板所提供的相比。這裡答案為是，就意味著刻意選擇無。
2. **Agent harness 如何匯出追蹤？** 找出 harness 支援五種掛鉤中的哪些，再找出產品接受哪些。確認工具呼叫是否以 span 形式抵達，以及提示與工具輸出是否需要選擇啟用。
3. **能否自行代管？** 授權條款、哪個方案層級允許，以及它在什麼上執行。當逐字稿必須留在內部時具決定性。
4. **成本結構如何？** 計費單位、免費方案，以及在每次工具呼叫一個 span 的前提下，每次執行的估算，再乘以每日執行次數。
5. **保留期限多長？** 每個方案層級保留的天數，對照人類在執行出錯時會回頭查看多久以前的紀錄。

**答案在哪裡**：廠商的定價頁面（單位、方案層級、保留期限）；廠商針對特定 harness 的整合文件；harness 自己的監控文件（它匯出什麼、哪些旗標是測試版）；OpenTelemetry GenAI 語意慣例；產品的儲存庫（授權與發行活動）；廠商的變更日誌或部落格（所有權變動）。

**最快過時的內容**：免費方案的限制與價格；測試版與預覽版旗標（Claude Code 追蹤匯出、Console 平台推送、廠商的 agent 檢視）；所有權與維護狀態；計費單位；保留天數；GenAI span 名稱。
