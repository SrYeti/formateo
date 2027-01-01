# 🖥️ Formateo — Programas, utilidades y guías

Lista curada de programas y utilidades para dejar un PC con **Windows** listo después de formatear, más recursos de **programación** y herramientas web. Está armada a partir de mis marcadores de Chrome y Brave, y sirve como checklist reutilizable en cada formateo.

**Ir a:** [Instalación automática](#-instalación-automática) · [Programas](#-programas) · [Utilidades web](#-utilidades-web) · [Guía de formateo](docs/formateo-paso-a-paso.md) · [Programación](docs/programacion.md)

---

## ⚡ Instalación automática

El repo incluye [`scripts/install.ps1`](scripts/install.ps1), que instala los programas por grupos usando [`winget`](https://learn.microsoft.com/windows/package-manager/winget/):

```powershell
git clone https://github.com/SrYeti/formateo.git
cd formateo

.\scripts\install.ps1                      # menú interactivo
.\scripts\install.ps1 -Grupo Juegos,Desarrollo
.\scripts\install.ps1 -Grupo Todo -WhatIf  # simular sin instalar nada
```

- **Grupos:** `Sistema`, `Comunicacion`, `Juegos`, `Multimedia`, `Desarrollo` (o `Todo`).
- Se puede ejecutar varias veces: winget detecta lo que ya está instalado y no lo duplica.
- Si PowerShell bloquea la ejecución de scripts: `powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1`.
- El script no instala **NVIDIA App** porque no está en winget: descárgala desde el enlace de la tabla.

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
| [WowUp](https://wowup.io/) | Gestor de addons para World of Warcraft. | `WowUp.Wowup` |
| [Chatterino7](https://github.com/SevenTV/chatterino7) | Cliente de chat de Twitch (fork de Chatterino con funciones extra). | `SevenTV.Chatterino7` |

### 💬 Comunicación

| Programa | Para qué sirve | winget |
|---|---|---|
| [Discord](https://discord.com/) | Voz, video y chat para comunidades y gaming. | `Discord.Discord` |
| [Vencord](https://vencord.dev/) | Mods y plugins para el cliente de Discord (instalar después de Discord). | `Vendicated.Vencord` |

### 🎵 Multimedia y capturas

| Programa | Para qué sirve | winget |
|---|---|---|
| [Spotify](https://www.spotify.com/es/download/windows/) | Música y podcasts en streaming. | `Spotify.Spotify` |
| [qBittorrent](https://www.qbittorrent.org/download) | Cliente BitTorrent ligero y sin anuncios. | `qBittorrent.qBittorrent` |
| [Lightshot](https://app.prntscr.com/es/download.html) | Capturas de pantalla rápidas con anotaciones. | `Skillbrains.Lightshot` |

### 🔧 Drivers y sistema

| Programa | Para qué sirve | winget |
|---|---|---|
| [NVIDIA App](https://www.nvidia.com/es-la/software/nvidia-app/) (antes GeForce Experience) | Drivers, optimización de juegos, overlay y grabación. | — (descarga manual) |
| [Java (Oracle JDK 21)](https://www.oracle.com/java/technologies/downloads/) | Runtime/kit de Java (Minecraft Java y varias apps). Alternativa open source: `EclipseAdoptium.Temurin.21.JDK`. | `Oracle.JDK.21` |

### ➕ Añadidos recomendados

No estaban en los marcadores, pero son útiles en un formateo desde cero.

| Programa | Para qué sirve | winget |
|---|---|---|
| [Google Chrome](https://www.google.com/chrome/) | Navegador. | `Google.Chrome` |
| [Brave](https://brave.com/) | Navegador con bloqueo de anuncios integrado. | `Brave.Brave` |
| [7-Zip](https://www.7-zip.org/) | Descompresor de archivos (ZIP, RAR, 7z…). | `7zip.7zip` |
| [VLC](https://www.videolan.org/vlc/) | Reproductor multimedia universal. | `VideoLAN.VLC` |
| [Notepad++](https://notepad-plus-plus.org/) | Editor de texto ligero. | `Notepad++.Notepad++` |
| [PowerToys](https://learn.microsoft.com/windows/powertoys/) | Utilidades oficiales de Microsoft (FancyZones, PowerToys Run, etc.). | `Microsoft.PowerToys` |
| [Rufus](https://rufus.ie/) | Crear un USB booteable desde una ISO. | `Rufus.Rufus` |

### 💻 Programación

| Herramienta | Para qué sirve | winget |
|---|---|---|
| [Visual Studio Code](https://code.visualstudio.com/) | Editor de código. | `Microsoft.VisualStudioCode` |
| [Node.js LTS](https://nodejs.org/en) | Entorno de ejecución de JavaScript. | `OpenJS.NodeJS.LTS` |
| [Git](https://git-scm.com/downloads) | Control de versiones. | `Git.Git` |
| [Oh My Posh](https://ohmyposh.dev/) | Prompt personalizable para la terminal. | `JanDeDobbeleer.OhMyPosh` |
| [DeepWiki](https://deepwiki.org/) | Documentación y chat con IA sobre repositorios de GitHub. | — (web) |

Detalles, comandos y guías en [docs/programacion.md](docs/programacion.md).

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
2. **Crea el USB** booteable con la herramienta oficial de Microsoft o Rufus.
3. **Instala Windows** (edición según tu licencia) y actualiza con Windows Update.
4. **Instala drivers** (GPU, chipset, red).
5. **Instala los programas** con `scripts/install.ps1` o desde las tablas de arriba.
6. **Configura** navegador, terminal y copias de seguridad.

---

## 📁 Estructura del repositorio

```text
formateo/
├── README.md                      # Esta portada: listas y accesos rápidos
├── docs/
│   ├── formateo-paso-a-paso.md    # Guía y checklist de formateo
│   ├── programacion.md            # Herramientas y recursos de desarrollo
│   └── utilidades.md              # Utilidades web y extras por categoría
└── scripts/
    └── install.ps1                # Instalación por grupos con winget
```

## 📝 Origen y criterios

- Base: carpetas **Formateo**, **Programacion** y **Cosas** de los marcadores de Chrome/Brave.
- Se excluyeron enlaces personales (tarjetas, perfiles, router, cuentas), carpetas de ocio (`Juegos`, `Fome`, `Video`, `Perfiles`) y enlaces de activación no oficial o de descarga de contenido con derechos de autor.
- Los enlaces de descarga apuntan a las páginas oficiales de cada programa.
