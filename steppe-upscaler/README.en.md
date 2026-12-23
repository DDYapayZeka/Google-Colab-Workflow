[Türkçe](README.md) · **English** · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Back to the full Colab collection](../README.en.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — 2x / 4x Image & Video Upscaler</h1>
  <p><b>Generative latent upscaling in a single step:</b> 2x/4x for images, 2x resolution + 2x FPS for videos — on the <b>free Colab T4 GPU</b>, with no ComfyUI/Drive/token.</p>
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

> ℹ️ The notebook's own labels and messages are in Turkish. This page explains every step and setting in English.

---

## 📋 Overview

Unlike classic pixel upscalers, **[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** is a family of small and very fast generative models that work directly in **VAE latent space**. It recreates lost fine texture (hair, eyes, fabric, text, leaves etc.) in **a single step**, with no second diffusion/hires-fix pass and no prompt.

| Feature | Value |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **Image upscale** | 2x or 4x (chained 2x → 2x), lossless PNG + before/after comparison |
| **Video upscale** | 2x resolution and/or 2x FPS (frame interpolation), original audio is kept |
| **Models used** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | None needed — upload from and download to your computer directly |
| **Hardware** | The free Google Colab **T4 GPU** is enough (much faster on L4 / A100 with native BF16) |
| **Cost** | Free |

---

## 🚀 How to run it

1. Click the **Google Colab - Run** button above.
2. In the top menu choose **Runtime → Change runtime type → T4 GPU** and press **Save**.
3. Run the cells in order:
   - **Step 1 (setup):** run once per session (~1–2 min). Automatically selects stable `float32` on T4 and `bfloat16` on L4/A100.
   - **Step 2 (single image):** press Play ▶ and choose a PNG/JPG/WEBP from your computer → the 2x or 4x PNG downloads automatically.
   - **Step 3 (video):** choose an MP4/MOV/WEBM from your computer → you get an MP4 with 2x resolution + 2x FPS and the original audio.
   - **Step 4 (bonus, batch images):** choose several images from your computer and download them as one ZIP.

---

## ⚙️ Parameter guide

### Image parameters
| Parameter | What does it do? | Recommended value |
|---|---|---|
| `yukleme_yontemi` | Choose a new file from your computer, select `Son Yuklenen Gorseli Tekrar Kullan` (reuse the last uploaded image) to try other settings on the same image, or enter a path from the left panel. | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | How many times to enlarge the image (`4x` applies 2x Steppe twice in a row). | `2x` or `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** gives the best quality in fine detail (faces, text, texture). | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` is the main, highest-quality model; `20M` is 10× smaller and very fast (for large jobs such as 4K→8K). | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | Target sharpness/texture (`0.0` soft → `1.0` very sharp, `-1.0` automatic). | `0.90` or `-1.0` |
| `guidance` | Guidance strength (`1.0` safe default; `1.5–2.0` more visible texture). | `1.0` |
| `maks_giris_boyutu` | Prevents running out of VRAM at 4x with very large photos (`0` = unlimited). | `1280` |

### Video parameters
| Parameter | What does it do? | Recommended value |
|---|---|---|
| `cozunurluk_2x` | Doubles the width and height (e.g. `480×832 → 960×1664`). | On (`True`) |
| `fps_2x` | Doubles the FPS (e.g. `16 FPS → 32 FPS`). | On (`True`) |
| `temporal_window` | Splits long videos into time windows to keep VRAM use constant (`8–16` is ideal). | `12` |
| `maks_kare_sayisi` | Memory/time protection on the free T4 (`81 kare ≈ 5 sn @ 16fps`, i.e. 81 frames ≈ 5 s; `0` for all frames). | `81` |
| `maks_giris_kenari` | Limit for the long edge of the input video (for speed on T4). | `832` |
| `sesi_koru` | If the original video has sound, adds it to the output MP4 automatically with FFmpeg. | On (`True`) |

---

## 🔧 Troubleshooting

| Error / situation | Solution |
|---|---|
| `GPU algılanamadı` | Choose `Runtime > Change runtime type > T4 GPU` in the top menu. |
| `CUDA out of memory` (image) | Set `maks_giris_boyutu` to `1024` or `768`, or choose `2x`. |
| `CUDA out of memory` (video) | Set `maks_kare_sayisi` to `49`–`65` and `maks_giris_kenari` to `640`. |
| Image is too sharp / artificial | Set `keskinlik_hff` between `0.75–0.85`, or `-1.0` (automatic). |
| Phone photo came out sideways | The notebook corrects `EXIF` rotation automatically; if it still happens, save the photo as PNG and upload that. |

---

## 📜 Licence and sources

- **Steppe code & weights:** MIT License — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **VAEs used:** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) and Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Colab notebook:** MIT License — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · AI news and guides every Friday at 19:00 Türkiye time · ✉️ divingdeep.ai.tr@gmail.com*
