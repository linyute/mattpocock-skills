// @ts-check
// 為 dependency-cruiser 強制執行深層模組（deep-module）規則。
//
// packages 根目錄下的每個套件都是一個深層模組：在小型介面背後承載大量行為。
// 套件的公開表面（PUBLIC SURFACE）就是它的進入點（ENTRY POINTS）：
// 即位於套件根目錄的檔案。實作位於子資料夾中，且為私有
// （慣例上以 `lib/` 放實作、`tests/` 放測試，
// 但任何子資料夾都是私有的）。一個套件可以公開數個小型進入點
// （index.ts、client.ts、server.ts……）；比起單一龐大的
// barrel index，更建議採用這種做法。
//
// 在這裡你唯一需要編輯的只有 PACKAGES_ROOT。

/** 套件所在位置。每個套件對應一個直接子目錄（扁平結構，不巢狀）。 */
const PACKAGES_ROOT = "src/packages";

// --- 衍生的樣式（無需編輯）-------------------------------------------------
const R = PACKAGES_ROOT;
/**
 * 套件的私有內部：位於套件子資料夾內的任何檔案。
 * 套件的根目錄檔案是其進入點，不會在此被比對到：
 * 它們仍可從外部匯入。
 */
const PACKAGE_INTERNALS = `^${R}/[^/]+/[^/]+/`;

/** @type {import('dependency-cruiser').IConfiguration} */
module.exports = {
  forbidden: [
    {
      name: "entrypoint-boundary-from-app",
      comment:
        "應用程式/根目錄的程式碼可以匯入套件的進入點（其根目錄檔案），但不得匯入其子資料夾內的任何內容。",
      severity: "error",
      from: { pathNot: `^${R}/` }, // 匯入者不在任何套件內
      to: { path: PACKAGE_INTERNALS },
    },
    {
      name: "entrypoint-boundary-across-packages",
      comment:
        "套件自己的檔案之間可以自由互相匯入，但存取其他套件時只能透過它們的進入點，絕不能存取其內部。",
      severity: "error",
      // 匯入者位於某個套件內 ($1)，但不是測試檔案
      from: { path: `^${R}/([^/]+)/`, pathNot: `^${R}/[^/]+/tests/` },
      to: {
        path: PACKAGE_INTERNALS,
        pathNot: `^${R}/$1/`, // 同一個套件 → 套件內部可自由存取
      },
    },
    {
      name: "tests-through-entrypoints",
      comment:
        "套件的測試與其他人一樣，透過進入點來驗證它：可以匯入任何套件的進入點與自己的 tests/ 測試夾具（fixture），但絕不能匯入任何套件的內部，連自己的也不行。",
      severity: "error",
      from: { path: `^${R}/([^/]+)/tests/` }, // 位於套件 $1 內的測試檔案
      to: {
        path: PACKAGE_INTERNALS,
        pathNot: `^${R}/$1/tests/`, // 自己的 tests/ 測試夾具 → 允許
      },
    },
    {
      name: "tests-folder-is-private",
      comment:
        "套件的 tests/ 資料夾只有測試才能存取：其他任何內容都不得匯入測試夾具。",
      severity: "error",
      from: { pathNot: `^${R}/[^/]+/tests/` }, // 匯入者本身不是測試
      to: { path: `^${R}/[^/]+/tests/` },
    },
    {
      name: "no-circular",
      comment: "不得有相依循環。若想允許套件之外的循環，請將範圍限定為 `^${R}/`。",
      severity: "error",
      from: {},
      to: { circular: true },
    },

    // --- 分層（選用，預設關閉）------------------------------------------------
    // 介面隱藏控制的是你「如何」匯入（透過進入點）。
    // 分層控制的是「哪些」套件可以相依於哪些套件。請在這裡
    // 加入你自己的規則，例如：
    //
    // {
    //   name: "ui-may-not-depend-on-billing",
    //   severity: "error",
    //   from: { path: `^${R}/ui/` },
    //   to:   { path: `^${R}/billing/` },
    // },
  ],
  options: {
    doNotFollow: { path: "node_modules" },
    tsConfig: { fileName: "tsconfig.json" },
    enhancedResolveOptions: {
      extensions: [".ts", ".tsx", ".js", ".jsx", ".json"],
    },
  },
};
