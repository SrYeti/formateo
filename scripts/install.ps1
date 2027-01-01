#Requires -Version 5.1
<#
.SYNOPSIS
    Selector interactivo de programas para formatear Windows (estilo CTT WinUtil).

.DESCRIPTION
    Muestra una lista con casillas para elegir que programas instalar.
    No instala todo de una: tu marcas lo que quieres y pulsas Enter.

    Controles:
      Flechas arriba/abajo  mover el cursor
      Espacio               marcar / desmarcar
      A                     marcar todos
      N                     desmarcar todos
      Enter                 instalar lo marcado (pide confirmacion)
      Q / Esc               salir

    Usa winget para casi todo (algunas apps vienen de Microsoft Store via msstore).
    Entradas especiales:
      - VLC: restaurar mi configuracion -> copia configs\vlc\vlcrc a %APPDATA%\vlc
      - Astro: restaurar perfiles A50 -> copia configs\audio\astro\*.astroeq
      - opencode -> se instala con Bun: bun install -g --trust @opencode/cli
      - DBDelve -> abre su pagina de descargas (no esta en winget)

.PARAMETER Lista
    Muestra la lista numerada de programas y sale.

.PARAMETER Seleccion
    Instala directamente los programas indicados por numero (ej: -Seleccion 1,4,9)
    o por nombre. Sin esto se abre el menu interactivo.

.PARAMETER WhatIf
    Muestra lo que se haria sin instalar ni copiar nada.

.EXAMPLE
    .\scripts\install.ps1
.EXAMPLE
    .\scripts\install.ps1 -Lista
.EXAMPLE
    .\scripts\install.ps1 -Seleccion 1,4,9 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [switch]$Lista,
    [string[]]$Seleccion
)

$ErrorActionPreference = 'Continue'
$RaizRepo = Split-Path -Parent $PSScriptRoot

