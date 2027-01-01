# 💻 Programación

Herramientas y recursos de la carpeta **Programacion** de mis marcadores (más algunos añadidos), con el comando de instalación de cada una.

## Herramientas

| Herramienta | Para qué sirve | Enlace | winget |
|---|---|---|---|
| Visual Studio Code | Editor de código ligero y extensible. | [code.visualstudio.com](https://code.visualstudio.com/) | `Microsoft.VisualStudioCode` |
| Zed | Editor de código nativo y rápido, escrito en Rust. | [zed.dev](https://zed.dev/) | `ZedIndustries.Zed` |
| Node.js LTS | Entorno de ejecución de JavaScript (incluye npm). | [nodejs.org](https://nodejs.org/en) | `OpenJS.NodeJS.LTS` |
| Bun | Runtime, bundler, test runner y gestor de paquetes para JavaScript/TypeScript. | [bun.sh](https://bun.sh/) | `Oven-sh.Bun` |
| opencode | Agente de código para la terminal. Se instala con Bun. | [opencode.ai/docs](https://opencode.ai/docs/) | — (comando Bun) |
| Git | Control de versiones distribuido. | [git-scm.com](https://git-scm.com/downloads) | `Git.Git` |
| DBDelve | Cliente de bases de datos multi-motor (PostgreSQL, MySQL, SQLite, SQL Server, MongoDB, Redis, ClickHouse…). | [github.com/ShayanAbbas1/dbdelve](https://github.com/ShayanAbbas1/dbdelve/releases) | — (descarga manual) |
| Pi Roam | Espacio compartido para sesiones de agentes de IA. **Aún sin versión para Windows.** | [pi.dev/roam](https://pi.dev/roam) | — (web) |

## Instalación con el selector

```powershell
.\scripts\install.ps1
```

Abre el menú con casillas, marca lo que quieras (por ejemplo **Bun** y **opencode**) y pulsa `Enter`. También puedes ir directo por número:

```powershell
.\scripts\install.ps1 -Lista
.\scripts\install.ps1 -Seleccion 24,25,26,27,28,29 -WhatIf
```

## Bun + opencode

**opencode** se instala con **Bun**, no con npm ni winget:

```powershell
winget install --id Oven-sh.Bun --exact --source winget
bun install -g --trust @opencode/cli
opencode --version
```

- El paquete es `@opencode/cli` (v2). El `--trust` es necesario porque usa un script de postinstalación para elegir el binario nativo de tu plataforma.
- Si después de instalar `bun` u `opencode` la terminal no los reconoce, **abre una terminal nueva** (se actualizó el PATH).
- Bun suele quedar en `%USERPROFILE%\.bun\bin`.
- Documentación oficial: [opencode.ai/docs](https://opencode.ai/docs/).

## Instalación manual con winget

```powershell
winget install --id Microsoft.VisualStudioCode --exact --source winget
winget install --id ZedIndustries.Zed --exact --source winget
winget install --id OpenJS.NodeJS.LTS --exact --source winget
winget install --id Oven-sh.Bun --exact --source winget
winget install --id Git.Git --exact --source winget
```

## Recursos y guías

- [Necesitas cambiar estas configuraciones de Visual Studio Code (YouTube)](https://www.youtube.com/watch?v=uyEUVgNMvGI)
- [Cómo configurar tu terminal para que sea asombrosa en Windows 11 (YouTube)](https://www.youtube.com/watch?v=6SGIFVJ5Izs)
- [Pi Roam](https://pi.dev/roam): nuevo proyecto de sesiones compartidas con agentes de IA; todavía sin versión para Windows, solo enlace.
- [DBDelve releases](https://github.com/ShayanAbbas1/dbdelve/releases): descarga el instalador para Windows desde GitHub.
