# 🎧 Audio: Astro Command Center y Dolby Access

Copias de seguridad de los perfiles de mis dispositivos de audio, para restaurarlos después de formatear.

## Astro Command Center (ASTRO A50)

- **Qué es:** software oficial de ASTRO Gaming para configurar el headset A50 (ecualizador, micrófono, balance juego/chat).
- **Instalación:** Microsoft Store (`winget install --id 9PFZ8RFZG5X4 --exact --source msstore`) o la entrada **Astro Command Center** del selector.
- **Dónde guarda los perfiles:** en local, **no** en la nube:
  `%LOCALAPPDATA%\Packages\AstroGaming.AstroCommandCenter_9cg1kgznx2mv2\LocalState\ASTRO A50 New Wireless\`
- **Copia en este repo:** `configs/audio/astro/`

| Perfil | Archivo |
|---|---|
| A50 MOD KIT | `A50 MOD KIT.astroeq` |
| ASTRO | `ASTRO.astroeq` |
| MEDIA | `MEDIA.astroeq` |
| PRO | `PRO.astroeq` |
| STUDIO | `STUDIO.astroeq` |

Los `.astroeq` son texto plano (nombre + 5 bandas de ecualización). Si creas perfiles nuevos, respáldalos copiando su `.astroeq` a `configs/audio/astro/`.

### Restaurar

1. Instala **Astro Command Center** y ábrelo una vez para que cree la carpeta del dispositivo; luego ciérralo.
2. En el selector del repo marca **Astro: restaurar perfiles A50** y pulsa `Enter`.
   - O a mano: copia los `.astroeq` a la carpeta indicada arriba.
3. Abre Astro Command Center y selecciona tus perfiles.

El script guarda los perfiles actuales en `_backup_AAAAMMDD-HHMMSS` antes de sobrescribir.

## Dolby Access

- **Qué es:** app de Dolby para Dolby Atmos (auriculares/altavoces) y ecualizador personalizado (Custom 1, Custom 2, Custom 3).
- **Instalación:** Microsoft Store (`winget install --id 9N0866FS04W8 --exact --source msstore`) o la entrada **Dolby Access** del selector. La app es gratuita; Dolby Atmos para auriculares puede requerir licencia/compra dentro de la app.
- **Dónde guarda los perfiles:** `%LOCALAPPDATA%\Packages\DolbyLaboratories.DolbyAccess_rz1tebttyb220\Settings\settings.dat` (base binaria de ajustes de la app).
- **¿Nube?** Sí: el `settings.dat` tiene `HasSyncedProfile = true`, así que Dolby Access guarda tu perfil en tu cuenta. Al reinstalar e iniciar sesión con la misma cuenta debería recuperarlo.
- **Copia en este repo:** [`perfiles.json`](dolby/perfiles.json) con los valores de los perfiles Custom (ganancias de 10 bandas, ganancias DAP de 20 bandas y flags de surround) extraídos de `settings.dat`, por si no se restauran desde la nube. Hay dos conjuntos porque la app guarda los perfiles por dispositivo de salida: Custom 1 y Custom 2 coinciden; Custom 3 varía ligeramente (y el surround virtual está activo en uno de los conjuntos).

### Restaurar

1. Instala **Dolby Access** e inicia sesión con tu cuenta.
2. Si los perfiles Custom no aparecen solos, vuelve a introducir los valores de `perfiles.json` en la app (Custom 1, Custom 2, Custom 3).