# ---------------------------------------------------------------------------
# Lista de programas (el orden define el numero de cada uno en -Seleccion)
# Tipo: winget | bun | vlc-config | web
# ---------------------------------------------------------------------------
$Items = @(
    # ---------- Sistema ----------
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Google Chrome'; Tipo = 'winget'; Id = 'Google.Chrome'; Nota = 'Navegador' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Brave'; Tipo = 'winget'; Id = 'Brave.Brave'; Nota = 'Navegador con bloqueo de anuncios' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = '7-Zip'; Tipo = 'winget'; Id = '7zip.7zip'; Nota = 'Descompresor de archivos' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'VLC'; Tipo = 'winget'; Id = 'VideoLAN.VLC'; Nota = 'Reproductor multimedia' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'VLC: restaurar mi configuracion'; Tipo = 'vlc-config'; Id = 'configs\vlc\vlcrc'; Nota = 'Copia mi vlcrc (filtros y calidad)' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Argus'; Tipo = 'winget'; Id = 'Ray-lea.Argus'; Nota = 'Administrador de tareas' }
    [pscustomobject]@{ Grupo = 'Sistema'; Nombre = 'Arke'; Tipo = 'winget'; Id = 'Koimsurai.Arke'; Nota = 'Explorador de archivos' }

    # ---------- Comunicacion ----------
    [pscustomobject]@{ Grupo = 'Comunicacion'; Nombre = 'Discord'; Tipo = 'winget'; Id = 'Discord.Discord'; Nota = 'Voz y chat' }
    [pscustomobject]@{ Grupo = 'Comunicacion'; Nombre = 'Vencord'; Tipo = 'winget'; Id = 'Vendicated.Vencord'; Nota = 'Mods para Discord (tras Discord)' }

    # ---------- Juegos ----------
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Steam'; Tipo = 'winget'; Id = 'Valve.Steam'; Nota = 'Tienda y launcher de juegos' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Epic Games Launcher'; Tipo = 'winget'; Id = 'EpicGames.EpicGamesLauncher'; Nota = 'Launcher de Epic Games' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Battle.net'; Tipo = 'winget'; Id = 'Blizzard.BattleNet'; Nota = 'Launcher de Blizzard' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'League of Legends (LA2)'; Tipo = 'winget'; Id = 'RiotGames.LeagueOfLegends.LA2'; Nota = 'MOBA de Riot (servidor LA2)' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Roblox'; Tipo = 'winget'; Id = 'Roblox.Roblox'; Nota = 'Plataforma de juegos' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Hearthstone Deck Tracker'; Tipo = 'winget'; Id = 'HearthSim.HearthstoneDeckTracker'; Nota = 'Tracker de Hearthstone (HSReplay)' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'CurseForge'; Tipo = 'winget'; Id = 'Overwolf.CurseForge'; Nota = 'Addons y mods (WoW, Minecraft...)' }
    [pscustomobject]@{ Grupo = 'Juegos'; Nombre = 'Modrinth'; Tipo = 'winget'; Id = 'Modrinth.ModrinthApp'; Nota = 'Mods y modpacks de Minecraft' }

    # ---------- Multimedia ----------
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'Spotify'; Tipo = 'winget'; Id = 'Spotify.Spotify'; Nota = 'Musica en streaming' }
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'Sonora'; Tipo = 'winget'; Id = 'SonoraHQ.Sonora'; Nota = 'Cliente de musica en streaming' }
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'qBittorrent'; Tipo = 'winget'; Id = 'qBittorrent.qBittorrent'; Nota = 'Cliente BitTorrent' }
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'Lightshot'; Tipo = 'winget'; Id = 'Skillbrains.Lightshot'; Nota = 'Capturas de pantalla' }
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'ComfyUI'; Tipo = 'winget'; Id = 'Comfy.ComfyUI-Desktop'; Nota = 'Generacion de imagenes con IA' }
    [pscustomobject]@{ Grupo = 'Multimedia'; Nombre = 'ArtCraft'; Tipo = 'winget'; Id = 'ArtCraft.ArtCraft'; Nota = 'Suite creativa open source' }

    # ---------- Audio ----------
    [pscustomobject]@{ Grupo = 'Audio'; Nombre = 'Astro Command Center'; Tipo = 'winget'; Fuente = 'msstore'; Id = '9PFZ8RFZG5X4'; Nota = 'Software del headset ASTRO A50' }
    [pscustomobject]@{ Grupo = 'Audio'; Nombre = 'Astro: restaurar perfiles A50'; Tipo = 'astro-config'; Id = 'configs\audio\astro'; Nota = 'Copia mis perfiles .astroeq (cierra la app)' }
    [pscustomobject]@{ Grupo = 'Audio'; Nombre = 'Dolby Access'; Tipo = 'winget'; Fuente = 'msstore'; Id = '9N0866FS04W8'; Nota = 'Dolby Atmos y EQ (perfiles en la nube)' }

    # ---------- Desarrollo ----------
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Visual Studio Code'; Tipo = 'winget'; Id = 'Microsoft.VisualStudioCode'; Nota = 'Editor de codigo' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Zed'; Tipo = 'winget'; Id = 'ZedIndustries.Zed'; Nota = 'Editor de codigo' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Node.js LTS'; Tipo = 'winget'; Id = 'OpenJS.NodeJS.LTS'; Nota = 'Runtime de JavaScript' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Bun'; Tipo = 'winget'; Id = 'Oven-sh.Bun'; Nota = 'Runtime y gestor de paquetes JS' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'opencode'; Tipo = 'bun'; Id = '@opencode/cli'; Nota = 'Agente de codigo (se instala con Bun)' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'Git'; Tipo = 'winget'; Id = 'Git.Git'; Nota = 'Control de versiones' }
    [pscustomobject]@{ Grupo = 'Desarrollo'; Nombre = 'DBDelve'; Tipo = 'web'; Id = 'https://github.com/ShayanAbbas1/dbdelve/releases'; Nota = 'Cliente de bases de datos (descarga web)' }
)

# ---------------------------------------------------------------------------
# Utilidades
# ---------------------------------------------------------------------------
function Get-Visibles {
    $altura = 30
    try { $altura = [Console]::WindowHeight } catch { }
    return [Math]::Max(4, $altura - 18)
}

