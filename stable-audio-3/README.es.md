[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · **Español** · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Volver a la colección de Colab](../README.es.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — De texto a música</h1>
  <p>Crea en segundos <b>música estéreo a 44,1 kHz</b> a partir de un texto (prompt) con <b>Stable Audio 3</b> de Stability AI — basta con la <b>GPU T4 gratuita de Colab</b>.</p>
  <p>
    <a href="https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb">
      <img src="https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white" alt="Open in Google Colab" />
    </a>
    <a href="https://youtu.be/GXMSZlWhkjk">
      <img src="https://img.shields.io/badge/YouTube-Video_guide-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="Video guide" />
    </a>
    <a href="https://huggingface.co/stabilityai/stable-audio-3-small-music">
      <img src="https://img.shields.io/badge/HuggingFace-Model_page-FFD21E?style=for-the-badge&logo=huggingface&logoColor=black" alt="Hugging Face model" />
    </a>
  </p>
</div>

> ℹ️ Las etiquetas y los mensajes del notebook están en turco. Esta página explica en español todos los pasos y ajustes.

---

## 📋 Resumen

Ejecuta el modelo **Stable Audio 3** de Stability AI en la **GPU gratuita** de Google Colab. Convierte en segundos el texto (prompt) que escribas en **música estéreo a 44,1 kHz**. No necesitas GPU en tu equipo.

| Característica | Valor |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **Salida** | 44.1 kHz stereo WAV / MP3 |
| **Duración** | Hasta 384 segundos |
| **Token** | Se necesita un token Read gratuito de Hugging Face (gated model) |
| **Hardware** | Basta con la GPU T4 gratuita de Colab |
| **Coste** | Gratis |

---

## 📺 Guía en vídeo

En este vídeo explico paso a paso cómo usar el notebook (en turco) 👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 Cómo ejecutarlo

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Los modelos Stable Audio 3 son **gated** (requieren permiso de acceso). Es gratis, pero hay que aceptar las condiciones:

1. **Acepta la licencia:** entra en https://huggingface.co/stabilityai/stable-audio-3-small-music y pulsa **"Agree and access repository"**.
2. **Crea un token:** crea en https://huggingface.co/settings/tokens un token con permiso **Read**. En Colab, haz clic en el **icono de la llave** (Secrets) a la izquierda, pégalo con el nombre `HF_TOKEN` y activa **Notebook access**.
3. Elige **Runtime > Change runtime type > T4 GPU** y ejecuta las celdas en orden.

> 💡 **Consejo:** para obtener buenos resultados, escribe el prompt en inglés. Patrón:
> `[género] + [instrumentos] + [ambiente] + [tempo/BPM] + [textura de la grabación]`
> Ejemplo: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 Solución de problemas

| Error | Solución |
|---|---|
| `401 / GatedRepoError` | Acepta la licencia en la página del modelo; el token debe tener permiso READ y acceso gated |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"` y después **Restart session** |
| `CUDA out of memory` | Baja `SECONDS` y `STEPS`; usa el modelo `small-music`; reinicia el runtime |
| `No module named 'stable_audio_tools'` | Vuelve a ejecutar la 2.ª celda y después Restart session |
| La salida está en silencio/vacía | Mantén `CFG` entre 6 y 8, pon `STEPS` >= 50 y escribe un prompt más rico |
| Aviso de flash-attn | Inofensivo; se usa PyTorch SDPA en su lugar |

---

## 📜 Licencia y uso comercial

El audio generado está sujeto a la **Stability AI Community License**. Es gratuita para uso personal y para organizaciones con ingresos anuales inferiores a 1 millón de dólares. Antes de usarlo en tus vídeos, comprueba la licencia para tu caso:
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

Los notebooks de este repositorio tienen **licencia MIT**: úsalos, distribúyelos y modifícalos como quieras.

---

*Derine Dalıyoruz: Yapay Zeka · Noticias y guías de IA cada viernes a las 19:00, hora de Turquía · ✉️ divingdeep.ai.tr@gmail.com*
