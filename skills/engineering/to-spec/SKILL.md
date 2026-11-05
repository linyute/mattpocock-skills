---
name: 'to-spec'
description: "將目前的對話轉成規格並發布到專案議題追蹤器：不做訪談，只綜合你已經討論過的內容。"
disable-model-invocation: true
---

此技能取用目前的對話上下文與對程式碼庫的理解，產出一份規格。不要訪談使用者；只綜合你已經知道的內容。

議題追蹤器與分流標籤詞彙應該已提供給你。若沒有，告訴使用者執行 `/setup-matt-pocock-skills`。

## 流程

1. 如果還沒做過，探索儲存庫以了解程式碼庫的目前狀態。在整份規格中使用專案的領域詞彙表用語，並遵守你所觸及區域的任何 ADR。

2. 勾勒出你將用來測試功能的接縫。偏好既有的接縫而非新的。使用盡可能高的接縫。如果需要新的接縫，就在你能找到的最高點提出。整個程式碼庫的接縫越少越好 - 理想數量是一個。

向使用者確認這些接縫符合他們的期望。

3. 使用下方的範本撰寫規格，然後將它發布到專案議題追蹤器。套用 `ready-for-agent` 分流標籤 - 不需要額外的分流。

<spec-template>

## Problem Statement

使用者所面臨的問題，從使用者的角度。

## Solution

問題的解決方案，從使用者的角度。

## User Stories

一份很長的、編號的使用者故事清單。每個使用者故事的格式應為：

1. As an <actor>, I want a <feature>, so that <benefit>

<user-story-example>
1. As a mobile bank customer, I want to see balance on my accounts, so that I can make better informed decisions about my spending
</user-story-example>

這份使用者故事清單應該極為詳盡，並涵蓋功能的所有面向。

## Implementation Decisions

已做出的實作決策清單。這可以包括：

- 將被建構／修改的模組
- 那些將被修改之模組的介面
- 來自開發者的技術釐清
- 架構決策
- 結構描述變更
- API 合約
- 特定的互動

不要包含特定的檔案路徑或程式碼片段。它們可能很快就過時。

例外：如果原型產生的片段比文字更精確地編碼了某項決策（狀態機、reducer、結構描述、型別形狀），就將它內嵌在相關決策之中，並簡短註明它來自原型。修剪為富含決策的部分，不是可運作的示範，只留重要的部分。

## Testing Decisions

已做出的測試決策清單。包括：

- 描述什麼構成好的測試（只測試外部行為，而非實作細節）
- 哪些模組將被測試
- 測試的先例（即程式碼庫中類似類型的測試）

## Out of Scope

描述超出此規格範圍的事項。

## Further Notes

關於功能的任何進一步備註。

</spec-template>
