$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Book = Join-Path $Root "book.md"
$Metadata = Join-Path $Root "metadata.yaml"
$OutputDir = Join-Path $Root "output"
$Output = Join-Path $OutputDir "ai-book-publishing.epub"
$BuildBook = Join-Path $PSScriptRoot "build_book.ps1"
$Cover = Join-Path $Root "assets/cover/cover.png"
$Css = Join-Path $Root "assets/styles/epub.css"

if (-not (Get-Command pandoc -ErrorAction SilentlyContinue)) {
    Write-Error "找不到 Pandoc。請先安裝 Pandoc 後再執行 EPUB 轉檔。"
}

if (Test-Path $BuildBook) {
    & $BuildBook
}

if (-not (Test-Path $Book)) {
    Write-Error "找不到 book.md。請確認你在專案根目錄中執行腳本。"
}

if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir | Out-Null
}

if (-not (Test-Path $Cover)) {
    Write-Error "找不到封面檔案：$Cover"
}

if (-not (Test-Path $Css)) {
    Write-Error "找不到 EPUB 樣式檔案：$Css"
}

$Args = @($Book, "--metadata-file", $Metadata, "--epub-cover-image", $Cover, "--css", $Css, "-o", $Output)
& pandoc @Args

Write-Host "EPUB 已輸出到 $Output"
