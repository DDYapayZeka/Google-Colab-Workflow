[Türkçe](README.md) · **English** · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Back to the full Colab collection](../README.en.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — Text to Music</h1>
  <p>Create <b>44.1 kHz stereo music</b> from a text prompt in seconds with Stability AI's <b>Stable Audio 3</b> — the <b>free Colab T4 GPU</b> is enough.</p>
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

> ℹ️ The notebook's own labels and messages are in Turkish. This page explains every step and setting in English.

---

## 📋 Overview

Runs Stability AI's **Stable Audio 3** model on Google Colab's **free GPU**. It turns the text (prompt) you write into **44.1 kHz stereo music** in seconds. You do not need a GPU of your own.

| Feature | Value |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **Output** | 44.1 kHz stereo WAV / MP3 |
| **Length** | Up to 384 seconds |
| **Token** | Free Hugging Face read token required (gated model) |
| **Hardware** | The free Colab T4 GPU is enough |
| **Cost** | Free |

---

## 📺 Video guide

I explain how to use this notebook step by step in this video (in Turkish) 👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 How to run it

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Stable Audio 3 models are **gated** (access permission required). It is free, but you have to accept the terms:

1. **Accept the licence:** go to https://huggingface.co/stabilityai/stable-audio-3-small-music and click **"Agree and access repository"**.
2. **Create a token:** create a token with **Read** permission at https://huggingface.co/settings/tokens. In Colab, click the **key icon** (Secrets) on the left, paste it under the name `HF_TOKEN` and turn on **Notebook access**.
3. Choose **Runtime > Change runtime type > T4 GPU** and run the cells in order.

> 💡 **Tip:** write the prompt in English for good results. Pattern:
> `[genre] + [instruments] + [mood] + [tempo/BPM] + [recording texture]`
> Example: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 Troubleshooting

| Error | Solution |
|---|---|
| `401 / GatedRepoError` | Accept the licence on the model page; the token needs READ and gated access |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"`, then **Restart session** |
| `CUDA out of memory` | Lower `SECONDS` and `STEPS`; use the `small-music` model; restart the runtime |
| `No module named 'stable_audio_tools'` | Run the 2nd cell again, then Restart session |
| Output is silent/empty | Keep `CFG` between 6 and 8, set `STEPS` >= 50, write a richer prompt |
| flash-attn warning | Harmless; it falls back to PyTorch SDPA |

---

## 📜 Licence and commercial use

The generated audio is covered by the **Stability AI Community License**. It is free for personal use and for organisations with annual revenue below 1 million dollars. Check the licence for your own situation before using it in your videos:
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

The notebooks in this repository are **MIT licensed**: use, distribute and modify them as you like.

---

*Derine Dalıyoruz: Yapay Zeka · AI news and guides every Friday at 19:00 Türkiye time · ✉️ divingdeep.ai.tr@gmail.com*