function Show-Menu {
    param(
        [int]$Cursor,
        [int]$Scroll,
        [bool[]]$Marcado,
        [string]$Mensaje
    )

    [Console]::Clear()

    $ancho = 100
    try { $ancho = [Console]::WindowWidth } catch { }
    $maxNota = $ancho - 46

    $total = $Items.Count
    $marcados = 0
    for ($i = 0; $i -lt $total; $i++) { if ($Marcado[$i]) { $marcados++ } }

    Write-Host ''
    Write-Host '  FORMATEO - Selector de programas (estilo WinUtil)' -ForegroundColor Cyan
    Write-Host '  ==================================================' -ForegroundColor DarkGray
    Write-Host '  Espacio: marcar   Enter: instalar   A: todos   N: ninguno   Q: salir' -ForegroundColor DarkGray
    Write-Host ("  Marcados: {0} de {1}" -f $marcados, $total) -ForegroundColor Gray

    $visibles = Get-Visibles
    $fin = [Math]::Min($total - 1, $Scroll + $visibles - 1)

    for ($i = $Scroll; $i -le $fin; $i++) {
        $it = $Items[$i]
        $marca = ' '
        if ($Marcado[$i]) { $marca = 'x' }
        $puntero = ' '
        if ($i -eq $Cursor) { $puntero = '>' }

        $nota = $it.Nota
        if ($maxNota -lt 10) {
            $nota = ''
        }
        elseif ($nota.Length -gt $maxNota) {
            $nota = $nota.Substring(0, $maxNota - 1)
        }

        $esGrupo = ($i -eq $Scroll) -or ($i -eq 0) -or ($Items[$i - 1].Grupo -ne $it.Grupo)
        if ($esGrupo) {
            Write-Host ''
            Write-Host ("  -- {0} --" -f $it.Grupo) -ForegroundColor Cyan
        }

        $linea = "  {0} {1,2}) [{2}] {3,-31} {4}" -f $puntero, ($i + 1), $marca, $it.Nombre, $nota
        if ($i -eq $Cursor) {
            Write-Host $linea -ForegroundColor White -BackgroundColor DarkBlue
        }
        else {
            Write-Host $linea -ForegroundColor Gray
        }
    }

    Write-Host ''
    if ($Mensaje) {
        Write-Host ("  {0}" -f $Mensaje) -ForegroundColor Yellow
    }
    else {
        Write-Host '  Muevete con las flechas, marca con Espacio y pulsa Enter para instalar.' -ForegroundColor DarkGray
    }
}

function Invoke-Menu {
    $marcado = New-Object 'bool[]' $Items.Count
    $cursor = 0
    $scroll = 0
    $mensaje = ''
    $cursorPrevio = $true

    try { $cursorPrevio = [Console]::CursorVisible; [Console]::CursorVisible = $false } catch { }

    try {
        while ($true) {
            $visibles = Get-Visibles
            if ($cursor -lt $scroll) { $scroll = $cursor }
            if ($cursor -ge ($scroll + $visibles)) { $scroll = $cursor - $visibles + 1 }
            if ($scroll -lt 0) { $scroll = 0 }

            Show-Menu -Cursor $cursor -Scroll $scroll -Marcado $marcado -Mensaje $mensaje
            $mensaje = ''
            $tecla = [Console]::ReadKey($true)

            if ($tecla.Key -eq [ConsoleKey]::UpArrow) {
                if ($cursor -gt 0) { $cursor-- }
            }
            elseif ($tecla.Key -eq [ConsoleKey]::DownArrow) {
                if ($cursor -lt ($Items.Count - 1)) { $cursor++ }
            }
            elseif ($tecla.Key -eq [ConsoleKey]::Spacebar) {
                $marcado[$cursor] = -not $marcado[$cursor]
            }
            elseif ($tecla.Key -eq [ConsoleKey]::Enter) {
                $elegidos = @()
                for ($i = 0; $i -lt $Items.Count; $i++) {
                    if ($marcado[$i]) { $elegidos += $Items[$i] }
                }
                if ($elegidos.Count -eq 0) {
                    $mensaje = 'No hay nada marcado. Usa Espacio para marcar programas.'
                }
                else {
                    Write-Host ''
                    Write-Host ("  Vas a instalar/aplicar {0} elemento(s). Continuar? [S/N]: " -f $elegidos.Count) -NoNewline -ForegroundColor Yellow
                    $resp = [Console]::ReadKey($true)
                    if ($resp.KeyChar -match '[sSyY]') {
                        return $elegidos
                    }
                    $mensaje = 'Cancelado. Ajusta tu seleccion y vuelve a intentarlo.'
                }
            }
            elseif ($tecla.Key -eq [ConsoleKey]::Escape) {
                return @()
            }
            else {
                $c = [char]::ToUpperInvariant($tecla.KeyChar)
                if ($c -eq 'A') {
                    for ($i = 0; $i -lt $Items.Count; $i++) { $marcado[$i] = $true }
                }
                elseif ($c -eq 'N') {
                    for ($i = 0; $i -lt $Items.Count; $i++) { $marcado[$i] = $false }
                }
                elseif ($c -eq 'Q') {
                    return @()
                }
            }
        }
    }
    finally {
        try { [Console]::CursorVisible = $cursorPrevio } catch { }
    }
}

