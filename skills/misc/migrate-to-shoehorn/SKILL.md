---
name: migrate-to-shoehorn
description: '將測試檔案從 `as` 型別斷言遷移到 @total-typescript/shoehorn。適用於使用者提到 shoehorn、想取代測試中的 `as`，或需要部分測試資料時。'
---

# 遷移到 Shoehorn

## 為什麼用 shoehorn？

`shoehorn` 讓你在測試中傳入部分資料，同時讓 TypeScript 保持滿意。它以型別安全的替代方案取代 `as` 斷言。

**僅限測試程式碼。**絕不要在正式環境的程式碼中使用 shoehorn。

在測試中使用 `as` 的問題：

- 被訓練成不要使用它
- 必須手動指定目標型別
- 對刻意錯誤的資料要用雙重 as（`as unknown as Type`）

## 安裝

```bash
npm i @total-typescript/shoehorn
```

## 遷移模式

### 只需要少數屬性的大型物件

之前：

```ts
type Request = {
  body: { id: string };
  headers: Record<string, string>;
  cookies: Record<string, string>;
  // ...另外 20 個屬性
};

it("gets user by id", () => {
  // 只在意 body.id，但必須偽造整個 Request
  getUser({
    body: { id: "123" },
    headers: {},
    cookies: {},
    // ...偽造全部 20 個屬性
  });
});
```

之後：

```ts
import { fromPartial } from "@total-typescript/shoehorn";

it("gets user by id", () => {
  getUser(
    fromPartial({
      body: { id: "123" },
    }),
  );
});
```

### `as Type` → `fromPartial()`

之前：

```ts
getUser({ body: { id: "123" } } as Request);
```

之後：

```ts
import { fromPartial } from "@total-typescript/shoehorn";

getUser(fromPartial({ body: { id: "123" } }));
```

### `as unknown as Type` → `fromAny()`

之前：

```ts
getUser({ body: { id: 123 } } as unknown as Request); // 刻意使用錯誤的型別
```

之後：

```ts
import { fromAny } from "@total-typescript/shoehorn";

getUser(fromAny({ body: { id: 123 } }));
```

## 何時使用哪一個

| 函式            | 使用情境                                           |
| --------------- | -------------------------------------------------- |
| `fromPartial()` | 傳入仍能通過型別檢查的部分資料                     |
| `fromAny()`     | 傳入刻意錯誤的資料（保留自動完成）                 |
| `fromExact()`   | 強制要求完整物件（之後可與 fromPartial 互換）      |

## 工作流程

1. **蒐集需求** - 詢問使用者：
   - 哪些測試檔案中的 `as` 斷言造成了問題？
   - 他們是否在處理只有部分屬性重要的大型物件？
   - 他們是否需要為錯誤測試傳入刻意錯誤的資料？

2. **安裝並遷移**：
   - [ ] 安裝：`npm i @total-typescript/shoehorn`
   - [ ] 找出含有 `as` 斷言的測試檔案：`grep -r " as [A-Z]" --include="*.test.ts" --include="*.spec.ts"`
   - [ ] 將 `as Type` 替換為 `fromPartial()`
   - [ ] 將 `as unknown as Type` 替換為 `fromAny()`
   - [ ] 從 `@total-typescript/shoehorn` 加入 import
   - [ ] 執行型別檢查以驗證
