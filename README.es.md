[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · **Español** · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>Flujos de trabajo de IA sin censura, de código abierto y gratuitos</b> — una colección de notebooks listos para usar en las GPU gratuitas de Google Colab, para quienes no tienen una GPU potente.</p>
  <p>
    <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka?sub_confirmation=1">
      <img src="https://img.shields.io/badge/YouTube-Derine%20Dal%C4%B1yoruz%3A%20Yapay%20Zeka-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="Subscribe on YouTube" />
    </a>
    <a href="https://github.com/DDYapayZeka">
      <img src="https://img.shields.io/badge/GitHub-DDYapayZeka-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub" />
    </a>
    <img src="https://img.shields.io/badge/Cost-Free_(Colab_T4)-2ea44f?style=for-the-badge" alt="Free T4 GPU" />
  </p>
</div>

> La colección oficial de Google Colab del canal **Derine Dalıyoruz: Yapay Zeka**. Cada herramienta tiene **su propia carpeta y una guía detallada**; lee primero su página o ábrela en Colab con un clic desde la tabla de abajo.

> ℹ️ Las etiquetas y los mensajes del notebook están en turco. Esta página explica en español todos los pasos y ajustes.

---

## 📚 Catálogo de Colab

| Herramienta | Categoría | ¿Qué hace? | Token / requisitos | Página | Abrir en Colab |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | Imagen y vídeo | **Ampliación de imágenes 2x / 4x** y **escalado de vídeo con 2x resolución + 2x FPS** en un solo paso (FLUX.2 & Wan 2.1 VAE) | Sin token / Drive (T4 GPU) | [📖 Detalles](steppe-upscaler/README.es.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | Música / audio | Crea **música estéreo a 44,1 kHz** a partir de texto con **Stable Audio 3** de Stability AI ([📺 Vídeo](https://youtu.be/GXMSZlWhkjk)) | Token HF gratuito (T4 GPU) | [📖 Detalles](stable-audio-3/README.es.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 ¿Es tu primera vez? (¿Dónde hago clic?)

Si nunca has usado Google Colab ni GitHub, no te preocupes: puedes hacerlo funcionar en **4 pasos sencillos** sin instalar ningún programa:

1. **Abre Colab:** en la tabla de arriba, haz clic en el botón naranja **`Colab | Open`** a la derecha de la herramienta que quieras *(si antes quieres leer los detalles, pulsa **`📖 Detalles`**)*.
2. **Inicia sesión con tu cuenta de Google:** entra con tu cuenta de Gmail arriba a la derecha en la página de Google Colab *(es totalmente gratis)*.
3. **Activa la GPU gratuita (tarjeta gráfica):** sigue esta ruta en el menú superior de Colab:
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **Pulsa los botones `▶` (Play) en orden:** haz clic de arriba abajo en los botones **`▶`** a la izquierda de cada paso (`Adım 1` = Paso 1, `Adım 2` = Paso 2...).
   - Si la primera vez aparece la ventana *"Warning: This notebook was not authored by Google"*, pulsa **`Run anyway`**.
   - La primera celda (instalación) tarda 1–2 minutos; al terminar, el icono giratorio se convierte en una marca verde (✅) y puedes pasar al siguiente paso.

> 💡 **Consejo rápido:** cuando termines, cierra la sesión con **`Runtime → Disconnect and delete runtime`** para no gastar tu cuota de GPU gratuita.

---

## 🗂️ Estructura de carpetas

Cada herramienta se guarda de forma independiente en su propia carpeta:

```text
Google-Colab-Workflow/
├── README.md                              ← Esta página de catálogo
├── steppe-upscaler/
│   ├── README.md                          ← Página de Steppe AI y guía de parámetros
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Notebook de Colab de Steppe AI
└── stable-audio-3/
    ├── README.md                          ← Página de Stable Audio 3, vídeo e instalación
    └── Stable_Audio_3_DD_YZ.ipynb         ← Notebook de Colab de Stable Audio 3
```

> ℹ️ *Nota: el archivo `Stable_Audio_3_DD_YZ.ipynb` de la carpeta principal se conserva para que siga funcionando el enlace directo a Colab de una descripción anterior de YouTube.*

---

## 📜 Licencia

Los notebooks de este repositorio (código de unión) tienen **licencia MIT**: puedes usarlos, compartirlos y mejorarlos libremente. La licencia de cada modelo se indica en la página `README.md` de su carpeta.

---

## 📬 Contacto y comunidad

- 📺 **YouTube:** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(noticias y guías de IA cada viernes a las 19:00, hora de Turquía)*
- 💬 Si te atascas, deja un comentario en el vídeo o abre un **Issue** en este repositorio.
- ✉️ **Correo electrónico:** divingdeep.ai.tr@gmail.com
