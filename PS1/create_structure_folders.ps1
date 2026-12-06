# Organizar jogos de PS1 para Adrenaline
# Caminho dos jogos e onde ficarão as pastas organizadas
$SourcePath = "B:\<diretorio_conversao_dos_arquivos>\jogos_convertidos"

if (-not (Test-Path -LiteralPath $SourcePath -PathType Container)) {
    Write-Host "ERRO: Pasta de origem não encontrada: $SourcePath" -ForegroundColor Red
    exit 1
}

# Obter todos os arquivos PBP na pasta de origem
$Games = Get-ChildItem -LiteralPath $SourcePath -File -Filter "*.pbp"

if ($Games.Count -eq 0) {
    Write-Host "Nenhum arquivo PBP encontrado." -ForegroundColor Yellow
    exit 0
}

foreach ($Game in $Games) {
    # Criar uma pasta com o mesmo nome do arquivo PBP (sem extensão)
    $GameFolder = Join-Path $SourcePath $Game.BaseName
    # Definir o caminho de destino para o arquivo EBOOT.PBP dentro da nova pasta
    $DestinationFile = Join-Path $GameFolder "EBOOT.PBP"

    if (Test-Path -LiteralPath $GameFolder) {
        Write-Host "IGNORADO: Pasta já existe - $($Game.BaseName)" -ForegroundColor Yellow
        continue
    }

    try {
        New-Item -ItemType Directory -Path $GameFolder -ErrorAction Stop | Out-Null

        Move-Item -LiteralPath $Game.FullName -Destination $DestinationFile -ErrorAction Stop

        Write-Host "OK: $($Game.BaseName)" -ForegroundColor Green
    }
    catch {
        Write-Host "ERRO: $($Game.Name) - $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "`nOrganização concluída!" -ForegroundColor Cyan