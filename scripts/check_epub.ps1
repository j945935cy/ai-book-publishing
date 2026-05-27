$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Epub = Join-Path $Root "output/ai-book-publishing.epub"

if (-not (Test-Path $Epub)) {
    Write-Error "找不到 $Epub。請先執行 scripts/build_epub.ps1 產生 EPUB。"
}

$EpubCheck = Get-Command epubcheck -ErrorAction SilentlyContinue

if (-not $EpubCheck) {
    Write-Error "找不到 EPUBCheck。請先安裝 EPUBCheck，或確認 epubcheck 指令已加入 PATH。需要人工查證目前建議安裝方式。"
}

& epubcheck $Epub
