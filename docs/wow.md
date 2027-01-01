# 🐉 WoW Forever: backup de addons e interfaz

Guía para guardar **para siempre** los addons y la interfaz de **World of Warcraft: Forever** (`_forever_`) y poder restaurarlos después de formatear.

## Qué hay que guardar

En `C:\Program Files (x86)\World of Warcraft\_forever_\`:

| Carpeta | Qué contiene | Por qué importa |
|---|---|---|
| `Interface\AddOns` | Los addons instalados (en mi caso 111 carpetas, ~918 MB) | Sin esto tendrías que volver a descargarlos uno por uno |
| `WTF` | Keybinds, macros, ajustes de la interfaz, perfiles por personaje y `SavedVariables` de cada addon (~116 MB) | Es tu configuración real: sin esto los addons vuelven "de fábrica" |

`Cache`, `Logs`, `Screenshots`, etc. no hacen falta para restaurar la interfaz.

## Opción 1 (recomendada): script del repo

[`scripts/backup-wow.ps1`](../scripts/backup-wow.ps1) empaqueta `Interface\AddOns` + `WTF` en un ZIP con fecha, añade un manifiesto con la lista de addons y versiones, y lo guarda en tu carpeta de respaldos. Por defecto usa `G:\Mi unidad\backup\WoW` (Google Drive); si no existe, `OneDrive\Backups\WoW` o `Documentos\WoW-Backups`.

```powershell
# Crear backup de WoW Forever (cierra WoW antes)
.\scripts\backup-wow.ps1

# Otra edicion (retail, anniversary...) o ruta distinta
.\scripts\backup-wow.ps1 -Edicion _anniversary_
.\scripts\backup-wow.ps1 -Destino D:\Backups\WoW

# Simular sin crear nada
.\scripts\backup-wow.ps1 -WhatIf

# Restaurar un ZIP (lo actual se guarda como AddOns_bak_... / WTF_bak_...)
.\scripts\backup-wow.ps1 -Restaurar "G:\Mi unidad\backup\WoW\WoW_forever_2027-01-01_1530.zip"
```

- **Cierra WoW antes**: el `WTF` se escribe al cerrar sesión; con el juego abierto el backup puede quedar incompleto (el script se niega salvo que uses `-Forzar`).
- El ZIP se llama `WoW_forever_AAAA-MM-DD_HHMM.zip` y lleva dentro `Interface/AddOns/...`, `WTF/...` y `_manifest_addons.txt`.
- También deja un `.manifest.txt` junto al ZIP para ver la lista de addons sin abrirlo.
- Funciona con cualquier edición (`-Edicion _retail_`, `_anniversary_`, `_classic_`…).
- Al restaurar, el script renombra tus `AddOns` y `WTF` actuales a `AddOns_bak_<fecha>` / `WTF_bak_<fecha>` antes de poner los del ZIP; si algo sale mal, no pierdes lo que tenías.

## Opción 2: a mano

1. Cierra WoW y CurseForge.
2. Entra en `C:\Program Files (x86)\World of Warcraft\_forever_\`.
3. Copia las carpetas `Interface\AddOns` y `WTF` a un lugar seguro (Google Drive, disco externo…) o comprímelas en un ZIP.
4. Para restaurar: con el juego cerrado, pega ambas carpetas dentro de `_forever_` sobrescribiendo lo que haya.

## ¿Y CurseForge?

La app de **[CurseForge](https://www.curseforge.com/)** detecta tu instancia `_forever_` y gestiona los addons, pero **no hace un backup completo de tu interfaz**:

- **Sync Profile**: sincroniza la *instalación de addons* entre equipos usando tu cuenta de CurseForge. Sirve para reinstalar la misma lista de addons en otro PC, pero no es un backup de tus `SavedVariables`, keybinds ni perfiles (eso vive en `WTF`).
- La propia [FAQ de CurseForge](https://support.curseforge.com/support/solutions/articles/9000198422-world-of-warcraft-addons-faq-and-troubleshooting) dice que, para reinstalar WoW, hay dos formas de salvar los addons: crear un **Sync Profile** o **hacer backup de las carpetas `AddOns` y `WTF`**.
- Conclusión: usa CurseForge Sync para reinstalar addons cómodamente, pero guarda tu **ZIP** (opción 1) como respaldo real y completo.

## Addons in-game para exportar ajustes

Complementos útiles si quieres una copia extra de la configuración en texto (para pegar en notas o pasar a otra cuenta):

- **MySetup**: guarda, restaura y transfiere ajustes de addons, keybinds, macros, barras y Edit Mode.
- **Forever - Save My Config**: exporta e importa tu configuración completa como texto y hace snapshots automáticos.
- **ProfileManager** / **AddonProfiles**: perfiles y exportación de ajustes por addon.

No sustituyen al backup de `Interface\AddOns` + `WTF`: son un complemento.

## Para que dure "para siempre"

- Sigue la regla **3-2-1**: el ZIP en la nube (Google Drive), una copia en tu PC y otra en un disco externo o pendrive.
- Repite el backup después de cambios grandes de UI (nuevos addons, ajustes de ElvUI/WeakAuras, etc.).
- No borres los ZIP antiguos: cuestan poco y te permiten volver a una configuración que funcionaba.
- Los addons son código de terceros y el `WTF` incluye nombres de cuenta y personajes: **no los subas a este repo público**. Aquí solo van la guía y el script.

## Enlaces

- [CurseForge](https://www.curseforge.com/) — gestor de addons para WoW Forever.
- [CurseForge: WoW Addons FAQ and Troubleshooting](https://support.curseforge.com/support/solutions/articles/9000198422-world-of-warcraft-addons-faq-and-troubleshooting)
- [RXP Decryption Tool (RXPFree)](https://inariaa.github.io/rxp_decrypter/) — herramienta para generar cadenas de guías de RXP para WoW Forever; todo se procesa en tu navegador.
