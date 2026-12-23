[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · **繁體中文**

[← 返回 Colab 合輯](../README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — 2x / 4x 圖片和影片放大工具</h1>
  <p><b>一步完成的生成式潛在空間放大：</b>圖片放大 2x/4x，影片 2x 解析度 + 2x FPS — 使用<b>免費的 Colab T4 GPU</b>，無需 ComfyUI/Drive/Token。</p>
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

> ℹ️ notebook 內的標籤和提示訊息為土耳其文。本頁用中文說明全部步驟和設定。

---

## 📋 概覽

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** 是一系列小巧而快速的生成模型。與傳統的像素放大工具不同，它直接在 **VAE 潛在空間**中工作。無需第二次擴散/hires-fix，也無需編寫 prompt，即可在**一步之內**重新生成丟失的細微紋理（頭髮、眼睛、布料、文字、樹葉等）。

| 項目 | 內容 |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **圖片放大** | 2x 或 4x（串聯 2x → 2x），無損 PNG + 前後對比 |
| **影片放大** | 2x 解析度和/或 2x FPS（生成中間影格），保留原始聲音 |
| **使用的模型** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | 都不需要 — 直接從您的電腦上傳和下載 |
| **硬體** | 免費的 Google Colab **T4 GPU** 即可（在 L4 / A100 上使用原生 BF16 會快得多） |
| **費用** | 免費 |

---

## 🚀 如何執行？

1. 點選上方的 **Google Colab - Run** 按鈕。
2. 在頂部選單中選擇 **Runtime → Change runtime type → T4 GPU**，然後點選 **Save**。
3. 按順序執行儲存格：
   - **第 1 步（安裝）：** 每個工作階段執行 1 次（約 1–2 分鐘）。在 T4 上自動選擇穩定的 `float32`，在 L4/A100 上選擇 `bfloat16`。
   - **第 2 步（單張圖片）：** 點選播放 ▶，從電腦中選擇 PNG/JPG/WEBP → 放大 2x 或 4x 的 PNG 會自動下載。
   - **第 3 步（影片）：** 從電腦中選擇 MP4/MOV/WEBM → 得到 2x 解析度 + 2x FPS 並保留聲音的 MP4。
   - **第 4 步（附加功能，批次圖片）：** 從電腦中選擇多張圖片，並以一個 ZIP 檔案下載。

---

## ⚙️ 參數指南

### 圖片參數
| 參數 | 作用 | 推薦值 |
|---|---|---|
| `yukleme_yontemi` | 從電腦中選擇新檔案；想在同一圖片上嘗試不同設定時，選擇 `Son Yuklenen Gorseli Tekrar Kullan`（重複使用上次的圖片）；也可以輸入左側面板中的路徑。 | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | 圖片放大倍數（`4x` 會連續套用兩次 2x Steppe）。 | `2x` 或 `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** 在精細細節（臉部、文字、紋理）上品質最高。 | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` 是品質最高的主模型；`20M` 體積小 10×，速度很快（適合 4K→8K 等大型任務）。 | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | 目標銳度/紋理（`0.0` 柔和 → `1.0` 非常銳利，`-1.0` 自動）。 | `0.90` 或 `-1.0` |
| `guidance` | 引導強度（`1.0` 為安全預設值；`1.5–2.0` 紋理更明顯）。 | `1.0` |
| `maks_giris_boyutu` | 防止超大照片在 4x 放大時耗盡顯示記憶體（`0` = 不限制）。 | `1280` |

### 影片參數
| 參數 | 作用 | 推薦值 |
|---|---|---|
| `cozunurluk_2x` | 將寬和高加倍（例如 `480×832 → 960×1664`）。 | 開啟（`True`） |
| `fps_2x` | 將 FPS 加倍（例如 `16 FPS → 32 FPS`）。 | 開啟（`True`） |
| `temporal_window` | 把長影片分成多個時間視窗，使顯示記憶體佔用保持穩定（`8–16` 最佳）。 | `12` |
| `maks_kare_sayisi` | 免費 T4 上的記憶體/時間保護（`81 kare ≈ 5 sn @ 16fps`，即 81 影格 ≈ 5 秒；`0` 表示全部）。 | `81` |
| `maks_giris_kenari` | 輸入影片長邊的上限（為了在 T4 上獲得較高速度）。 | `832` |
| `sesi_koru` | 如果原影片有聲音，會透過 FFmpeg 自動加入輸出的 MP4。 | 開啟（`True`） |

---

## 🔧 故障排除

| 錯誤 / 情況 | 解決方法 |
|---|---|
| `GPU algılanamadı` | 在頂部選單中選擇 `Runtime > Change runtime type > T4 GPU`。 |
| `CUDA out of memory`（圖片） | 將 `maks_giris_boyutu` 設為 `1024` 或 `768`，或選擇 `2x`。 |
| `CUDA out of memory`（影片） | 將 `maks_kare_sayisi` 設為 `49`–`65`，將 `maks_giris_kenari` 設為 `640`。 |
| 圖片過於銳利 / 不自然 | 將 `keskinlik_hff` 調到 `0.75–0.85`，或設為 `-1.0`（自動）。 |
| 手機照片方向不對 | notebook 會自動校正 `EXIF` 方向；如果仍有問題，請把照片另存為 PNG 後上傳。 |

---

## 📜 授權條款與來源

- **Steppe 程式碼與權重：** MIT 授權條款 — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe)、[Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2)、[Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **使用的 VAE：** FLUX.2 VAE（`black-forest-labs/FLUX.2-klein-4B`，Apache-2.0）和 Wan 2.1 VAE（`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`，Apache-2.0）
- **Colab notebook：** MIT 授權條款 — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · 每週五土耳其時間 19:00 發布 AI 新聞和教學 · ✉️ divingdeep.ai.tr@gmail.com*
