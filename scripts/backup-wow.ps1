#Requires -Version 5.1
<#
.SYNOPSIS
    Crea o restaura un backup completo de addons e interfaz de World of Warcraft.

.DESCRIPTION
    Empaqueta Interface\AddOns y WTF de una edicion de WoW en un ZIP con fecha.
    - Interface\AddOns: los addons instalados.
    - WTF: keybinds, macros, ajustes de interfaz, perfiles y SavedVariables.
    - _manifest_addons.txt: lista de addons con version y titulo.

    Por defecto usa WoW Forever (_forever_) instalado en
    C:\Program Files (x86)\World of Warcraft y guarda el ZIP en
    G:\Mi unidad\backup\WoW (Google Drive), OneDrive\Backups\WoW o
    Documentos\WoW-Backups, segun cual exista.

.PARAMETER Edicion
    Carpeta de la edicion dentro de la instalacion. Por defecto: _forever_.
    Ejemplos: _forever_, _retail_, _anniversary_, _classic_.

.PARAMETER Wow
    Ruta de la instalacion de World of Warcraft.

.PARAMETER Destino
    Carpeta donde se guardan los ZIP. Si se omite, se elige automaticamente.

.PARAMETER Restaurar
    Ruta de un ZIP creado por este script. En vez de crear un backup, lo restaura
    en la edicion indicada. Antes renombra lo actual a AddOns_bak_<fecha> y
    WTF_bak_<fecha> dentro de la misma instalacion.

.PARAMETER Forzar
    Permite respaldar aunque WoW este abierto (no recomendado: WTF se escribe al salir).

.EXAMPLE
    .\scripts\backup-wow.ps1
    .\scripts\backup-wow.ps1 -Destino D:\Backups\WoW
    .\scripts\backup-wow.ps1 -Edicion _anniversary_
    .\scripts\backup-wow.ps1 -Restaurar "G:\Mi unidad\backup\WoW\WoW_forever_2027-01-01_1530.zip"
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$Edicion = '_forever_',
    [string]$Wow = 'C:\Program Files (x86)\World of Warcraft',
    [string]$Destino,
    [string]$Restaurar,
    [switch]$Forzar
)

$ErrorActionPreference = 'Continue'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Get-DestinoPorDefecto {
    $google = 'G:\Mi unidad\backup'
    if (Test-Path -LiteralPath $google) {
        return (Join-Path $google 'WoW')
    }
    if ($env:OneDrive -and (Test-Path -LiteralPath $env:OneDrive)) {
        return (Join-Path $env:OneDrive 'Backups\WoW')
    }
    return (Join-Path $env:USERPROFILE 'Documents\WoW-Backups')
}

