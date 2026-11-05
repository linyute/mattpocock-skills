# HTML 報告格式

架構審查會呈現為作業系統暫存目錄中的單一獨立 HTML 檔案。Tailwind 與 Mermaid 都來自 CDN。Mermaid 能可靠地處理圖形狀的圖表；手工建構的 div 與內嵌 SVG 則處理較具編輯風格的視覺（體量圖、剖面圖）。兩者混用：不要所有東西都依賴 Mermaid，否則會開始顯得千篇一律。

## 骨架

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>Architecture review for {{repo name}}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script type="module">
      import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
      mermaid.initialize({ startOnLoad: true, theme: "neutral", securityLevel: "loose" });
    </script>
    <style>
      /* 為 Tailwind 無法乾淨處理的東西準備的小型自訂層：
         虛線接縫線、手繪感的箭頭等。 */
      .seam { stroke-dasharray: 4 4; }
      .leak { stroke: #dc2626; }
      .deep { background: linear-gradient(135deg, #0f172a, #1e293b); }
    </style>
  </head>
  <body class="bg-stone-50 text-slate-900 font-sans">
    <main class="max-w-5xl mx-auto px-6 py-12 space-y-12">
      <header>...</header>
      <section id="candidates" class="space-y-10">...</section>
      <section id="top-recommendation">...</section>
    </main>
  </body>
</html>
```

## 標頭

儲存庫名稱、日期，以及精簡的圖例：實線方框 = 模組、虛線 = 接縫、紅色箭頭 = 洩漏、粗黑框 = 深模組。沒有介紹段落。直接進入候選項目。

## 候選項目卡片

圖表承擔主要份量。文字稀疏、平實，並不加修飾地使用詞彙表中的術語（來自 `/codebase-design` skill）。

每個候選項目是一個 `<article>`：

- **標題**：簡短，指出加深的內容（例如「合併 Order 接收管線」）。
- **徽章列**：建議強度（`Strong` = 翠綠色、`Worth exploring` = 琥珀色、`Speculative` = 石板灰），再加上相依性類別的標籤（`in-process`、`local-substitutable`、`ports & adapters`、`mock`）。
- **檔案**：等寬字型清單，`font-mono text-sm`。
- **前／後圖表**：核心部分。兩欄並排。請見下方模式。
- **問題**：一句話。哪裡痛。
- **解法**：一句話。改變什麼。
- **收穫**：項目符號，每項 ≤6 個字。例如「測試命中單一介面」、「定價邏輯不再洩漏」、「刪除 4 個淺層包裝」。
- **ADR 標註**（若適用）：琥珀色底框中的一行文字。

不寫整段解釋。如果圖表需要一段文字才能被理解，就重畫圖表。

## 圖表模式

選擇符合該候選項目的模式。混合使用。不要讓每張圖看起來都一樣。多樣性是重點的一部分。

### Mermaid 圖（依賴關係／呼叫流程的主力）

當重點是「X 呼叫 Y 呼叫 Z，看看這團亂」時，使用 Mermaid `flowchart` 或 `graph`。把它包在以 Tailwind 設計樣式的卡片中，才不會顯得是空降而來。用 classDef 設定樣式，把洩漏的邊著成紅色、深模組著成深色。時序圖很適合表現「之前：6 次往返；之後：1 次」。

```html
<div class="rounded-lg border border-slate-200 bg-white p-4">
  <pre class="mermaid">
    flowchart LR
      A[OrderHandler] --> B[OrderValidator]
      B --> C[OrderRepo]
      C -.leak.-> D[PricingClient]
      classDef leak stroke:#dc2626,stroke-width:2px;
      class C,D leak
  </pre>
</div>
```

### 手工建構的方框與箭頭（當 Mermaid 的版面與你作對時）

模組以帶有邊框與標籤的 `<div>` 表示。箭頭以內嵌 SVG 的 `<line>` 或 `<path>` 元素，絕對定位在相對定位的容器上。當你希望「之後」的圖看起來像一個粗邊框、內部灰化的深模組時，就使用這種做法，因為 Mermaid 無法以正確的份量呈現它。

### 剖面圖（適合分層的淺薄性）

堆疊水平色帶（`h-12 border-l-4`）來顯示一次呼叫所經過的層。之前：6 個薄薄的層，各自什麼都沒做。之後：1 個厚色帶，標示合併後的職責。

### 體量圖（適合「介面與實作一樣寬」）

每個模組兩個矩形：一個代表介面表面積，一個代表實作。之前：介面矩形幾乎和實作矩形一樣高（淺）。之後：介面矩形短、實作矩形高（深）。

### 呼叫圖收合

之前：以巢狀方框呈現的函式呼叫樹。之後：同一棵樹收合成一個方框，現已屬於內部的呼叫以淡化方式顯示在其中。

## 樣式指引

- 偏向編輯風格，而非企業儀表板。留白充裕。標題可選用襯線字型（`font-serif` 搭配 stone/slate 效果很好）。
- 節制用色：一個強調色（翠綠或靛藍），外加紅色表示洩漏、琥珀色表示警告。
- 圖表高度維持約 320px，讓前／後並排時能舒適地呈現而不需捲動。
- 圖表內的模組標籤使用 `text-xs uppercase tracking-wider`，讓它們讀起來像示意圖，而不是 UI。
- 唯一的指令碼是 Tailwind CDN 與 Mermaid ESM 匯入。報告其餘部分都是靜態的：沒有應用程式程式碼，除了 Mermaid 自己的渲染之外沒有互動。

## 首要建議區段

一張較大的卡片。候選項目名稱、一句話說明原因、指向其卡片的錨點連結。僅此而已。

## 語氣

平實的英文、簡潔，但架構上的名詞與動詞直接取自 `/codebase-design` skill。簡潔不是偏離的藉口。

**請嚴格使用：** module、interface、implementation、depth、deep、shallow、seam、adapter、leverage、locality。

**絕不替換：** component、service、unit（用來代替 module）· API、signature（用來代替 interface）· boundary（用來代替 seam）· layer、wrapper（在你指的是 module 時用來代替 module）。

**符合風格的措辭：**

- 「Order intake module is shallow: interface nearly matches the implementation.」
- 「Pricing leaks across the seam.」
- 「Deepen: one interface, one place to test.」
- 「Two adapters justify the seam: HTTP in prod, in-memory in tests.」

**收穫項目符號**以詞彙表中的術語說明收益：*「locality: bugs concentrate in one module」*、*「leverage: one interface, N call sites」*、*「interface shrinks; implementation absorbs the wrappers」*。不要寫 *「easier to maintain」* 或 *「cleaner code」*，因為這些詞不在詞彙表中，也不值得佔有一席之地。

不要含糊其辭、不要鋪陳、不要「值得注意的是……」。如果一個句子可以成為項目符號，就把它變成項目符號。如果一個項目符號可以刪掉，就刪掉。如果某個術語不在 `/codebase-design` 詞彙表中，在發明新詞之前，先找詞彙表中已有的。
