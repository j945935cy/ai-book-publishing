# 第 10 章：製作 EPUB

當書稿逐漸成形，下一個問題是：它要怎麼從一堆 Markdown 檔案，變成讀者可以在閱讀器裡打開的電子書？這一步不只關於工具，也關於檔案結構、metadata 與品質檢查。

這一章把 EPUB 製作拆成作者可以理解的流程，讓技術步驟服務出版，而不是讓技術本身變成新的障礙。

## 本章目標

- 理解 Markdown 到 EPUB 的流程。
- 認識 `metadata.yaml` 的用途。
- 建立基本轉檔與檢查流程。

## 核心觀念

EPUB 製作可以先從簡單流程開始：用 Markdown 管理原稿，用 metadata 補充書籍資訊，用 Pandoc 轉檔，再用 EPUBCheck 檢查。工具版本與安裝方式需要依使用環境人工確認。

本專案採用「章節原稿」與「轉檔入口」分離的方式。`src/` 是每章原稿，`book.md` 是合併後給 Pandoc 使用的入口。這樣做的好處是：平常編輯章節時不必面對一個很長的檔案，轉檔時又能得到完整書稿。

EPUB 不是單純把文字壓成一個檔案。它還包含目錄、metadata、章節結構、圖片資源與閱讀器相容性。即使轉檔成功，也應該用 EPUBCheck 做基本檢查。

如果你目前只想先完成書稿，可以先跳過本章的技術操作。你可以把前面章節完成的 `src/` 原稿、`book.md`、`metadata.yaml` 和封面需求交給熟悉 EPUB 的協作者處理。等你想自己掌握轉檔流程時，再回來照著本章操作。

### 作者版與技術版流程

| 版本 | 你要做什麼 | 適合誰 |
|---|---|---|
| 作者版 | 完成章節、metadata、封面需求與上架資料 | 先專注內容、不想碰指令的人 |
| 技術版 | 執行合併、Pandoc 轉檔、EPUBCheck 檢查 | 想自己掌握製作流程的人 |

作者版不是偷懶，而是先把最重要的內容完成。技術版則讓你能重複產生 EPUB 與 HTML，方便後續更新。

### 林小姐如何交接 EPUB 製作

林小姐不想一開始就學完所有指令，所以她先整理作者版交接包：

| 交接項目 | 內容 |
|---|---|
| 章節原稿 | 每章一個 Markdown 檔 |
| 書籍資訊 | 書名、副標、作者、描述與關鍵字 |
| 封面需求 | 目標讀者、視覺方向、文字留白 |
| 查證清單 | 平台規則、封面尺寸、圖片授權 |
| 測試需求 | 需要產出 EPUB 與 HTML 供試讀 |

這樣即使她把轉檔交給協作者，也能清楚說明成品要包含什麼。等第一版穩定後，她再回頭學習 `build_book.ps1`、Pandoc 與 EPUBCheck。

### 從對話工具或筆記工具搬到 Markdown

如果你的內容目前散在 AI 聊天紀錄、Google Docs、Notion 或其他筆記工具裡，轉成 EPUB 前要先整理成 Markdown。不要直接把整份聊天紀錄貼進 `book.md`，那會把討論過程、重複內容和未採用想法一起帶進正式稿。

建議流程：

| 來源 | 整理方式 | 存放位置 |
|---|---|---|
| AI 聊天紀錄 | 先萃取已決定事項與可用段落 | `src/` 或 `prompts/` |
| Google Docs | 依章節拆成小檔案 | `src/*.md` |
| Notion 筆記 | 移除內部備註與未採用清單 | `src/` 或 `marketing/` |
| 社群文案草稿 | 依平台分類 | `marketing/` |

你可以先用 AI 幫忙整理格式，但最後要人工確認標題層級、表格、連結與需要查證的資訊。

### 本專案轉檔流程

| 步驟 | 指令或檔案 | 說明 |
|---|---|---|
| 編輯章節 | `src/*.md` | 所有章節原稿放在 `src/` |
| 合併書稿 | `scripts/build_book.ps1` | 依序產生 `book.md` |
| 補書籍資訊 | `metadata.yaml` | 書名、作者、語言、出版者等 |
| 產生 EPUB | `scripts/build_epub.ps1` | 輸出到 `output/` |
| 檢查 EPUB | `scripts/check_epub.ps1` | 呼叫 EPUBCheck |

### 執行環境檢查

