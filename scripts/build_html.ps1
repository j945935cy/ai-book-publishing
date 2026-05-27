$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Book = Join-Path $Root "book.md"
$Metadata = Join-Path $Root "metadata.yaml"
$DocsDir = Join-Path $Root "docs"
$Output = Join-Path $DocsDir "index.html"
$BuildBook = Join-Path $PSScriptRoot "build_book.ps1"
$Css = Join-Path $Root "assets/styles/epub.css"
$DocsStyleDir = Join-Path $DocsDir "styles"
$DocsCss = Join-Path $DocsStyleDir "epub.css"

if (-not (Get-Command pandoc -ErrorAction SilentlyContinue)) {
    Write-Error "找不到 Pandoc。請先安裝 Pandoc 後再執行 HTML 轉檔。"
}

if (Test-Path $BuildBook) {
    & $BuildBook
}

if (-not (Test-Path $Book)) {
    Write-Error "找不到 book.md。請確認你在專案根目錄中執行腳本。"
}

if (-not (Test-Path $DocsDir)) {
    New-Item -ItemType Directory -Path $DocsDir | Out-Null
}

if (-not (Test-Path $Css)) {
    Write-Error "找不到樣式檔案：$Css"
}

if (-not (Test-Path $DocsStyleDir)) {
    New-Item -ItemType Directory -Path $DocsStyleDir | Out-Null
}

Copy-Item -Path $Css -Destination $DocsCss -Force

$Args = @($Book, "--metadata-file", $Metadata, "--standalone", "--css", "styles/epub.css", "-o", $Output)
& pandoc @Args

Write-Host "HTML 已輸出到 $Output"
