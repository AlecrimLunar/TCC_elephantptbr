param (
    [ValidateSet(
        "all",
        "tcc",
        "slides",
        "introducao", "1_introducao",
        "conceitos", "conceitos_gerais", "2_conceitos_gerais",
        "metodologia", "3_metodologia",
        "resultados", "4_resultados",
        "conclusoes", "conclusao", "5_conclusoes"
    )]
    [string]$Target = "all"
)

$ErrorActionPreference = "Stop"
$Root = $PSScriptRoot
$Pdfs = Join-Path $Root "pdfs"
$Out  = Join-Path $Root "output"

New-Item -ItemType Directory -Force -Path $Pdfs, $Out | Out-Null

function Invoke-Compile {
    param (
        [string]$Name,
        [string]$Src,
        [string]$Dest
    )

    Write-Host "==> Compilando $Name ($Src)..." -ForegroundColor Cyan

    $OutDir  = (Join-Path $Out $Name) -replace '\\', '/'
    $SrcPath = (Join-Path $Root $Src) -replace '\\', '/'

    latexmk -cd -pdf -interaction=nonstopmode -halt-on-error -outdir="$OutDir" "$SrcPath"

    $PdfOut  = Join-Path (Join-Path $Out $Name) "$Dest.pdf"
    $PdfDest = Join-Path $Pdfs "$Dest.pdf"

    if ($LASTEXITCODE -ne 0 -or -not (Test-Path $PdfOut)) {
        $LogPath = Join-Path (Join-Path $Out $Name) "$Dest.log"
        Write-Error "ERRO: Falha ao gerar o PDF para '$Name'. Verifique o log em: $LogPath"
        exit 1
    }

    Copy-Item -Path $PdfOut -Destination $PdfDest -Force
    Write-Host "==> OK: $PdfDest" -ForegroundColor Green
}

function Invoke-CompilePart {
    param (
        [string]$PartFile,
        [string]$Dest,
        [int]$SectionCounter = 0
    )

    Write-Host "==> Compilando parte '$Dest' (src/$PartFile.tex)..." -ForegroundColor Cyan

    $SrcDir      = Join-Path $Root "src"
    $WrapperFile = Join-Path $SrcDir "_tmp_$Dest.tex"
    $OutDir      = (Join-Path $Out $Dest) -replace '\\', '/'
    $WrapperPath = $WrapperFile -replace '\\', '/'

    $WrapperContent = @"
\documentclass{tcc}
\begin{document}
\pagestyle{plain}
\input{dados_tcc}
\setcounter{section}{$SectionCounter}
\input{$PartFile}
\end{document}
"@

    try {
        Set-Content -Path $WrapperFile -Value $WrapperContent -Encoding UTF8
        latexmk -cd -pdf -interaction=nonstopmode -halt-on-error -jobname="$Dest" -outdir="$OutDir" "$WrapperPath"
    }
    finally {
        Remove-Item -Path $WrapperFile -Force -ErrorAction SilentlyContinue
    }

    $PdfOut  = Join-Path (Join-Path $Out $Dest) "$Dest.pdf"
    $PdfDest = Join-Path $Pdfs "$Dest.pdf"

    if ($LASTEXITCODE -ne 0 -or -not (Test-Path $PdfOut)) {
        $LogPath = Join-Path (Join-Path $Out $Dest) "$Dest.log"
        Write-Error "ERRO: Falha ao gerar o PDF para '$Dest'. Verifique o log em: $LogPath"
        exit 1
    }

    Copy-Item -Path $PdfOut -Destination $PdfDest -Force
    Write-Host "==> OK: $PdfDest" -ForegroundColor Green
}

switch ($Target) {
    "all" {
        Invoke-Compile -Name "slides" -Src "slides/main.tex" -Dest "main"
        Invoke-Compile -Name "tcc" -Src "src/tcc.tex" -Dest "tcc"
    }
    "slides" {
        Invoke-Compile -Name "slides" -Src "slides/main.tex" -Dest "main"
    }
    "tcc" {
        Invoke-Compile -Name "tcc" -Src "src/tcc.tex" -Dest "tcc"
    }
    { $_ -in @("introducao", "1_introducao") } {
        Invoke-CompilePart -PartFile "1_introducao" -Dest "introducao" -SectionCounter 0
    }
    { $_ -in @("conceitos", "conceitos_gerais", "2_conceitos_gerais") } {
        Invoke-CompilePart -PartFile "2_conceitos_gerais" -Dest "conceitos_gerais" -SectionCounter 1
    }
    { $_ -in @("metodologia", "3_metodologia") } {
        Invoke-CompilePart -PartFile "3_metodologia" -Dest "metodologia" -SectionCounter 2
    }
    { $_ -in @("resultados", "4_resultados") } {
        Invoke-CompilePart -PartFile "4_resultados" -Dest "resultados" -SectionCounter 3
    }
    { $_ -in @("conclusoes", "conclusao", "5_conclusoes") } {
        Invoke-CompilePart -PartFile "5_conclusoes" -Dest "conclusoes" -SectionCounter 4
    }
}
