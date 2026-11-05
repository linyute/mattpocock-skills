# 好測試與壞測試

## 好測試

**整合式風格**：透過真實的介面進行測試，而不是對內部部件做模擬。

```typescript
// 好：測試可觀察的行為
test("使用者可以用有效的購物車結帳", async () => {
  const cart = createCart();
  cart.add(product);
  const result = await checkout(cart, paymentMethod);
  expect(result.status).toBe("confirmed");
});
```

特徵：

- 測試使用者/呼叫者關心的行為
- 只使用公開 API
- 能撐過內部重構
- 描述做什麼（WHAT），而非怎麼做（HOW）
- 每個測試一個邏輯斷言

## 壞測試

**實作細節測試**：與內部結構耦合。

```typescript
// 壞：測試實作細節
test("結帳會呼叫 paymentService.process", async () => {
  const mockPayment = jest.mock(paymentService);
  await checkout(cart, payment);
  expect(mockPayment.process).toHaveBeenCalledWith(cart.total);
});
```

警訊：

- 模擬內部協作者
- 測試私有方法
- 對呼叫次數/順序進行斷言
- 在不改變行為的重構時測試就壞掉
- 測試名稱描述的是怎麼做（HOW）而非做什麼（WHAT）
- 透過外部手段而非介面來驗證

```typescript
// 壞：繞過介面進行驗證
test("createUser 會儲存到資料庫", async () => {
  await createUser({ name: "Alice" });
  const row = await db.query("SELECT * FROM users WHERE name = ?", ["Alice"]);
  expect(row).toBeDefined();
});

// 好：透過介面進行驗證
test("createUser 讓使用者可被取回", async () => {
  const user = await createUser({ name: "Alice" });
  const retrieved = await getUser(user.id);
  expect(retrieved.name).toBe("Alice");
});
```

**套套邏輯測試（Tautological tests）**：預期值只是重述實作，因此測試在構造上必然通過。

```typescript
// 壞：預期值以程式碼計算的方式重新計算
test("calculateTotal 加總明細項目", () => {
  const items = [{ price: 10 }, { price: 5 }];
  const expected = items.reduce((sum, i) => sum + i.price, 0);
  expect(calculateTotal(items)).toBe(expected);
});

// 好：預期值是獨立且已知的字面值
test("calculateTotal 加總明細項目", () => {
  expect(calculateTotal([{ price: 10 }, { price: 5 }])).toBe(15);
});
```
