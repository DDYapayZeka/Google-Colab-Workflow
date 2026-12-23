**Türkçe** · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Tüm Colab Koleksiyonuna Dön](../README.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — 2x / 4x Görsel & Video Upscaler</h1>
  <p><b>Tek adımda üretken latent upscaling:</b> Görsellerde 2x/4x büyütme, videolarda 2x çözünürlük + 2x FPS akıcılık — <b>ücretsiz Colab T4 GPU</b> ile, ComfyUI/Drive/Token gerektirmeden.</p>
  <p>
    <a href="https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb">
      <img src="https://img.shields.io/badge/Google_Colab-Calistir-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white" alt="Google Colab'da Aç" />
    </a>
    <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka?sub_confirmation=1">
      <img src="https://img.shields.io/badge/YouTube-Abone_Ol-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="YouTube Abone Ol" />
    </a>
    <a href="https://github.com/tensorforger/ComfyUI-Steppe">
      <img src="https://img.shields.io/badge/Kaynak-ComfyUI--Steppe-181717?style=for-the-badge&logo=github&logoColor=white" alt="Kaynak Repo" />
    </a>
  </p>
</div>

[![Steppe AI 4x Upscale Karşılaştırması: Bicubic vs Steppe](https://raw.githubusercontent.com/tensorforger/tensorforger/main/assets/steppe_flux2/flux2_compare_cat.jpg)](https://raw.githubusercontent.com/tensorforger/tensorforger/main/assets/steppe_flux2/flux2_compare_cat.png)

---

## 📋 Genel Bakış

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)**, klasik piksel büyütücülerden farklı olarak doğrudan **VAE latent uzayında** çalışan küçük ve çok hızlı bir üretken model ailesidir. İkinci bir difüzyon/hires-fix turuna veya prompt yazmaya gerek kalmadan, kaybolan ince dokuları (saç, göz, kumaş, yazı, yaprak vb.) **tek adımda** yeniden üretir.

| Özellik | Değer |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **Görsel Upscale** | 2x veya 4x (zincirli 2x → 2x), kayıpsız PNG + Önce/Sonra karşılaştırma |
| **Video Upscale** | 2x çözünürlük ve/veya 2x FPS (kare aralığı üretimi), orijinal ses korunur |
| **Kullanılan Modeller** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | Hiçbiri gerekmez — doğrudan bilgisayarınızdan yükleyip indirirsiniz |
| **Donanım** | Ücretsiz Google Colab **T4 GPU** yeterli (L4 / A100'de doğal BF16 ile çok daha hızlı) |
| **Maliyet** | 0 TL |

---

## 🚀 Nasıl Çalıştırılır?

1. Yukarıdaki **Google Colab - Çalıştır** butonuna tıklayın.
2. Üst menüden **Çalışma zamanı (Runtime) → Çalışma zamanı türünü değiştir (Change runtime type) → T4 GPU** seçip **Kaydet**'e basın.
3. Hücreleri sırayla çalıştırın:
   - **Adım 1 (Kurulum):** Oturum başına 1 kez çalıştırılır (~1–2 dk). T4'te otomatik kararlı `float32`, L4/A100'de `bfloat16` modunu seçer.
   - **Adım 2 (Tek Görsel):** Play ▶ tuşuna basın, bilgisayarınızdan PNG/JPG/WEBP seçin → 2x veya 4x büyütülmüş PNG otomatik iner.
   - **Adım 3 (Video):** Bilgisayarınızdan MP4/MOV/WEBM seçin → 2x çözünürlük + 2x FPS uygulanmış, sesi korunmuş MP4 iner.
   - **Adım 4 (Bonus - Toplu Görsel):** Bilgisayardan birden fazla görsel seçip tek ZIP olarak indirin.

---

## ⚙️ Parametre Rehberi

### Görsel Parametreleri
| Parametre | Ne İşe Yarar? | Önerilen Değer |
|---|---|---|
| `yukleme_yontemi` | Bilgisayardan yeni dosya seçin, aynı görselde ayar denemek için `Son Yuklenen Gorseli Tekrar Kullan` seçin veya sol panel yolu girin. | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | Görseli kaç kat büyüteceği (`4x`, arka arkaya iki kez 2x Steppe uygular). | `2x` veya `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** ince detaylarda (yüz, yazı, doku) en yüksek kaliteyi verir. | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` en kaliteli ana modeldir; `20M` 10× küçük ve çok hızlıdır (4K→8K gibi büyük işler için). | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | Hedef keskinlik/doku miktarı (`0.0` yumuşak → `1.0` çok keskin, `-1.0` otomatik). | `0.90` veya `-1.0` |
| `guidance` | Yönlendirme gücü (`1.0` güvenli varsayılan; `1.5–2.0` daha belirgin doku). | `1.0` |
| `maks_giris_boyutu` | Çok büyük fotoğraflarda 4x sırasında VRAM taşmasını önler (`0` = sınırsız). | `1280` |

### Video Parametreleri
| Parametre | Ne İşe Yarar? | Önerilen Değer |
|---|---|---|
| `cozunurluk_2x` | En ve boy çözünürlüğünü 2 katına çıkarır (örn. `480×832 → 960×1664`). | Açık (`True`) |
| `fps_2x` | FPS değerini 2 katına çıkarır (örn. `16 FPS → 32 FPS`). | Açık (`True`) |
| `temporal_window` | Uzun videoları zaman pencerelerine bölerek VRAM kullanımını sabit tutar (`8–16` ideal). | `12` |
| `maks_kare_sayisi` | Ücretsiz T4’te bellek/süre koruması (`81 kare ≈ 5 sn @ 16fps`; tümü için `0`). | `81` |
| `maks_giris_kenari` | Giriş videosunun uzun kenar sınırı (T4'te yüksek hız için). | `832` |
| `sesi_koru` | Orijinal videoda ses kanalı varsa çıktı MP4'üne FFmpeg ile otomatik ekler. | Açık (`True`) |

---

## 🔧 Sorun Giderme

| Hata / Durum | Çözüm |
|---|---|
| `GPU algılanamadı` | Üst menüden `Çalışma zamanı > Çalışma zamanı türünü değiştir > T4 GPU` seçin. |
| `CUDA out of memory` (Görsel) | `maks_giris_boyutu` değerini `1024` veya `768` yapın, ya da `2x` seçin. |
| `CUDA out of memory` (Video) | `maks_kare_sayisi` değerini `49`–`65`, `maks_giris_kenari` değerini `640` yapın. |
| Görsel fazla keskin / yapay | `keskinlik_hff` değerini `0.75–0.85` aralığına çekin veya `-1.0` (otomatik) yapın. |
| Telefon fotoğrafı yan çıktı | Notebook `EXIF` bilgisini otomatik düzeltir; yine de sorun olursa PNG olarak kaydedip yükleyin. |

---

## 📜 Lisans ve Kaynak

- **Steppe Kod & Ağırlıklar:** MIT Lisansı — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **Kullanılan VAE'ler:** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) ve Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Colab Notebook:** MIT Lisansı — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · Her Cuma 19:00'da güncel yapay zeka haberleri ve rehberler · ✉️ divingdeep.ai.tr@gmail.com*
