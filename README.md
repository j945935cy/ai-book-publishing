# 用 AI 出版一本書

這是一個教學型電子書專案，主題是如何使用 AI 協助完成一本書，從主題規劃、章節大綱、AI 寫稿、編輯校對、EPUB 製作，到 Google Play Books 上架與社群宣傳。

本 repo 的目標不是展示單一 AI 工具，而是建立一套可以長期維護、反覆使用的出版工作流。

## 本書目標

- 協助初學者理解 AI 出版的完整流程。
- 建立可擴充的 Markdown 書稿架構。
- 提供可重複使用的 AI 提示詞模板。
- 產生 EPUB、HTML 網站版與上架資料草稿。
- 建立後續擴寫、校對、行銷與版本發布的工作基礎。

## 適合讀者

- 想出書但不知道流程的知識工作者
- 教師、講師、顧問與部落客
- 想經營個人品牌的創作者
- 想用 AI 整理知識並出版電子書的人

## Repo 結構

```text
.
├── README.md
├── PROJECT_PROMPT.md
├── AGENTS.md
├── GOALS.md
├── final-checklist.md
├── book.md
├── metadata.yaml
├── src/
├── assets/
├── prompts/
├── marketing/
├── scripts/
├── output/
└── docs/
```

## 如何產生 EPUB

請先確認已安裝 Pandoc。腳本會先從 `src/` 重新合併 `book.md`，再產生 EPUB。接著在 PowerShell 執行：

```powershell
./scripts/build_epub.ps1
```

輸出檔案會放在 `output/ai-book-publishing.epub`。

## 如何產生封面 PNG

本專案使用 `sharp` 將 `assets/cover/cover.svg` 轉成 `assets/cover/cover.png`。執行：

```powershell
npm run cover:png
```

`cover.svg` 是可編輯封面來源，`cover.png` 是 EPUB 內嵌封面，也可供平台後台需要 PNG/JPG 封面時人工查證使用。

## 如何產生 HTML

請先確認已安裝 Pandoc。腳本會先從 `src/` 重新合併 `book.md`，再產生 HTML。接著在 PowerShell 執行：

```powershell
./scripts/build_html.ps1
```

輸出檔案會放在 `docs/index.html`，可作為 GitHub Pages 網站版。

## 如何新增章節

1. 在 `src/` 新增章節 Markdown 檔案。
2. 依照既有章節格式撰寫內容。
3. 在 `scripts/build_book.ps1` 補上章節順序。
4. 執行 `scripts/build_book.ps1` 重新產生 `book.md`。
5. 重新執行 EPUB 與 HTML 轉檔腳本。

## 如何重新產生 book.md

`src/` 是章節原稿來源，`book.md` 是轉檔入口。修改章節後，請執行：

```powershell
./scripts/build_book.ps1
```

## 如何檢查目前版本

修改章節後，建議依序執行：

```powershell
./scripts/build_book.ps1
./scripts/build_html.ps1
./scripts/build_epub.ps1
./scripts/check_epub.ps1
```

正式上架前，請對照 `final-checklist.md`，確認內容、格式、上架資料、行銷素材與需要人工查證的項目。

## 如何管理 AI 工作流

本專案除了書稿本身，也保留 AI 協作過程需要的治理文件。修改內容或更換工具時，請同步更新：

- `docs/ai-toolchain.md`：記錄每個 AI 工具在出版流程中的角色、輸入、輸出與限制。
- `docs/prompt-versioning.md`：記錄重要提示詞版本、適用章節與修改原因。
- `docs/ai-risk-register.md`：記錄 AI 可能造成的錯誤、影響、預防方式與處理狀態。
- `docs/fact-check-register.md`：記錄需要人工查證的平台規則、規格、價格與時效資訊。
- `prompts/workflow-review.md`：用來請 AI 檢查整體工作流是否完整、可維護與可交接。

## 後續開發計畫

- 擴寫每章內容。
- 增加實作範例、表格與提示詞案例。
- 補上封面與插圖需求清單。
- 測試 EPUB 與 HTML 轉檔。
- 整理 Google Play Books 上架資料。
- 擴充社群宣傳素材。
- 建立版本發布紀錄與讀者回饋修訂流程。
