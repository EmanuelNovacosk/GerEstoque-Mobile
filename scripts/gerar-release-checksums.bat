@echo off
setlocal EnableExtensions

rem Gera SHA256SUMS.txt para todos os instaladores (.exe, .deb, .AppImage, .apk)
rem presentes na pasta informada (ou na pasta atual se nenhum argumento for passado).
rem
rem Uso:
rem   scripts\gerar-release-checksums.bat [pasta_dos_instaladores]

set "TARGET_DIR=%~1"
if "%TARGET_DIR%"=="" set "TARGET_DIR=."

if not exist "%TARGET_DIR%\" (
    echo Erro: pasta nao encontrada: "%TARGET_DIR%"
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$dir = (Resolve-Path -LiteralPath $env:TARGET_DIR).Path;" ^
    "$exts = @('.exe', '.deb', '.appimage', '.apk');" ^
    "$files = Get-ChildItem -LiteralPath $dir -File | Where-Object { $exts -contains $_.Extension.ToLowerInvariant() } | Sort-Object Name;" ^
    "if (-not $files -or $files.Count -eq 0) { Write-Error ('Nenhum arquivo .exe, .deb, .AppImage ou .apk encontrado em: ' + $dir); exit 1 }" ^
    "$lines = foreach ($f in $files) { $h = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLowerInvariant(); ($h + '  ' + $f.Name) };" ^
    "$outPath = Join-Path $dir 'SHA256SUMS.txt';" ^
    "$utf8NoBom = New-Object System.Text.UTF8Encoding($false);" ^
    "[System.IO.File]::WriteAllLines($outPath, $lines, $utf8NoBom);" ^
    "Write-Host ('Arquivo gerado com sucesso: ' + $outPath);" ^
    "Write-Host '---';" ^
    "$lines | ForEach-Object { Write-Host $_ }"

exit /b %ERRORLEVEL%