本專案使用 PowerShell 腳本管理合併、HTML、EPUB 與檢查流程。即使你在 macOS、Linux 或 Windows 上操作，也都需要確認 `pwsh`、Pandoc 與 EPUBCheck 可以在終端機中執行。

先檢查 PowerShell：

```powershell
pwsh -v
```

再檢查 Pandoc：

```powershell
pandoc --version
```

最後檢查 EPUBCheck：

```powershell
epubcheck --version
```

如果你不確定指令是否在路徑中，可以用：

```powershell
Get-Command pwsh
Get-Command pandoc
Get-Command epubcheck
```

確認環境後，再依序執行：

```powershell
./scripts/build_book.ps1
./scripts/build_html.ps1
./scripts/build_epub.ps1
./scripts/check_epub.ps1
```

【查證】工具安裝方式會依作業系統與版本改變。正式交付前，請記錄 `pwsh`、Pandoc 與 EPUBCheck 的版本、安裝來源與測試日期。

### `metadata.yaml` 的用途

`metadata.yaml` 讓書籍資訊和正文分開管理。常見欄位包含：

| 欄位 | 用途 |
|---|---|
| `title` | 書名 |
| `subtitle` | 副標 |
| `author` | 作者 |
| `language` | 語言，例如 `zh-TW` |
| `publisher` | 出版者 |
| `rights` | 權利聲明 |
| `description` | 書籍描述 |

正式出版前，作者姓名、出版者、權利聲明與描述都需要再次確認。

## 實作流程

1. 確認章節 Markdown 格式乾淨。
2. 整理 `metadata.yaml`。
3. 將 AI 聊天紀錄或筆記工具中的正式內容搬入 `src/`。
4. 執行 `scripts/build_book.ps1` 產生合併版 `book.md`。
5. 使用 `scripts/build_epub.ps1` 產生 EPUB。
6. 使用 `scripts/check_epub.ps1` 檢查檔案。
7. 必要時用 Sigil 或其他 EPUB 編輯工具微調。需要人工查證工具版本與操作方式。

### Markdown 轉檔前檢查

| 檢查項目 | 說明 |
|---|---|
| 標題層級 | 每章用 `#`，章內小節用 `##` 或 `###` |
| 表格 | 欄位不要過寬，避免小螢幕難讀 |
| 圖片路徑 | 使用相對路徑，確認檔案存在 |
| 程式碼區塊 | 標明語言，例如 `text`、`powershell` |
| 連結 | 確認連結有效，外部資料需要人工查證 |

## AI 提示詞範例

```text
請檢查以下 Markdown 章節是否適合轉成 EPUB。

請指出：
1. 標題層級是否一致
2. 表格是否可能太寬
3. 圖片路徑是否需要確認
4. 程式碼區塊是否標示清楚
5. 哪些外部資訊需要人工查證

請用表格列出問題與修改建議。
```

### 轉檔問題排查提示詞

```text
以下是 Pandoc 或 EPUBCheck 的錯誤訊息。請協助我判斷可能原因，並列出排查步驟。

錯誤訊息：

請不要假設我的環境，請先列出需要確認的工具版本、檔案路徑與輸入檔。
```

## 常見錯誤

| 錯誤 | 問題 | 改進方式 |
|---|---|---|
| Markdown 標題層級混亂 | EPUB 目錄可能錯誤 | 統一使用標題層級 |
| 沒有 metadata | 書籍資訊不完整 | 維護 `metadata.yaml` |
| 不檢查 EPUB | 上架前才發現錯誤 | 轉檔後執行檢查腳本 |
| 手動修改 `book.md` 後忘記同步 | 章節原稿與合併版不一致 | 以 `src/` 為原稿來源，重新產生 `book.md` |

【查證】正式出版前請確認：Pandoc、EPUBCheck、Sigil 或其他 EPUB 工具的最新版本、安裝方式與指令是否仍適用。

## 本章完成品

完成本章後，你應該得到：

- 一份乾淨的 `metadata.yaml`。
- 一個由 `src/` 重新產生的 `book.md`。
- 一個 EPUB 檔案。
- 一個 EPUBCheck 檢查結果。
- 一份從 AI 對話或筆記工具搬到 Markdown 的整理流程。
- 一份可交給技術協作者的轉檔需求清單。

## 本章小結

- Markdown 是便於維護的原稿格式。
- EPUB 需要 metadata 與格式檢查。
- 工具安裝與平台規則需要人工查證。
- 本專案以 `src/` 作為原稿來源，`book.md` 作為轉檔入口。
- 每次擴寫後都應重新建置 EPUB 並執行 EPUBCheck。