function Resolve-Seleccion {
    param([string[]]$Valores)

    $resultado = New-Object System.Collections.Generic.List[object]
    $vistos = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($valor in $Valores) {
        foreach ($tok in ($valor -split '[,;]+')) {
            $t = $tok.Trim()
            if (-not $t) { continue }
            if ($t -match '^\d+$') {
                $n = [int]$t
                if ($n -ge 1 -and $n -le $Items.Count) {
                    if ($vistos.Add($Items[$n - 1].Id)) { $resultado.Add($Items[$n - 1]) }
                }
                else {
                    Write-Warning ("Numero fuera de rango: {0}" -f $t)
                }
            }
            else {
                $coincidencias = @($Items | Where-Object { $_.Nombre -like "*$t*" })
                if ($coincidencias.Count -gt 0) {
                    foreach ($c in $coincidencias) {
                        if ($vistos.Add($c.Id)) { $resultado.Add($c) }
                    }
                }
                else {
                    Write-Warning ("No se encontro ningun programa que coincida con: {0}" -f $t)
                }
            }
        }
    }
    return $resultado.ToArray()
}

function Get-BunExe {
    $cmd = Get-Command bun -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }

    $candidatos = @(
        (Join-Path $env:USERPROFILE '.bun\bin\bun.exe'),
        (Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Links\bun.exe')
    )
    foreach ($c in $candidatos) {
        if (Test-Path -LiteralPath $c) { return $c }
    }

    # Bun pudo haberse instalado con winget en esta misma ejecucion: refrescar PATH
    try {
        $env:Path = ([Environment]::GetEnvironmentVariable('Path', 'Machine'), [Environment]::GetEnvironmentVariable('Path', 'User')) -join ';'
    } catch { }
    $cmd = Get-Command bun -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }

    $paquetes = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages'
    if (Test-Path -LiteralPath $paquetes) {
        $dir = Get-ChildItem -LiteralPath $paquetes -Directory -Filter 'Oven-sh.Bun*' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($dir) {
            $exe = Get-ChildItem -LiteralPath $dir.FullName -Recurse -Filter 'bun.exe' -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($exe) { return $exe.FullName }
        }
    }
    return $null
}

# ---------------------------------------------------------------------------
# Modo lista
# ---------------------------------------------------------------------------
if ($Lista) {
    $grupoActual = ''
    for ($i = 0; $i -lt $Items.Count; $i++) {
        $it = $Items[$i]
        if ($it.Grupo -ne $grupoActual) {
            $grupoActual = $it.Grupo
            Write-Host ''
            Write-Host ("[{0}]" -f $grupoActual) -ForegroundColor Cyan
        }
        Write-Host ("  {0,2}) {1,-31} {2}" -f ($i + 1), $it.Nombre, $it.Nota)
    }
    return
}

# ---------------------------------------------------------------------------
# Elegir que instalar
# ---------------------------------------------------------------------------
$seleccionados = @()

if ($Seleccion -and $Seleccion.Count -gt 0) {
    $seleccionados = @(Resolve-Seleccion -Valores $Seleccion)
}
else {
    $interactivo = $true
    try {
        if ([Console]::IsInputRedirected -or -not [Environment]::UserInteractive) { $interactivo = $false }
    } catch { $interactivo = $false }

    if (-not $interactivo) {
        Write-Host 'Entrada no interactiva. Usa -Lista para ver los numeros o -Seleccion <numeros>.' -ForegroundColor Yellow
        return
    }
    $seleccionados = @(Invoke-Menu)
}

