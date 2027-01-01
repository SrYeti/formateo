# 🖥️ Formateo — Programas, utilidades y guías

Lista curada de programas y utilidades para dejar un PC con **Windows** listo después de formatear, más recursos de **programación** y herramientas web. Está armada a partir de mis marcadores de Chrome y Brave, y sirve como checklist reutilizable en cada formateo.

**Ir a:** [Selector interactivo](#-selector-interactivo-estilo-winutil) · [Programas](#-programas) · [WoW Forever y backups](#-wow-forever-y-backups) · [Utilidades web](#-utilidades-web) · [Guía de formateo](docs/formateo-paso-a-paso.md) · [Programación](docs/programacion.md) · [WoW Forever](docs/wow.md)

---

## 🧩 Selector interactivo (estilo WinUtil)

El repo incluye [`scripts/install.ps1`](scripts/install.ps1), un menú en consola con casillas al estilo de [CTT Windows Utility](https://github.com/ChrisTitusTech/winutil): **tú eliges qué instalar**, no instala nada de una sola vez.

```powershell
git clone https://github.com/SrYeti/formateo.git
cd formateo

.\scripts\install.ps1                          # abre el selector interactivo
.\scripts\install.ps1 -Lista                   # muestra la lista numerada
.\scripts\install.ps1 -Seleccion 1,4,9         # instala solo esos números
.\scripts\install.ps1 -Seleccion 1,4,9 -WhatIf # simular sin instalar nada
```

| Tecla | Acción |
|---|---|
| `↑` / `↓` | Mover el cursor |
| `Espacio` | Marcar / desmarcar |
| `A` / `N` | Marcar todos / desmarcar todos |
| `Enter` | Instalar lo marcado (pide confirmación) |
| `Q` o `Esc` | Salir sin hacer cambios |

- Usa **winget** para casi todo; **Astro Command Center** y **Dolby Access** se instalan desde Microsoft Store (`--source msstore`).
- **opencode** se instala con **Bun** (`bun install -g --trust @opencode/cli`); marca también **Bun** en la lista.
- **VLC: restaurar mi configuración** copia [`configs/vlc/vlcrc`](configs/vlc/README.md) a `%APPDATA%\vlc\vlcrc` (cierra VLC antes) y guarda una copia de seguridad del anterior.
- **Astro: restaurar perfiles A50** copia tus perfiles `.astroeq` de [`configs/audio`](configs/audio/README.md) a Astro Command Center (cierra la app antes).
- **DBDelve** no está en winget: abre su página de descargas en el navegador.
- Si PowerShell bloquea scripts: `powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1`.

---

## 📦 Programas

### 🎮 Juegos y launchers

| Programa | Para qué sirve | winget |
|---|---|---|
| [Steam](https://store.steampowered.com/?l=spanish) | Tienda y launcher de juegos de Valve. | `Valve.Steam` |
| [Epic Games Launcher](https://www.epicgames.com/site/en-US/home) | Tienda y launcher de Epic Games (juegos gratis cada semana). | `EpicGames.EpicGamesLauncher` |
| [Battle.net](https://us.shop.battle.net/es-es) | Launcher de Blizzard: WoW, Hearthstone, Diablo, Overwatch, Call of Duty. | `Blizzard.BattleNet` |
| [League of Legends](https://www.leagueoflegends.com/en-us/download/) | MOBA de Riot Games. Hay un paquete por servidor: `LA2` es Latinoamérica Sur (cambia el sufijo por `LA1`, `NA`, `EUW`, `BR`… según tu cuenta). | `RiotGames.LeagueOfLegends.LA2` |
| [Roblox](https://www.roblox.com/es/download) | Plataforma de juegos y experiencias. | `Roblox.Roblox` |
| [Hearthstone Deck Tracker](https://hsreplay.net/downloads/) | Tracker de partidas y gestor de mazos de Hearthstone (HSReplay). | `HearthSim.HearthstoneDeckTracker` |
| [CurseForge](https://www.curseforge.com/) | Gestor de addons y mods (WoW, Minecraft y más). | `Overwolf.CurseForge` |
| [Modrinth App](https://modrinth.com/app) | Launcher y gestor de mods y modpacks de Minecraft. | `Modrinth.ModrinthApp` |

### 💬 Comunicación

| Programa | Para qué sirve | winget |
|---|---|---|
| [Discord](https://discord.com/) | Voz, video y chat para comunidades y gaming. | `Discord.Discord` |
| [Vencord](https://vencord.dev/) | Mods y plugins para el cliente de Discord (instalar después de Discord). | `Vendicated.Vencord` |

### 🎵 Multimedia y creación

| Programa | Para qué sirve | winget |
|---|---|---|
| [Spotify](https://www.spotify.com/es/download/windows/) | Música y podcasts en streaming. | `Spotify.Spotify` |
| [Sonora](https://github.com/sonorahq/sonora) | Cliente nativo de música en streaming (Rust + GPUI). | `SonoraHQ.Sonora` |
| [qBittorrent](https://www.qbittorrent.org/download) | Cliente BitTorrent ligero y sin anuncios. | `qBittorrent.qBittorrent` |
| [Lightshot](https://app.prntscr.com/es/download.html) | Capturas de pantalla rápidas con anotaciones. | `Skillbrains.Lightshot` |
| [ComfyUI](https://www.comfy.org/download) | Interfaz por nodos para generar imágenes con IA (app de escritorio). | `Comfy.ComfyUI-Desktop` |
| [ArtCraft](https://getartcraft.com/) | Suite de apps creativas open source (PhotoCraft, VectorCraft, FilmCraft…). | `ArtCraft.ArtCraft` |

### 🎧 Audio

| Programa | Para qué sirve | winget / Store |
|---|---|---|
| [Astro Command Center](https://apps.microsoft.com/detail/9pfz8rfzg5x4) | Software del headset ASTRO A50: ecualizador, micrófono y balance juego/chat. Mis 5 perfiles `.astroeq` están copiados en [`configs/audio/astro`](configs/audio/README.md). | `9PFZ8RFZG5X4` (msstore) |
| [Dolby Access](https://apps.microsoft.com/detail/9n0866fs04w8) | Dolby Atmos para auriculares/altavoces y ecualizador personalizado (Custom 1-3). Perfiles sincronizados en la nube + copia de los valores en [`configs/audio/dolby`](configs/audio/README.md). | `9N0866FS04W8` (msstore) |

### 🔧 Sistema y utilidades

| Programa | Para qué sirve | winget |
|---|---|---|
| [Google Chrome](https://www.google.com/chrome/) | Navegador. | `Google.Chrome` |
| [Brave](https://brave.com/) | Navegador con bloqueo de anuncios integrado. | `Brave.Brave` |
| [7-Zip](https://www.7-zip.org/) | Descompresor de archivos (ZIP, RAR, 7z…). | `7zip.7zip` |
| [VLC](https://www.videolan.org/vlc/) | Reproductor multimedia universal. Incluye mi configuración de filtros y calidad en [`configs/vlc`](configs/vlc/README.md). | `VideoLAN.VLC` |
| [Argus](https://github.com/Ray-lea/Argus) | Administrador de tareas moderno y rápido (Rust + GPUI). | `Ray-lea.Argus` |
| [Arke](https://github.com/Koimsurai/Arke) | Explorador de archivos rápido para Windows (Rust + GPUI). | `Koimsurai.Arke` |
| [NVIDIA App](https://www.nvidia.com/es-la/software/nvidia-app/) | Drivers, optimización de juegos, overlay y grabación (reemplaza a GeForce Experience). | — (descarga manual) |

### 💻 Desarrollo

| Herramienta | Para qué sirve | winget |
|---|---|---|
| [Visual Studio Code](https://code.visualstudio.com/) | Editor de código. | `Microsoft.VisualStudioCode` |
| [Zed](https://zed.dev/) | Editor de código nativo y rápido (Rust + GPUI). | `ZedIndustries.Zed` |
| [Node.js LTS](https://nodejs.org/en) | Entorno de ejecución de JavaScript. | `OpenJS.NodeJS.LTS` |
| [Bun](https://bun.sh/) | Runtime todo-en-uno para JavaScript/TypeScript: runtime, bundler, tests y gestor de paquetes. | `Oven-sh.Bun` |
| [opencode](https://opencode.ai/docs/) | Agente de código para la terminal. Se instala con Bun: `bun install -g --trust @opencode/cli`. | — (acción del selector) |
| [Git](https://git-scm.com/downloads) | Control de versiones. | `Git.Git` |
| [DBDelve](https://github.com/ShayanAbbas1/dbdelve/releases) | Cliente de bases de datos multi-motor (PostgreSQL, MySQL, SQLite, SQL Server, MongoDB, Redis, ClickHouse…). | — (descarga manual) |
| [Pi Roam](https://pi.dev/roam) | Espacio compartido para sesiones de agentes de IA. **Aún sin versión para Windows**: solo enlace. | — (web) |

Detalles y comandos en [docs/programacion.md](docs/programacion.md).

---

## 🐉 WoW Forever y backups

Todo lo de **World of Warcraft: Forever** (`_forever_`) está en **[docs/wow.md](docs/wow.md)**: qué carpetas guardar, cómo usar CurseForge Sync, addons para exportar ajustes y cómo restaurar.

- **Backup completo (addons + interfaz)**: [`scripts/backup-wow.ps1`](scripts/backup-wow.ps1) empaqueta `Interface\AddOns` + `WTF` en un ZIP con fecha y manifiesto de addons, y lo guarda en Google Drive (`G:\Mi unidad\backup\WoW`). Restaura con `-Restaurar <zip>`.
- **CurseForge**: gestiona los addons de `_forever_` y su Sync Profile reinstala la lista de addons en otro PC, pero no guarda tus `SavedVariables`, keybinds ni perfiles: para eso está el ZIP (o el backup manual de `AddOns` + `WTF`).
- **RXP Decryption Tool (RXPFree)**: [inariaa.github.io/rxp_decrypter](https://inariaa.github.io/rxp_decrypter/) — genera cadenas de guías de RXP para WoW Forever desde el navegador.

```powershell
.\scripts\backup-wow.ps1                 # backup de _forever_
.\scripts\backup-wow.ps1 -WhatIf         # simular
.\scripts\backup-wow.ps1 -Restaurar "G:\Mi unidad\backup\WoW\WoW_forever_AAA-MM-DD_HHMM.zip"
```

---

## 🌐 Utilidades web

Herramientas online para el día a día: compresión de imágenes, audio, red, hardware, productividad y más. Lista completa en [docs/utilidades.md](docs/utilidades.md).

| Utilidad | Para qué sirve |
|---|---|
| [Squoosh](https://squoosh.app/) | Comprimir y convertir imágenes en el navegador. |
| [Excalidraw](https://excalidraw.com/) | Pizarra para diagramas y esquemas. |
| [cobalt](https://cobalt.tools/) | Descargar audio/video de redes sociales. |
| [Speedtest](https://www.speedtest.net/es) / [Fast.com](https://fast.com/es) | Medir la velocidad de la conexión. |
| [SoloTodo](https://www.solotodo.cl/) / [PCPartPicker](https://pcpartpicker.com/) | Precios en Chile y compatibilidad de componentes. |
| [SteamDB](https://steamdb.info/) | Precios, descuentos y datos de Steam. |

---

## 🧹 Guía de formateo

Checklist y pasos completos (respaldo, USB booteable, instalación, drivers y configuración) en **[docs/formateo-paso-a-paso.md](docs/formateo-paso-a-paso.md)**.

Resumen:

1. **Respalda** archivos, marcadores, contraseñas y licencias.
2. **Crea el USB** booteable con la herramienta oficial de Microsoft.
3. **Instala Windows** (edición según tu licencia) y actualiza con Windows Update.
4. **Instala drivers** (GPU, chipset, red).
5. **Elige tus programas** con `scripts/install.ps1` o desde las tablas de arriba.
6. **Configura** navegador, VLC, copias de seguridad y el resto de ajustes.

---

## 📁 Estructura del repositorio

```text
formateo/
├── README.md                      # Esta portada: listas y accesos rápidos
├── configs/
│   ├── audio/
│   │   ├── README.md              # Astro A50 y Dolby Access: dónde viven los perfiles
│   │   ├── astro\*.astroeq        # Mis 5 perfiles de ecualización del ASTRO A50
│   │   └── dolby\perfiles.json    # Perfiles Custom (EQ) extraídos de Dolby Access
│   └── vlc/
│       ├── README.md              # Qué ajustes tiene mi configuración de VLC
│       └── vlcrc                  # Configuración actual de VLC (filtros y calidad)
├── docs/
│   ├── formateo-paso-a-paso.md    # Guía y checklist de formateo
│   ├── programacion.md            # Herramientas y recursos de desarrollo
│   ├── utilidades.md              # Utilidades web y extras por categoría
│   └── wow.md                     # WoW Forever: backup de addons e interfaz
└── scripts/
    ├── install.ps1                # Selector interactivo estilo WinUtil
    └── backup-wow.ps1             # Backup / restauración de addons + WTF de WoW
```

## 📝 Origen y criterios

- Base: carpetas **Formateo**, **Programacion** y **Cosas** de los marcadores de Chrome/Brave.
- Se excluyeron enlaces personales (tarjetas, perfiles, router, cuentas), carpetas de ocio (`Juegos`, `Fome`, `Video`, `Perfiles`) y enlaces de activación no oficial o de descarga de contenido con derechos de autor.
- Los enlaces de descarga apuntan a las páginas oficiales de cada programa.
