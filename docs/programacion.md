# 💻 Programación

Herramientas y recursos de la carpeta **Programacion** de mis marcadores, con el comando de instalación de cada una.

## Herramientas

| Herramienta | Para qué sirve | Enlace | winget |
|---|---|---|---|
| Visual Studio Code | Editor de código ligero y extensible. | [code.visualstudio.com](https://code.visualstudio.com/) | `Microsoft.VisualStudioCode` |
| Node.js LTS | Entorno de ejecución de JavaScript (incluye npm). | [nodejs.org](https://nodejs.org/en) | `OpenJS.NodeJS.LTS` |
| Git | Control de versiones distribuido. | [git-scm.com](https://git-scm.com/downloads) | `Git.Git` |
| Oh My Posh | Prompt personalizable para PowerShell, bash y zsh. | [ohmyposh.dev](https://ohmyposh.dev/) | `JanDeDobbeleer.OhMyPosh` |
| DeepWiki | Documentación y chat con IA sobre repositorios de GitHub. | [deepwiki.org](https://deepwiki.org/) | — (web) |

## Instalación en un comando

```powershell
winget install --id Microsoft.VisualStudioCode --exact --source winget
winget install --id OpenJS.NodeJS.LTS --exact --source winget
winget install --id Git.Git --exact --source winget
winget install --id JanDeDobbeleer.OhMyPosh --exact --source winget
```

O con el script del repo:

```powershell
.\scripts\install.ps1 -Grupo Desarrollo
```

## Terminal bonita (Oh My Posh)

1. Instala **Oh My Posh** (winget) y una **Nerd Font** para que se vean los iconos: [ohmyposh.dev/docs/installation/fonts](https://ohmyposh.dev/docs/installation/fonts).
2. Configura la fuente en Windows Terminal (`Configuración` → `Perfiles` → `Apariencia` → `Fuente`).
3. Agrega esta línea a tu perfil de PowerShell (`notepad $PROFILE`, crea el archivo si no existe):

   ```powershell
   oh-my-posh init pwsh | Invoke-Expression
   ```

4. Reinicia la terminal. Temas y personalización: [ohmyposh.dev/docs/installation/customize](https://ohmyposh.dev/docs/installation/customize).

## Recursos y guías

- [Necesitas cambiar estas configuraciones de Visual Studio Code (YouTube)](https://www.youtube.com/watch?v=uyEUVgNMvGI)
- [DeepWiki](https://deepwiki.org/): útil para entender un repositorio desconocido antes de tocarlo.
- [Cómo configurar tu terminal para que sea asombrosa en Windows 11 (YouTube)](https://www.youtube.com/watch?v=6SGIFVJ5Izs)