if ($seleccionados.Count -eq 0) {
    Write-Host 'Nada seleccionado. Saliendo.'
    return
}

try { [Console]::Clear() } catch { }

# ---------------------------------------------------------------------------
# Ejecutar acciones
# ---------------------------------------------------------------------------
$resultados = @()

foreach ($it in $seleccionados) {
    $estado = ''

    if ($it.Tipo -eq 'winget') {
        $fuente = 'winget'
        if ($it.Fuente) { $fuente = $it.Fuente }

        if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
            $estado = 'FALLO (winget no disponible)'
        }
        elseif (-not $PSCmdlet.ShouldProcess(("{0} [{1}] ({2})" -f $it.Nombre, $it.Id, $fuente), 'instalar con winget')) {
            $estado = 'SIMULADO (WhatIf)'
        }
        else {
            Write-Host ''
            Write-Host ("==> Instalando {0} ({1}, {2})..." -f $it.Nombre, $it.Id, $fuente) -ForegroundColor Yellow
            $wingetArgs = @('install', '--id', $it.Id, '--exact', '--source', $fuente, '--accept-package-agreements', '--accept-source-agreements', '--disable-interactivity')
            if ($fuente -ne 'msstore') { $wingetArgs += '--silent' }
            $salida = & winget @wingetArgs 2>&1 | Out-String
            $codigo = $LASTEXITCODE
            if ($codigo -eq 0) {
                $estado = 'OK'
            }
            elseif ($codigo -eq -1978335189 -or $salida -match 'already installed|ya est|No applicable update|no se encontr') {
                $estado = 'Ya estaba instalado'
            }
            else {
                $estado = "FALLO (codigo $codigo)"
            }
        }
    }
    elseif ($it.Tipo -eq 'bun') {
        if (-not $PSCmdlet.ShouldProcess($it.Nombre, "bun install -g --trust $($it.Id)")) {
            $estado = 'SIMULADO (WhatIf)'
        }
        else {
            $bunExe = Get-BunExe
            if (-not $bunExe) {
                $estado = 'FALLO (Bun no esta instalado: marca Bun primero)'
            }
            else {
                Write-Host ''
                Write-Host '==> Instalando opencode con Bun...' -ForegroundColor Yellow
                $salida = & $bunExe install -g --trust $it.Id 2>&1 | Out-String
                if ($LASTEXITCODE -eq 0) {
                    $estado = 'OK (abre una terminal nueva y ejecuta: opencode)'
                }
                else {
                    $estado = "FALLO (codigo $LASTEXITCODE)"
                }
            }
        }
    }
    elseif ($it.Tipo -eq 'vlc-config') {
        $origen = Join-Path $RaizRepo $it.Id
        $destinoDir = Join-Path $env:APPDATA 'vlc'
        $destino = Join-Path $destinoDir 'vlcrc'

        if (-not (Test-Path -LiteralPath $origen)) {
            $estado = "FALLO (no existe $origen)"
        }
        elseif (-not $PSCmdlet.ShouldProcess($destino, 'copiar configuracion de VLC')) {
            $estado = 'SIMULADO (WhatIf)'
        }
        else {
            if (-not (Test-Path -LiteralPath $destinoDir)) {
                New-Item -ItemType Directory -Path $destinoDir -Force | Out-Null
            }
            if (Test-Path -LiteralPath $destino) {
                $respaldo = Join-Path $destinoDir ("vlcrc.bak-{0}" -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
                Copy-Item -LiteralPath $destino -Destination $respaldo -Force
            }
            Copy-Item -LiteralPath $origen -Destination $destino -Force
            $estado = 'OK (reinicia VLC para aplicar los cambios)'
            if (Get-Process -Name 'vlc' -ErrorAction SilentlyContinue) {
                $estado = 'OK (AVISO: VLC estaba abierto; cierralo y vuelve a abrirlo)'
            }
        }
    }
    elseif ($it.Tipo -eq 'astro-config') {
        $origen = Join-Path $RaizRepo $it.Id
        # Get-AppxPackage genera ruido con -WhatIf; lo desactivamos solo para esta consulta
        $whatIfPrevio = $WhatIfPreference
        $WhatIfPreference = $false
        $appx = Get-AppxPackage -Name 'AstroGaming.AstroCommandCenter' -ErrorAction SilentlyContinue | Select-Object -First 1
        $WhatIfPreference = $whatIfPrevio

        if (-not (Test-Path -LiteralPath $origen)) {
            $estado = "FALLO (no existe $origen)"
        }
        elseif (-not $appx) {
            $estado = 'FALLO (instala Astro Command Center primero)'
        }
        else {
            $familia = $appx.PackageFamilyName
            if (-not $familia) { $familia = "{0}_{1}" -f $appx.Name, $appx.PublisherId }
            $destinoDir = Join-Path $env:LOCALAPPDATA ("Packages\{0}\LocalState\ASTRO A50 New Wireless" -f $familia)

            if (-not $PSCmdlet.ShouldProcess($destinoDir, 'copiar perfiles de Astro A50 (.astroeq)')) {
                $estado = 'SIMULADO (WhatIf)'
            }
            else {
                if (-not (Test-Path -LiteralPath $destinoDir)) {
                    New-Item -ItemType Directory -Path $destinoDir -Force | Out-Null
                }
                $sello = Get-Date -Format 'yyyyMMdd-HHmmss'
                $carpetaRespaldo = Join-Path $destinoDir ("_backup_{0}" -f $sello)
                foreach ($f in (Get-ChildItem -LiteralPath $origen -Filter '*.astroeq' -File)) {
                    $objetivo = Join-Path $destinoDir $f.Name
                    if (Test-Path -LiteralPath $objetivo) {
                        if (-not (Test-Path -LiteralPath $carpetaRespaldo)) {
                            New-Item -ItemType Directory -Path $carpetaRespaldo -Force | Out-Null
                        }
                        Copy-Item -LiteralPath $objetivo -Destination (Join-Path $carpetaRespaldo $f.Name) -Force
                    }
                    Copy-Item -LiteralPath $f.FullName -Destination $objetivo -Force
                }
                $estado = 'OK (abre Astro Command Center para ver los perfiles)'
                $astroAbierto = Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Name -like '*Astro*' }
                if ($astroAbierto) {
                    $estado = 'OK (AVISO: cierra Astro Command Center y vuelve a abrirlo)'
                }
            }
        }
    }
    elseif ($it.Tipo -eq 'web') {
        if (-not $PSCmdlet.ShouldProcess($it.Id, 'abrir en el navegador')) {
            $estado = 'SIMULADO (WhatIf)'
        }
        else {
            Start-Process $it.Id
            $estado = 'OK (abierto en el navegador)'
        }
    }

    $resultados += [pscustomobject]@{ Nombre = $it.Nombre; Estado = $estado }
}

