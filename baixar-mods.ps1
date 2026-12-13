# Baixa os mods do pack direto das fontes oficiais (Modrinth e CurseForge) e confere o sha256.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$destino = Join-Path $base 'mods'
New-Item -ItemType Directory -Force $destino | Out-Null
$lista = Get-Content (Join-Path $base 'mods.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$oficiais = @('cdn.modrinth.com', 'mediafilez.forgecdn.net', 'edge.forgecdn.net')

$falhas = @()
$i = 0
foreach ($m in $lista) {
    $i++
    $arquivo = Join-Path $destino $m.arquivo
    if ((Test-Path $arquivo) -and ((Get-FileHash $arquivo -Algorithm SHA256).Hash -eq $m.sha256)) {
        Write-Host "[$i/$($lista.Count)] ja baixado: $($m.nome)"
        continue
    }
    $hostUrl = ([Uri]$m.url).Host
    if ($oficiais -notcontains $hostUrl) {
        $falhas += "$($m.nome): endereco fora das fontes oficiais ($hostUrl)"
        continue
    }
    Write-Host "[$i/$($lista.Count)] baixando: $($m.nome)"
    try {
        Invoke-WebRequest -Uri $m.url -OutFile $arquivo -UseBasicParsing -UserAgent 'modpack-a-serie/1.0'
    } catch {
        $falhas += "$($m.nome): erro no download ($($_.Exception.Message))"
        continue
    }
    if ((Get-FileHash $arquivo -Algorithm SHA256).Hash -ne $m.sha256) {
        Remove-Item $arquivo
        $falhas += "$($m.nome): arquivo diferente do esperado (sha256), apagado"
    }
}

Write-Host ''
if ($falhas.Count -eq 0) {
    Write-Host "PRONTO: $($lista.Count) mods na pasta 'mods'. Copie essa pasta para a pasta do jogo." -ForegroundColor Green
} else {
    Write-Host "Terminou com $($falhas.Count) problema(s). Rode de novo; se continuar, mande um print:" -ForegroundColor Red
    $falhas | ForEach-Object { Write-Host "  $_" }
}
