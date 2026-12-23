[Türkçe](README.md) · **English** · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>Uncensored, open source and free AI workflows</b> — a collection of ready-made notebooks that run on Google Colab's free GPUs, for anyone without a powerful GPU of their own.</p>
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

> The official Google Colab collection of the **Derine Dalıyoruz: Yapay Zeka** channel. Every tool has **its own folder and a detailed guide**; read the tool's page first, or open it in Colab with one click from the table below.

> ℹ️ The notebook's own labels and messages are in Turkish. This page explains every step and setting in English.

---

## 📚 Colab catalogue

| Tool | Category | What does it do? | Token / requirements | Tool page | Open in Colab |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | Image & video | **2x / 4x image upscaling** and **2x resolution + 2x FPS video upscaling** in a single step (FLUX.2 & Wan 2.1 VAE) | No token / Drive needed (T4 GPU) | [📖 Details](steppe-upscaler/README.en.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | Music / audio | Creates **44.1 kHz stereo music** from text with Stability AI's **Stable Audio 3** ([📺 Video](https://youtu.be/GXMSZlWhkjk)) | Free HF token (T4 GPU) | [📖 Details](stable-audio-3/README.en.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 First time here? (Where do I click?)

Never used Google Colab or GitHub before? No problem. You can run everything in **4 simple steps** without installing any program:

1. **Open Colab:** click the orange **`Colab | Open`** button to the right of the tool you want in the table above *(to read about it first, click **`📖 Details`**)*.
2. **Sign in with your Google account:** sign in with your Gmail account at the top right of the Google Colab page *(completely free)*.
3. **Turn on the free GPU (graphics card):** follow this path in Colab's top menu:
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **Press the `▶` (Play) buttons in order:** click the **`▶`** buttons to the left of the steps (`Adım 1` = Step 1, `Adım 2` = Step 2...) from top to bottom.
   - If a *"Warning: This notebook was not authored by Google"* window appears on first run, click **`Run anyway`**.
   - The first cell (setup) takes 1–2 minutes; when it is done, the spinning icon turns into a green tick (✅) and you can go on to the next step.

> 💡 **Quick tip:** when you are finished, close the session with **`Runtime → Disconnect and delete runtime`** so you do not waste your free GPU quota.

---

## 🗂️ Folder structure

Each tool is kept independently in its own folder:

```text
Google-Colab-Workflow/
├── README.md                              ← This catalogue page
├── steppe-upscaler/
│   ├── README.md                          ← Steppe AI page and parameter guide
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Steppe AI Colab notebook
└── stable-audio-3/
    ├── README.md                          ← Stable Audio 3 page, video and setup
    └── Stable_Audio_3_DD_YZ.ipynb         ← Stable Audio 3 Colab notebook
```

> ℹ️ *Note: the `Stable_Audio_3_DD_YZ.ipynb` file in the root folder is kept so that the direct Colab link in an earlier YouTube description keeps working.*

---

## 📜 Licence

The notebooks in this repository (glue code) are **MIT licensed**: use, share and improve them as you like. The licence of each model is given on the `README.md` page in its folder.

---

## 📬 Contact and community

- 📺 **YouTube:** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(AI news and guides every Friday at 19:00 Türkiye time)*
- 💬 If you get stuck, leave a comment under the video or open an **Issue** in this repository.
- ✉️ **Email:** divingdeep.ai.tr@gmail.com