# ---------------------------------------------------------------------------
# Resumen
# ---------------------------------------------------------------------------
Write-Host ''
Write-Host '================ RESUMEN ================' -ForegroundColor Cyan
foreach ($r in $resultados) {
    $color = 'Gray'
    if ($r.Estado -eq 'OK' -or $r.Estado -like 'OK *') { $color = 'Green' }
    elseif ($r.Estado -like 'FALLO*') { $color = 'Red' }
    elseif ($r.Estado -like 'SIMULADO*') { $color = 'DarkGray' }
    Write-Host ("  {0,-34} {1}" -f $r.Nombre, $r.Estado) -ForegroundColor $color
}
Write-Host ''
Write-Host 'Notas:' -ForegroundColor Yellow
Write-Host '  - NVIDIA App (drivers) no esta en winget: https://www.nvidia.com/es-la/software/nvidia-app/'
Write-Host '  - Pi Roam aun no tiene version para Windows: https://pi.dev/roam'
Write-Host '  - Si restauraste la configuracion de VLC, cierra y abre VLC para aplicar los cambios.'
Write-Host '  - Perfiles Dolby Access: copia en configs/audio/dolby/perfiles.json (la app los sincroniza en la nube).'
Write-Host '  - WoW Forever: respalda addons e interfaz con scripts/backup-wow.ps1 (ver docs/wow.md).'
