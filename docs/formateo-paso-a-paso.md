# 🧹 Guía de formateo paso a paso (Windows 11)

Guía práctica para formatear e instalar Windows desde cero sin perder nada importante. Está pensada para acompañar la lista de programas del [README](../README.md).

---

## 1. Antes de formatear

### Checklist de respaldo

- [ ] **Archivos importantes**: documentos, fotos, videos, proyectos de código, partidas guardadas, configuraciones de juegos.
- [ ] **Marcadores y contraseñas del navegador**: activa la sincronización de Chrome/Brave o exporta los favoritos a un HTML (`chrome://bookmarks` → menú → Exportar).
- [ ] **Licencias y cuentas**: clave de Windows, cuentas de juegos (Steam, Epic, Riot…), suscripciones. Si Windows vino preinstalado, la licencia digital suele quedar vinculada al equipo o a tu cuenta Microsoft.
- [ ] **WoW Forever**: backup de addons e interfaz con `.\scripts\backup-wow.ps1` (ver [docs/wow.md](wow.md)).
- [ ] **Perfiles de audio**: Astro A50 y Dolby Access ya están copiados en [`configs/audio`](../configs/audio/README.md).
- [ ] **Configuración de VLC**: copiada en [`configs/vlc`](../configs/vlc/README.md).
- [ ] **Drivers que podrías necesitar sin internet**: red Wi-Fi/Ethernet de la placa madre y GPU (guárdalos en el USB o en otra partición).
- [ ] **Lista de programas que realmente usas**: revisa el [README](../README.md) y quita lo que no uses.
- [ ] **Verifica que el equipo funciona** antes de borrar: guarda los datos en un disco externo o en la nube y, si puedes, desconecta discos secundarios durante la instalación.

> [!WARNING]
> Al formatear se borra todo lo que esté en la partición del sistema. Revisa dos veces qué discos tienes conectados.

---

## 2. Crear el USB booteable

Necesitas un pendrive de **8 GB o más** (se borra todo su contenido).

Usa la **Media Creation Tool** de Microsoft: descarga Windows 11 y crea el USB booteable en un solo paso.

- Descarga oficial: [microsoft.com/software-download/windows11](https://www.microsoft.com/software-download/windows11)
- Si prefieres trabajar con la ISO, también puedes descargarla desde esa misma página y crear el USB con la herramienta que prefieras.

---

## 3. Instalar Windows

1. Conecta el USB y enciende el PC. Abre el **menú de arranque** (normalmente `F12`, `F11`, `F8` o `Esc` según la placa madre) y elige el USB.
2. Selecciona idioma y **Instalar ahora**.
3. Si te pide clave, puedes usar **No tengo clave de producto** si tu licencia es digital y se reactivará después.
4. Elige la edición que corresponda a tu licencia (Home o Pro).
5. En **Tipo de instalación**, elige *Personalizada*.
6. Elimina las particiones del disco donde irá Windows y deja que el instalador las cree de nuevo. **No toques otros discos.**
7. Espera a que termine, el equipo se reiniciará varias veces y comenzará la configuración inicial (región, teclado, cuenta Microsoft o cuenta local).

> [!TIP]
> Si quieres crear una **cuenta local** sin conexión, desconecta el cable de red o pulsa `Shift + F10` en la configuración inicial para abrir una terminal y ejecutar `start ms-cxh:localonly` (disponible en versiones recientes de Windows 11).

---

## 4. Primer arranque y drivers

1. **Windows Update**: busca actualizaciones y reinicia hasta que no queden pendientes (suele requerir varias rondas).
2. **Drivers de GPU**:
   - NVIDIA → [NVIDIA App](https://www.nvidia.com/es-la/software/nvidia-app/) (reemplaza a GeForce Experience).
   - AMD → [AMD Software: Adrenalin](https://www.amd.com/en/support).
   - Intel → [Intel Driver & Support Assistant](https://www.intel.com/content/www/us/en/support/detect.html).
3. **Chipset / red / audio**: si algo no funciona bien, instala los drivers del fabricante de tu placa madre o del equipo.
4. Comprueba en **Administrador de dispositivos** que no queden dispositivos con signo de exclamación.
5. Ajustes recomendados: plan de energía de alto rendimiento, frecuencia de pantalla, HDR y escala.

---

## 5. Instalar programas y restaurar configuración

### Selector interactivo

Desde PowerShell, en la carpeta del repo:

```powershell
.\scripts\install.ps1          # abre el menú con casillas
.\scripts\install.ps1 -Lista   # ver la lista numerada
```

Marca solo lo que quieras y pulsa `Enter`. Opciones útiles dentro del selector:

- **VLC: restaurar mi configuración** → aplica tus filtros y ajustes de calidad de VLC.
- **Astro Command Center** + **Astro: restaurar perfiles A50** → instala la app y copia tus 5 perfiles `.astroeq`.
- **Dolby Access** → instala la app; tus perfiles Custom se sincronizan desde la nube (copia extra en `configs/audio/dolby/perfiles.json`).
- **Bun** + **opencode** → instala Bun y luego opencode con `bun install -g --trust @opencode/cli`.

### Después de instalar

- [ ] Navegador: inicia sesión para recuperar marcadores, extensiones y contraseñas.
- [ ] VLC: ciérralo y ábrelo de nuevo si restauraste su configuración.
- [ ] Discord + Vencord (si los usas).
- [ ] Launchers y juegos (Steam, Epic, Battle.net, LoL, Roblox…).
- [ ] **WoW Forever**: si vas a restaurar addons, hazlo con el juego cerrado (`.\scripts\backup-wow.ps1 -Restaurar <zip>`); CurseForge y Modrinth se instalan desde el selector.
- [ ] Copias de seguridad automáticas (Google Drive, OneDrive o disco externo).

---

## 6. Guías en video

- [Cómo configurar tu terminal para que sea asombrosa en Windows 11](https://www.youtube.com/watch?v=6SGIFVJ5Izs)
- [Linux / DNS](https://www.youtube.com/watch?v=kV8Hu54zhbA)

---

## 7. Checklist final

- [ ] Windows Update al día y drivers instalados.
- [ ] Programas instalados y funcionando.
- [ ] Navegador sincronizado y extensiones configuradas.
- [ ] Configuración restaurada: VLC, perfiles Astro A50, perfiles Dolby, addons y UI de WoW Forever.
- [ ] Activación de Windows correcta (con tu licencia legítima).
- [ ] Copias de seguridad activadas.
- [ ] Antivirus: Windows Defender es suficiente; evita suites gratuitas sospechosas.
- [ ] Punto de restauración del sistema creado (opcional, pero útil).
