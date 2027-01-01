# 🧹 Guía de formateo paso a paso (Windows 11)

Guía práctica para formatear e instalar Windows desde cero sin perder nada importante. Está pensada para acompañar la lista de programas del [README](../README.md).

---

## 1. Antes de formatear

### Checklist de respaldo

- [ ] **Archivos importantes**: documentos, fotos, videos, proyectos de código, partidas guardadas, configuraciones de juegos.
- [ ] **Marcadores y contraseñas del navegador**: activa la sincronización de Chrome/Brave o exporta los favoritos a un HTML (`chrome://bookmarks` → menú → Exportar).
- [ ] **Licencias y cuentas**: clave de Windows, cuentas de juegos (Steam, Epic, Riot…), suscripciones. Si Windows vino preinstalado, la licencia digital suele quedar vinculada al equipo o a tu cuenta Microsoft.
- [ ] **Drivers que podrías necesitar sin internet**: red Wi-Fi/Ethernet de la placa madre y GPU (guárdalos en el USB o en otra partición).
- [ ] **Lista de programas que realmente usas**: revisa el [README](../README.md) y quita lo que no uses.
- [ ] **Verifica que el equipo funciona** antes de borrar: guarda los datos en un disco externo o en la nube y, si puedes, desconecta discos secundarios durante la instalación.

> [!WARNING]
> Al formatear se borra todo lo que esté en la partición del sistema. Revisa dos veces qué discos tienes conectados.

---

## 2. Crear el USB booteable

Necesitas un pendrive de **8 GB o más** (se borra todo su contenido).

| Opción | Cuándo usarla | Enlace |
|---|---|---|
| **Media Creation Tool** de Microsoft | Lo más simple y oficial: descarga Windows 11 y crea el USB en un solo paso. | [microsoft.com/software-download/windows11](https://www.microsoft.com/software-download/windows11) |
| **ISO + Rufus** | Si prefieres descargar la ISO aparte, crear el USB desde otro equipo o personalizar la instalación. | [rufus.ie](https://rufus.ie/) |

Pasos con Rufus:

1. Descarga la ISO desde la página oficial de Microsoft.
2. Abre Rufus, selecciona el pendrive y la ISO.
3. Inicia el proceso y espera a que termine.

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

## 5. Instalar programas

### Opción automática

Desde PowerShell, en la carpeta del repo:

```powershell
.\scripts\install.ps1                 # menú interactivo
.\scripts\install.ps1 -Grupo Todo      # instala todo
```

### Opción manual

Instala lo que necesites desde las tablas del [README](../README.md). Recuerda que **NVIDIA App** no está en winget y se descarga desde su web.

Después configura:

- [ ] Navegador: inicia sesión para recuperar marcadores, extensiones y contraseñas.
- [ ] Terminal: [guía de Oh My Posh](programacion.md#terminal-bonita-oh-my-posh).
- [ ] Discord + Vencord (si los usas).
- [ ] Launchers y juegos (Steam, Epic, Battle.net, LoL, Roblox…).
- [ ] Copias de seguridad automáticas (OneDrive, Google Drive o disco externo).

---

## 6. Guías en video

- [Cómo configurar tu terminal para que sea asombrosa en Windows 11](https://www.youtube.com/watch?v=6SGIFVJ5Izs)
- [Linux / DNS](https://www.youtube.com/watch?v=kV8Hu54zhbA)

---

## 7. Checklist final

- [ ] Windows Update al día y drivers instalados.
- [ ] Programas instalados y funcionando.
- [ ] Navegador sincronizado y extensiones configuradas.
- [ ] Activación de Windows correcta (con tu licencia legítima).
- [ ] Copias de seguridad activadas.
- [ ] Antivirus: Windows Defender es suficiente; evita suites gratuitas sospechosas.
- [ ] Punto de restauración del sistema creado (opcional, pero útil).
