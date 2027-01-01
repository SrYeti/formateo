# 🎬 Configuración de VLC

Copia de mi configuración actual de VLC (`vlcrc`, VLC 3.0.24). Incluye filtros de vídeo y ajustes de calidad de audio.

## Cómo restaurarla

**Opción A — con el selector del repo:**

```powershell
.\scripts\install.ps1
```

Marca **VLC: restaurar mi configuración** (entrada n.º 5) y pulsa `Enter`. El script:

- copia `configs\vlc\vlcrc` a `%APPDATA%\vlc\vlcrc`;
- guarda el `vlcrc` anterior como `vlcrc.bak-AAAAMMDD-HHMMSS` en la misma carpeta.

**Opción B — a mano:**

1. Cierra VLC por completo.
2. Copia `configs\vlc\vlcrc` a `%APPDATA%\vlc\vlcrc`.
3. Abre VLC de nuevo.

> [!IMPORTANT]
> Restaura la configuración **con VLC cerrado**. Si VLC está abierto, al cerrarse sobrescribe el archivo con su configuración en memoria.

## Ajustes personalizados

Valores no predeterminados que lleva el `vlcrc` (el resto queda en sus valores por defecto):

| Clave | Valor | Área |
|---|---|---|
| `swscale-mode` | `8` | Escalado de vídeo (swscale) |
| `video-filter` | `gradfun` | Filtro de vídeo *gradfun* (suaviza degradados / reduce banding) |
| `avcodec-threads` | `2` | Hilos de decodificación de vídeo |
| `audio-resampler` | `any` | Usa el mejor remuestreador de audio disponible |
| `speex-resampler-quality` | `10` | Calidad máxima del remuestreador Speex |
| `src-converter-type` | `0` | Conversión de frecuencia de muestreo (libsamplerate) |
| `force-dolby-surround` | `1` | Forzar detección de Dolby Surround |
| `stereo-mode` | `5` | Modo de salida estéreo |
| `loop` | `1` | Repetir la lista en bucle |
| `qt-privacy-ask` | `0` | No preguntar por la política de red al iniciar |

El archivo es el `vlcrc` completo, así que VLC lo toma tal cual sin necesidad de editar nada más.
