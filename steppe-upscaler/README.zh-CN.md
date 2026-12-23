[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · **简体中文** · [繁體中文](README.zh-TW.md)

[← 返回 Colab 合集](../README.zh-CN.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — 2x / 4x 图像和视频放大工具</h1>
  <p><b>一步完成的生成式潜空间放大：</b>图像放大 2x/4x，视频 2x 分辨率 + 2x FPS — 使用<b>免费的 Colab T4 GPU</b>，无需 ComfyUI/Drive/Token。</p>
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

> ℹ️ notebook 内的标签和提示信息为土耳其语。本页用中文说明全部步骤和设置。

---

## 📋 概览

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** 是一系列小巧而快速的生成模型。与传统的像素放大工具不同，它直接在 **VAE 潜空间**中工作。无需第二次扩散/hires-fix，也无需编写 prompt，即可在**一步之内**重新生成丢失的细微纹理（头发、眼睛、布料、文字、树叶等）。

| 项目 | 内容 |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **图像放大** | 2x 或 4x（串联 2x → 2x），无损 PNG + 前后对比 |
| **视频放大** | 2x 分辨率和/或 2x FPS（生成中间帧），保留原始声音 |
| **使用的模型** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | 都不需要 — 直接从您的电脑上传和下载 |
| **硬件** | 免费的 Google Colab **T4 GPU** 即可（在 L4 / A100 上使用原生 BF16 会快得多） |
| **费用** | 免费 |

---

## 🚀 如何运行？

1. 点击上方的 **Google Colab - Run** 按钮。
2. 在顶部菜单中选择 **Runtime → Change runtime type → T4 GPU**，然后点击 **Save**。
3. 按顺序运行单元格：
   - **第 1 步（安装）：** 每个会话运行 1 次（约 1–2 分钟）。在 T4 上自动选择稳定的 `float32`，在 L4/A100 上选择 `bfloat16`。
   - **第 2 步（单张图像）：** 点击播放 ▶，从电脑中选择 PNG/JPG/WEBP → 放大 2x 或 4x 的 PNG 会自动下载。
   - **第 3 步（视频）：** 从电脑中选择 MP4/MOV/WEBM → 得到 2x 分辨率 + 2x FPS 并保留声音的 MP4。
   - **第 4 步（附加功能，批量图像）：** 从电脑中选择多张图像，并以一个 ZIP 文件下载。

---

## ⚙️ 参数指南

### 图像参数
| 参数 | 作用 | 推荐值 |
|---|---|---|
| `yukleme_yontemi` | 从电脑中选择新文件；想在同一图像上尝试不同设置时，选择 `Son Yuklenen Gorseli Tekrar Kullan`（重复使用上次的图像）；也可以输入左侧面板中的路径。 | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | 图像放大倍数（`4x` 会连续应用两次 2x Steppe）。 | `2x` 或 `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** 在精细细节（人脸、文字、纹理）上质量最高。 | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` 是质量最高的主模型；`20M` 体积小 10×，速度很快（适合 4K→8K 等大型任务）。 | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | 目标锐度/纹理（`0.0` 柔和 → `1.0` 非常锐利，`-1.0` 自动）。 | `0.90` 或 `-1.0` |
| `guidance` | 引导强度（`1.0` 为安全默认值；`1.5–2.0` 纹理更明显）。 | `1.0` |
| `maks_giris_boyutu` | 防止超大照片在 4x 放大时耗尽显存（`0` = 不限制）。 | `1280` |

### 视频参数
| 参数 | 作用 | 推荐值 |
|---|---|---|
| `cozunurluk_2x` | 将宽和高加倍（例如 `480×832 → 960×1664`）。 | 开启（`True`） |
| `fps_2x` | 将 FPS 加倍（例如 `16 FPS → 32 FPS`）。 | 开启（`True`） |
| `temporal_window` | 把长视频分成多个时间窗口，使显存占用保持稳定（`8–16` 最佳）。 | `12` |
| `maks_kare_sayisi` | 免费 T4 上的内存/时间保护（`81 kare ≈ 5 sn @ 16fps`，即 81 帧 ≈ 5 秒；`0` 表示全部）。 | `81` |
| `maks_giris_kenari` | 输入视频长边的上限（为了在 T4 上获得较高速度）。 | `832` |
| `sesi_koru` | 如果原视频有声音，会通过 FFmpeg 自动加入输出的 MP4。 | 开启（`True`） |

---

## 🔧 故障排除

| 错误 / 情况 | 解决方法 |
|---|---|
| `GPU algılanamadı` | 在顶部菜单中选择 `Runtime > Change runtime type > T4 GPU`。 |
| `CUDA out of memory`（图像） | 将 `maks_giris_boyutu` 设为 `1024` 或 `768`，或选择 `2x`。 |
| `CUDA out of memory`（视频） | 将 `maks_kare_sayisi` 设为 `49`–`65`，将 `maks_giris_kenari` 设为 `640`。 |
| 图像过于锐利 / 不自然 | 将 `keskinlik_hff` 调到 `0.75–0.85`，或设为 `-1.0`（自动）。 |
| 手机照片方向不对 | notebook 会自动校正 `EXIF` 方向；如果仍有问题，请把照片另存为 PNG 后上传。 |

---

## 📜 许可证与来源

- **Steppe 代码与权重：** MIT 许可证 — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe)、[Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2)、[Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **使用的 VAE：** FLUX.2 VAE（`black-forest-labs/FLUX.2-klein-4B`，Apache-2.0）和 Wan 2.1 VAE（`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`，Apache-2.0）
- **Colab notebook：** MIT 许可证 — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · 每周五土耳其时间 19:00 发布 AI 新闻和教程 · ✉️ divingdeep.ai.tr@gmail.com*
