# 何時模擬

只在**系統邊界**進行模擬：

- 外部 API（付款、電子郵件等）
- 資料庫（有時 - 優先使用測試資料庫）
- 時間／隨機性
- 檔案系統（有時）

不要模擬：

- 你自己的類別／模組
- 內部協作者
- 任何你能控制的東西

## 為可模擬性而設計

在系統邊界，設計容易模擬的介面：

**1. 使用相依性注入**

將外部相依項傳入，而不是在內部建立它們：

```typescript
// 容易模擬
function processPayment(order, paymentClient) {
  return paymentClient.charge(order.total);
}

// 難以模擬
function processPayment(order) {
  const client = new StripeClient(process.env.STRIPE_KEY);
  return client.charge(order.total);
}
```

**2. 優先採用 SDK 風格的介面，而非通用的 fetcher**

為每個外部操作建立特定的函式，而不是一個帶有條件邏輯的通用函式：

```typescript
// 好：每個函式都可獨立模擬
const api = {
  getUser: (id) => fetch(`/users/${id}`),
  getOrders: (userId) => fetch(`/users/${userId}/orders`),
  createOrder: (data) => fetch('/orders', { method: 'POST', body: data }),
};

// 壞：模擬時需要在 mock 內部加入條件邏輯
const api = {
  fetch: (endpoint, options) => fetch(endpoint, options),
};
```

SDK 做法意味著：
- 每個 mock 回傳一種特定的形狀
- 測試設定中沒有條件邏輯
- 更容易看出測試執行了哪些端點
- 每個端點都有型別安全
