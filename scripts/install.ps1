#Requires -Version 5.1
<#
.SYNOPSIS
    Instala los programas de la lista "Formateo" usando winget.

.DESCRIPTION
    Script pensado para despues de formatear Windows.
    Instala por grupos (Sistema, Comunicacion, Juegos, Multimedia, Desarrollo) o todo.
    Se puede ejecutar varias veces: winget detecta lo que ya esta instalado.

.PARAMETER Grupo
    Grupo(s) a instalar: Todo, Sistema, Comunicacion, Juegos, Multimedia, Desarrollo.
    Se pueden separar por comas o espacios. Si se omite, se muestra un menu interactivo.

.EXAMPLE
    .\scripts\install.ps1
    .\scripts\install.ps1 -Grupo Juegos,Desarrollo
    .\scripts\install.ps1 -Grupo Todo -WhatIf
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string[]]$Grupo
)

$ErrorActionPreference = 'Continue'
$GruposValidos = @('Todo', 'Sistema', 'Comunicacion', 'Juegos', 'Multimedia', 'Desarrollo')

# Normaliza: acepta "Juegos,Desarrollo" tanto si llega como arreglo como si llega como un solo texto.
$Grupo = @(
    $Grupo |
        ForEach-Object { $_ -split '[,;\s]+' } |
        ForEach-Object { $_.Trim() } |
        Where-Object { $_ }
)
$gruposInvalidos = @($Grupo | Where-Object { $GruposValidos -notcontains $_ })
if ($gruposInvalidos.Count -gt 0) {
    Write-Host ("Grupo(s) no valido(s): {0}" -f ($gruposInvalidos -join ', ')) -ForegroundColor Red
    Write-Host ("Grupos disponibles: {0}" -f ($GruposValidos -join ', '))
    return
}

# Lista de paquetes: Nombre | Id de winget | Grupo
$Paquetes = @(
    # ---------- Sistema ----------
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Google Chrome'; Id = 'Google.Chrome' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Brave'; Id = 'Brave.Brave' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = '7-Zip'; Id = '7zip.7zip' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'VLC'; Id = 'VideoLAN.VLC' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Notepad++'; Id = 'Notepad++.Notepad++' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Microsoft PowerToys'; Id = 'Microsoft.PowerToys' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Rufus'; Id = 'Rufus.Rufus' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Java (Oracle JDK 21)'; Id = 'Oracle.JDK.21' }

    # ---------- Comunicacion ----------
    [pscustomobject]@{ Grupo = 'Comunicacion'; Nombre = 'Discord'; Id = 'Discord.Discord' }
    [pscustomobject]@{ Grupo = 'Comunicacion'; Nombre = 'Vencord'; Id = 'Vendicated.Vencord' }

    # ---------- Juegos ----------
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Steam'; Id = 'Valve.Steam' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Epic Games Launcher'; Id = 'EpicGames.EpicGamesLauncher' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Battle.net'; Id = 'Blizzard.BattleNet' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'League of Legends (LA2)'; Id = 'RiotGames.LeagueOfLegends.LA2' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Roblox'; Id = 'Roblox.Roblox' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Hearthstone Deck Tracker'; Id = 'HearthSim.HearthstoneDeckTracker' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'WowUp'; Id = 'WowUp.Wowup' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Chatterino7'; Id = 'SevenTV.Chatterino7' }

    # ---------- Multimedia ----------
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'Spotify'; Id = 'Spotify.Spotify' }
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'qBittorrent'; Id = 'qBittorrent.qBittorrent' }
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'Lightshot'; Id = 'Skillbrains.Lightshot' }

    # ---------- Desarrollo ----------
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Visual Studio Code'; Id = 'Microsoft.VisualStudioCode' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Node.js LTS'; Id = 'OpenJS.NodeJS.LTS' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Git'; Id = 'Git.Git' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Oh My Posh'; Id = 'JanDeDobbeleer.OhMyPosh' }
)

