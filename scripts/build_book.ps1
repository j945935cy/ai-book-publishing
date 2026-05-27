$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$SrcDir = Join-Path $Root "src"
$Book = Join-Path $Root "book.md"

$Chapters = @(
    @{ File = "00-preface.md"; Title = "前言：為什麼現在適合用 AI 出書？" },
    @{
        Part = "第一部：開始用 AI 規劃一本書"
        PartIntro = "這一部先處理出版起點、AI 使用邊界、對話收斂與工具鏈。讀完後，你會知道這本書要為誰而寫，也會有一套不把 AI 對話弄丟的工作方式。"
        File = "01-why-ai-publishing.md"
        Title = "第 1 章：AI 出版不是叫 AI 幫你亂寫"
    },
    @{ File = "01a-first-ai-conversation.md"; Title = "第 2 章：第一次和 AI 討論你的書" },
    @{ File = "01b-chat-to-manuscript.md"; Title = "第 3 章：把 AI 對話變成書稿系統" },
    @{ File = "01c-ai-toolchain.md"; Title = "第 4 章：設計你的 AI 出版工具鏈" },
    @{
        Part = "第二部：把想法寫成可出版書稿"
        PartIntro = "這一部把模糊想法變成書籍定位、大綱、章節初稿與審稿清單。讀完後，你不只會有文字，還會知道每一章要解決什麼讀者問題。"
        File = "02-book-positioning.md"
        Title = "第 5 章：選題與讀者定位"
    },
    @{ File = "03-outline-with-ai.md"; Title = "第 6 章：用 AI 產生大綱" },
    @{ File = "04-writing-with-ai.md"; Title = "第 7 章：用 AI 協助寫稿" },
    @{ File = "05-editing-and-review.md"; Title = "第 8 章：校對、審稿與內容驗證" },
    @{
        Part = "第三部：把書做成可發布產品"
        PartIntro = "這一部處理封面、插圖、EPUB 與上架資料。重點不是一次學完所有工具，而是把內容整理成能交付、能檢查、能上架的出版成品。"
        File = "06-cover-and-illustrations.md"
        Title = "第 9 章：封面與插圖設計"
    },
    @{ File = "07-epub-production.md"; Title = "第 10 章：製作 EPUB" },
    @{ File = "08-google-play-books.md"; Title = "第 11 章：Google Play Books 上架" },
    @{
        Part = "第四部：宣傳、延伸與版本管理"
        PartIntro = "這一部把書從單一檔案延伸成宣傳素材、內容資產與後續版本。讀完後，你會有一套出版前後都能持續使用的總控表。"
        File = "09-seo-and-marketing.md"
        Title = "第 12 章：SEO 與社群宣傳"
    },
    @{ File = "10-multi-platform-content.md"; Title = "第 13 章：一本書，多平台內容轉換" },
    @{ File = "11-final-checklist.md"; Title = "第 14 章：AI 出版完整檢查表" }
)

if (-not (Test-Path $SrcDir)) {
    Write-Error "找不到 src/。請確認你在專案根目錄中執行腳本。"
}

$Lines = @(
    "# 用 AI 出版一本書",
    "",
    "副標：從主題規劃、AI 寫稿、EPUB 製作到 Google Play Books 上架",
    "",
    "## 目錄",
    ""
)

foreach ($Chapter in $Chapters) {
    if ($Chapter.ContainsKey("Part")) {
        $Lines += ""
        $Lines += "- **$($Chapter.Part)**"
    }

    $Lines += "- $($Chapter.Title)"
}

foreach ($Chapter in $Chapters) {
    $Path = Join-Path $SrcDir $Chapter.File

    if (-not (Test-Path $Path)) {
        Write-Error "找不到章節檔案：$Path"
    }

    $ChapterText = (Get-Content -Raw -Encoding UTF8 $Path).TrimEnd()
    if ($Chapter.ContainsKey("Part")) {
        $Lines += ""
        $Lines += "# $($Chapter.Part)"
        $Lines += ""
        $Lines += $Chapter.PartIntro
    }

    $Lines += ""
    $Lines += $ChapterText
}

Set-Content -Path $Book -Value $Lines -Encoding utf8

Write-Host "book.md 已由 src/ 章節重新產生：$Book"