function Get-WowAbierto {
    param([string]$EdicionDir)
    $ruta = $EdicionDir.TrimEnd('\') + '\'
    return @(Get-Process -ErrorAction SilentlyContinue | Where-Object {
            $_.Path -and $_.Path.StartsWith($ruta, [StringComparison]::OrdinalIgnoreCase)
        })
}

function Get-ManifiestoAddons {
    param([string]$AddonsDir, [string]$Edicion)
    $lineas = New-Object System.Collections.Generic.List[string]
    $lineas.Add("Backup de WoW - $Edicion - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
    $lineas.Add('')

    $carpetas = @(Get-ChildItem -LiteralPath $AddonsDir -Directory -ErrorAction SilentlyContinue | Sort-Object Name)
    $lineas.Add(("AddOns: {0} carpetas" -f $carpetas.Count))
    $lineas.Add('')
    foreach ($dir in $carpetas) {
        $titulo = ''
        $version = ''
        $toc = Join-Path $dir.FullName ($dir.Name + '.toc')
        if (Test-Path -LiteralPath $toc) {
            $contenido = Get-Content -LiteralPath $toc -TotalCount 40 -ErrorAction SilentlyContinue
            foreach ($l in $contenido) {
                if ($l -match '^##\s*Title:\s*(.+)$') { $titulo = $Matches[1].Trim() }
                elseif ($l -match '^##\s*Version:\s*(.+)$') { $version = $Matches[1].Trim() }
            }
        }
        $lineas.Add((("{0}`t{1}`t{2}" -f $dir.Name, $version, $titulo).TrimEnd()))
    }
    return $lineas
}

if (-not $Destino) { $Destino = Get-DestinoPorDefecto }
$edicionDir = Join-Path $Wow $Edicion
$edicionLimpia = $Edicion.Trim('_')

# ---------------------------------------------------------------------------
# Modo restaurar
# ---------------------------------------------------------------------------
if ($Restaurar) {
    if (-not (Test-Path -LiteralPath $Restaurar)) {
        Write-Host ("ERROR: no existe el ZIP: {0}" -f $Restaurar) -ForegroundColor Red
        return
    }
    if (-not (Test-Path -LiteralPath $edicionDir)) {
        Write-Host ("ERROR: no existe la instalacion: {0}" -f $edicionDir) -ForegroundColor Red
        return
    }
    $abierto = Get-WowAbierto -EdicionDir $edicionDir
    if ($abierto.Count -gt 0) {
        Write-Host 'ERROR: cierra WoW antes de restaurar (hay un proceso de WoW abierto).' -ForegroundColor Red
        return
    }
    if (-not $PSCmdlet.ShouldProcess($edicionDir, ("restaurar backup {0}" -f (Split-Path -Leaf $Restaurar)))) {
        return
    }

    $tmp = Join-Path $env:TEMP ("wow-restore-{0}" -f (Get-Random))
    New-Item -ItemType Directory -Path $tmp -Force | Out-Null
    try {
        Write-Host ("Extrayendo {0}..." -f (Split-Path -Leaf $Restaurar)) -ForegroundColor Yellow
        [IO.Compression.ZipFile]::ExtractToDirectory($Restaurar, $tmp)

        $srcAddons = Join-Path $tmp 'Interface\AddOns'
        $srcWtf = Join-Path $tmp 'WTF'
        if (-not (Test-Path -LiteralPath $srcAddons)) {
            Write-Host 'ERROR: el ZIP no contiene Interface\AddOns. No se toco nada.' -ForegroundColor Red
            return
        }

        $sello = Get-Date -Format 'yyyyMMdd-HHmmss'
        $interfazDir = Join-Path $edicionDir 'Interface'
        $addonsActual = Join-Path $interfazDir 'AddOns'
        $wtfActual = Join-Path $edicionDir 'WTF'

        if (Test-Path -LiteralPath $addonsActual) {
            $addonsViejo = Join-Path $interfazDir ("AddOns_bak_{0}" -f $sello)
            Move-Item -LiteralPath $addonsActual -Destination $addonsViejo
            Write-Host ("AddOns anteriores guardados en: {0}" -f $addonsViejo) -ForegroundColor DarkGray
        }
        if (Test-Path -LiteralPath $srcWtf) {
            if (Test-Path -LiteralPath $wtfActual) {
                $wtfViejo = Join-Path $edicionDir ("WTF_bak_{0}" -f $sello)
                Move-Item -LiteralPath $wtfActual -Destination $wtfViejo
                Write-Host ("WTF anterior guardado en: {0}" -f $wtfViejo) -ForegroundColor DarkGray
            }
            Move-Item -LiteralPath $srcWtf -Destination $wtfActual
        }
        if (-not (Test-Path -LiteralPath $interfazDir)) {
            New-Item -ItemType Directory -Path $interfazDir -Force | Out-Null
        }
        Move-Item -LiteralPath $srcAddons -Destination $addonsActual

        $nAddons = @(Get-ChildItem -LiteralPath $addonsActual -Directory -ErrorAction SilentlyContinue).Count
        Write-Host ''
        Write-Host ("Backup restaurado en {0}: {1} addons." -f $edicionDir, $nAddons) -ForegroundColor Green
        Write-Host 'Abre WoW y revisa que tus addons y ajustes esten como antes.' -ForegroundColor Cyan
    }
    catch {
        Write-Host ("ERROR al restaurar: {0}" -f $_.Exception.Message) -ForegroundColor Red
        Write-Host 'Los datos anteriores no se borraron: si algo fallo, estan en las carpetas *_bak_*.' -ForegroundColor Yellow
    }
    finally {
        Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }
    return
}

# ---------------------------------------------------------------------------
# Modo backup
# ---------------------------------------------------------------------------
$addonsDir = Join-Path $edicionDir 'Interface\AddOns'
$wtfDir = Join-Path $edicionDir 'WTF'

if (-not (Test-Path -LiteralPath $addonsDir)) {
    Write-Host ("ERROR: no existe {0}" -f $addonsDir) -ForegroundColor Red
    Write-Host 'Revisa la ruta con -Wow y la edicion con -Edicion (por ejemplo _forever_).' -ForegroundColor Yellow
    return
}

$abierto = Get-WowAbierto -EdicionDir $edicionDir
if ($abierto.Count -gt 0 -and -not $Forzar) {
    Write-Host 'ERROR: WoW esta abierto. Cierralo antes de respaldar (WTF se guarda al salir).' -ForegroundColor Red
    Write-Host 'Si de verdad quieres continuar con WoW abierto, agrega -Forzar.' -ForegroundColor Yellow
    return
}

$archivosAddons = @(Get-ChildItem -LiteralPath $addonsDir -Recurse -File -Force -ErrorAction SilentlyContinue)
$archivosWtf = @()
$incluirWtf = Test-Path -LiteralPath $wtfDir
if ($incluirWtf) {
    $archivosWtf = @(Get-ChildItem -LiteralPath $wtfDir -Recurse -File -Force -ErrorAction SilentlyContinue)
}
$totalArchivos = $archivosAddons.Count + $archivosWtf.Count
$totalMB = [Math]::Round((($archivosAddons + $archivosWtf | Measure-Object Length -Sum).Sum) / 1MB, 1)
$nAddons = @(Get-ChildItem -LiteralPath $addonsDir -Directory -ErrorAction SilentlyContinue).Count

$sello = Get-Date -Format 'yyyy-MM-dd_HHmm'
$zipPath = Join-Path $Destino ("WoW_{0}_{1}.zip" -f $edicionLimpia, $sello)

Write-Host ''
Write-Host ("Backup de WoW: {0}" -f $edicionDir) -ForegroundColor Cyan
Write-Host ("  AddOns: {0} carpetas, {1} archivos" -f $nAddons, $archivosAddons.Count)
if ($incluirWtf) { Write-Host ("  WTF:    {0} archivos" -f $archivosWtf.Count) }
else { Write-Host '  WTF:    no existe (se omite)' -ForegroundColor Yellow }
Write-Host ("  Total:  {0} archivos, {1} MB" -f $totalArchivos, $totalMB)
Write-Host ("  ZIP:    {0}" -f $zipPath)
Write-Host ''

if (-not $PSCmdlet.ShouldProcess($zipPath, ("crear backup de WoW {0} (AddOns + WTF)" -f $Edicion))) {
    return
}

try {
    if (-not (Test-Path -LiteralPath $Destino)) {
        New-Item -ItemType Directory -Path $Destino -Force | Out-Null
    }
}
catch {
    Write-Host ("ERROR: no se pudo crear la carpeta destino {0}: {1}" -f $Destino, $_.Exception.Message) -ForegroundColor Red
    return
}

$inicio = Get-Date
$zip = [IO.Compression.ZipFile]::Open($zipPath, [IO.Compression.ZipArchiveMode]::Create)
try {
    $base = $edicionDir.TrimEnd('\') + '\'
    $todos = @($archivosAddons) + @($archivosWtf)
    $hechos = 0
    foreach ($f in $todos) {
        $rel = $f.FullName.Substring($base.Length).Replace('\', '/')
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $rel, [IO.Compression.CompressionLevel]::Optimal) | Out-Null
        $hechos++
        if (($hechos % 1000) -eq 0) {
            Write-Host ("  ... {0} / {1} archivos" -f $hechos, $totalArchivos) -ForegroundColor DarkGray
        }
    }

    # Manifiesto dentro del ZIP
    $manifiesto = Get-ManifiestoAddons -AddonsDir $addonsDir -Edicion $Edicion
    $entrada = $zip.CreateEntry('_manifest_addons.txt')
    $escritor = New-Object System.IO.StreamWriter($entrada.Open(), (New-Object System.Text.UTF8Encoding($false)))
    try {
        foreach ($linea in $manifiesto) { $escritor.WriteLine($linea) }
    }
    finally {
        $escritor.Dispose()
    }
}
catch {
    Write-Host ("ERROR al crear el ZIP: {0}" -f $_.Exception.Message) -ForegroundColor Red
    $zip.Dispose()
    Remove-Item -LiteralPath $zipPath -Force -ErrorAction SilentlyContinue
    return
}
finally {
    try { $zip.Dispose() } catch { }
}

# Copia del manifiesto junto al ZIP, para verla sin abrirlo
$manifiestoPath = $zipPath -replace '\.zip$', '.manifest.txt'
try {
    $manifiesto | Set-Content -LiteralPath $manifiestoPath -Encoding UTF8
}
catch { }

$zipMB = [Math]::Round((Get-Item -LiteralPath $zipPath).Length / 1MB, 1)
$segundos = [Math]::Round(((Get-Date) - $inicio).TotalSeconds, 0)
Write-Host ''
Write-Host ("Backup creado: {0}" -f $zipPath) -ForegroundColor Green
Write-Host ("  {0} MB, {1} archivos, {2} s" -f $zipMB, ($totalArchivos + 1), $segundos)
Write-Host ("Manifiesto: {0}" -f $manifiestoPath) -ForegroundColor DarkGray
Write-Host ''
Write-Host 'Recuerda tener una segunda copia (disco externo, otra nube) para que dure "para siempre".' -ForegroundColor Cyan