function Select-Grupos {
    Write-Host ''
    Write-Host 'Grupos disponibles:' -ForegroundColor Cyan
    Write-Host '  1) Sistema       navegadores, utilidades base y Java'
    Write-Host '  2) Comunicacion  Discord y Vencord'
    Write-Host '  3) Juegos        launchers y herramientas de juegos'
    Write-Host '  4) Multimedia    musica, torrents y capturas'
    Write-Host '  5) Desarrollo    VS Code, Node.js, Git y Oh My Posh'
    Write-Host ''
    $entrada = Read-Host 'Elige grupos separados por coma (Enter = Todo)'
    if ([string]::IsNullOrWhiteSpace($entrada)) { return @('Todo') }

    $mapa = @{
        '1' = 'Sistema'
        '2' = 'Comunicacion'
        '3' = 'Juegos'
        '4' = 'Multimedia'
        '5' = 'Desarrollo'
    }
    $elegidos = foreach ($token in ($entrada -split '[,;\s]+')) {
        $t = $token.Trim()
        if (-not $t) { continue }
        if ($mapa.ContainsKey($t)) { $mapa[$t] }
        elseif ($GruposValidos -contains $t) { $t }
        else { Write-Warning ("Opcion no reconocida: {0}" -f $t) }
    }
    return @($elegidos)
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host 'ERROR: winget no esta disponible.' -ForegroundColor Red
    Write-Host 'Instala "Instalador de aplicaciones" desde Microsoft Store o actualiza Windows y vuelve a intentarlo.'
    return
}

if (-not $Grupo -or $Grupo.Count -eq 0) {
    $Grupo = @(Select-Grupos)
}

if (-not $Grupo -or $Grupo.Count -eq 0) {
    Write-Host 'No se selecciono ningun grupo. Saliendo.'
    return
}

if ($Grupo -contains 'Todo') {
    $seleccion = @($Paquetes)
} else {
    $seleccion = @($Paquetes | Where-Object { $Grupo -contains $_.Grupo })
}

Write-Host ''
Write-Host ("Programas seleccionados: {0}" -f $seleccion.Count) -ForegroundColor Cyan

$instalados = 0
$yaEstaban = 0
$fallidos = @()

foreach ($p in $seleccion) {
    $etiqueta = "{0} [{1}]" -f $p.Nombre, $p.Id
    if (-not $PSCmdlet.ShouldProcess($etiqueta, 'instalar con winget')) { continue }

    Write-Host ''
    Write-Host ("==> {0} ({1})" -f $p.Nombre, $p.Grupo) -ForegroundColor Yellow

    $salida = & winget install --id $p.Id --exact --source winget --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String
    $codigo = $LASTEXITCODE

    if ($codigo -eq 0) {
        Write-Host ("    OK: {0}" -f $p.Nombre) -ForegroundColor Green
        $instalados++
    }
    elseif ($codigo -eq -1978335189 -or $salida -match 'already installed|ya est|No applicable update|no se encontr') {
        Write-Host ("    Ya estaba instalado o actualizado: {0}" -f $p.Nombre) -ForegroundColor DarkGray
        $yaEstaban++
    }
    else {
        Write-Host ("    FALLO (codigo {0}). Instalalo a mano desde el README." -f $codigo) -ForegroundColor Red
        $fallidos += $etiqueta
    }
}

Write-Host ''
Write-Host '================ RESUMEN ================' -ForegroundColor Cyan
Write-Host ("Instalados: {0} | Ya estaban: {1} | Fallidos: {2}" -f $instalados, $yaEstaban, $fallidos.Count)
foreach ($f in $fallidos) {
    Write-Host ("  - {0}" -f $f) -ForegroundColor Red
}

Write-Host ''
Write-Host 'Pendientes manuales (no estan en winget):' -ForegroundColor Yellow
Write-Host '  - NVIDIA App (drivers): https://www.nvidia.com/es-la/software/nvidia-app/'
Write-Host ''
Write-Host 'Siguiente paso: docs/formateo-paso-a-paso.md' -ForegroundColor Cyan
