# 正式 EPUB v1.0 檢查紀錄

檢查日期：2026-05-27  
書名：用 AI 出版一本書  
作者：Happy eBook  
出版者：同作者  
正式 EPUB：`output/ai-book-publishing-v1.0.epub`

## 輸出檔案

| 檔案 | 用途 | 狀態 |
|---|---|---|
| `output/ai-book-publishing-v1.0.epub` | 正式 EPUB v1.0 | 已產生 |
| `output/ai-book-publishing.epub` | 最新工作版 EPUB | 已產生 |
| `docs/index.html` | HTML 網站版 | 已產生 |
| `book.md` | 合併版轉檔入口 | 已重新產生 |
| `assets/cover/cover.svg` | 可編輯封面來源 | 已建立 |
| `assets/cover/cover.png` | EPUB 內嵌封面 | 已建立 |
| `output/googlebookdata.md` | Google Play Books 上架資料草稿 | 已更新 |

## EPUBCheck 結果

```text
Validating using EPUB version 3.3 rules.
No errors or warnings detected.
Messages: 0 fatals / 0 errors / 0 warnings / 0 infos
```

## Metadata 檢查

| 欄位 | 內容 | 狀態 |
|---|---|---|
| title | 用 AI 出版一本書 | 已確認 |
| subtitle | 從主題規劃、AI 寫稿、EPUB 製作到 Google Play Books 上架 | 已確認 |
| creator / author | 同上 | 已確認 |
| publisher | 同作者 | 已確認 |
| language | zh-TW | 已確認 |
| rights | 已設定 | 已確認 |

## 封面檢查

| 項目 | 狀態 |
|---|---|
| EPUB 內嵌封面 | 已內嵌 |
| EPUB manifest `cover-image` | 已確認 |
| 封面檔案 | `EPUB/media/file0.png` |
| 封面文字 | 用 AI 出版一本書 / 作者名 |
| 外部上架封面 PNG/JPG | 已有 PNG；仍需依 Google Play Books 後台規格確認 |

## 校驗資訊

```text
SHA256: da8697bc032542d0db2256c6b63a2de1ea79d40ebc961e5ea3bf8bf8235b7955
```

## 仍需人工確認

- Google Play Books 外部封面尺寸、比例與檔案大小是否符合後台規格。
- 定價、幣別、稅務、付款與可販售地區。
- 預覽比例、DRM、ISBN / GGKEY 與內容政策。
- 作者簡介是否要補更具體的品牌、網站或社群資訊。
- 是否需要加入章節插圖；目前正式 EPUB 已可獨立閱讀，章節插圖不是 EPUBCheck 阻擋項。
