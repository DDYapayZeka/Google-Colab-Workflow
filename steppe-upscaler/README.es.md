[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · **Español** · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Volver a la colección de Colab](../README.es.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — Escalador 2x / 4x de imagen y vídeo</h1>
  <p><b>Escalado latente generativo en un solo paso:</b> 2x/4x en imágenes, 2x resolución + 2x FPS en vídeos — con la <b>GPU T4 gratuita de Colab</b>, sin ComfyUI/Drive/token.</p>
  <p>
    <a href="https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb">
      <img src="https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white" alt="Open in Google Colab" />
    </a>
    <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka?sub_confirmation=1">
      <img src="https://img.shields.io/badge/YouTube-Subscribe-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="Subscribe on YouTube" />
    </a>
    <a href="https://github.com/tensorforger/ComfyUI-Steppe">
      <img src="https://img.shields.io/badge/Source-ComfyUI--Steppe-181717?style=for-the-badge&logo=github&logoColor=white" alt="Source repo" />
    </a>
  </p>
</div>

[![Steppe AI 4x upscale comparison: Bicubic vs Steppe](https://raw.githubusercontent.com/tensorforger/tensorforger/main/assets/steppe_flux2/flux2_compare_cat.jpg)](https://raw.githubusercontent.com/tensorforger/tensorforger/main/assets/steppe_flux2/flux2_compare_cat.png)

> ℹ️ Las etiquetas y los mensajes del notebook están en turco. Esta página explica en español todos los pasos y ajustes.

---

## 📋 Resumen

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** es una familia de modelos generativos pequeños y muy rápidos que, a diferencia de los escaladores de píxeles clásicos, trabajan directamente en el **espacio latente del VAE**. Recrea en **un solo paso** las texturas finas perdidas (pelo, ojos, tela, texto, hojas, etc.), sin una segunda pasada de difusión/hires-fix y sin prompt.

| Característica | Valor |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **Escalado de imagen** | 2x o 4x (encadenado 2x → 2x), PNG sin pérdida + comparación antes/después |
| **Escalado de vídeo** | 2x resolución y/o 2x FPS (fotogramas intermedios), se conserva el audio original |
| **Modelos utilizados** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | No hace falta ninguno: subes y descargas directamente desde tu equipo |
| **Hardware** | Basta con la **T4 GPU** gratuita de Google Colab (mucho más rápido en L4 / A100 con BF16 nativo) |
| **Coste** | Gratis |

---

## 🚀 Cómo ejecutarlo

1. Haz clic arriba en el botón **Google Colab - Run**.
2. En el menú superior elige **Runtime → Change runtime type → T4 GPU** y pulsa **Save**.
3. Ejecuta las celdas en orden:
   - **Paso 1 (instalación):** se ejecuta 1 vez por sesión (~1–2 min). Elige automáticamente `float32` estable en T4 y `bfloat16` en L4/A100.
   - **Paso 2 (una imagen):** pulsa Play ▶ y elige un PNG/JPG/WEBP de tu equipo → el PNG ampliado 2x o 4x se descarga automáticamente.
   - **Paso 3 (vídeo):** elige un MP4/MOV/WEBM de tu equipo → obtienes un MP4 con 2x resolución + 2x FPS y el audio original.
   - **Paso 4 (extra, varias imágenes):** elige varias imágenes de tu equipo y descárgalas en un único ZIP.

---

## ⚙️ Guía de parámetros

### Parámetros de imagen
| Parámetro | ¿Para qué sirve? | Valor recomendado |
|---|---|---|
| `yukleme_yontemi` | Elige un archivo nuevo de tu equipo, selecciona `Son Yuklenen Gorseli Tekrar Kullan` (reutilizar la última imagen) para probar ajustes con la misma imagen o escribe una ruta del panel izquierdo. | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | Cuántas veces se amplía la imagen (`4x` aplica dos veces seguidas Steppe 2x). | `2x` o `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** ofrece la mejor calidad en detalles finos (caras, texto, textura). | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` es el modelo principal de mayor calidad; `20M` es 10× más pequeño y muy rápido (para trabajos grandes como 4K→8K). | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | Nitidez/textura deseada (`0.0` suave → `1.0` muy nítido, `-1.0` automático). | `0.90` o `-1.0` |
| `guidance` | Fuerza de guía (`1.0` valor seguro; `1.5–2.0` textura más marcada). | `1.0` |
| `maks_giris_boyutu` | Evita que se agote la VRAM en 4x con fotos muy grandes (`0` = sin límite). | `1280` |

### Parámetros de vídeo
| Parámetro | ¿Para qué sirve? | Valor recomendado |
|---|---|---|
| `cozunurluk_2x` | Duplica el ancho y el alto (p. ej., `480×832 → 960×1664`). | Activado (`True`) |
| `fps_2x` | Duplica los FPS (p. ej., `16 FPS → 32 FPS`). | Activado (`True`) |
| `temporal_window` | Divide los vídeos largos en ventanas de tiempo para mantener estable el uso de VRAM (`8–16` es lo ideal). | `12` |
| `maks_kare_sayisi` | Protección de memoria/tiempo en la T4 gratuita (`81 kare ≈ 5 sn @ 16fps`, es decir, 81 fotogramas ≈ 5 s; `0` para todos). | `81` |
| `maks_giris_kenari` | Límite del lado largo del vídeo de entrada (para ganar velocidad en T4). | `832` |
| `sesi_koru` | Si el vídeo original tiene audio, lo añade automáticamente al MP4 con FFmpeg. | Activado (`True`) |

---

## 🔧 Solución de problemas

| Error / situación | Solución |
|---|---|
| `GPU algılanamadı` | En el menú superior elige `Runtime > Change runtime type > T4 GPU`. |
| `CUDA out of memory` (imagen) | Pon `maks_giris_boyutu` en `1024` o `768`, o elige `2x`. |
| `CUDA out of memory` (vídeo) | Pon `maks_kare_sayisi` en `49`–`65` y `maks_giris_kenari` en `640`. |
| Imagen demasiado nítida / artificial | Pon `keskinlik_hff` entre `0.75–0.85` o en `-1.0` (automático). |
| La foto del móvil salió girada | El notebook corrige la orientación `EXIF` automáticamente; si aun así ocurre, guarda la foto como PNG y súbela. |

---

## 📜 Licencia y fuentes

- **Código y pesos de Steppe:** licencia MIT — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **VAE utilizados:** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) y Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Notebook de Colab:** licencia MIT — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · Noticias y guías de IA cada viernes a las 19:00, hora de Turquía · ✉️ divingdeep.ai.tr@gmail.com*
