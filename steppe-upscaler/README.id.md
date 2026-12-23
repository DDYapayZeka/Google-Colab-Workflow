[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · **Bahasa Indonesia** · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Kembali ke koleksi Colab](../README.id.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — Upscaler Gambar & Video 2x / 4x</h1>
  <p><b>Upscaling laten generatif dalam satu langkah:</b> 2x/4x untuk gambar, 2x resolusi + 2x FPS untuk video — dengan <b>GPU T4 gratis di Colab</b>, tanpa ComfyUI/Drive/token.</p>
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

> ℹ️ Label dan pesan di dalam notebook berbahasa Turki. Halaman ini menjelaskan semua langkah dan pengaturan dalam bahasa Indonesia.

---

## 📋 Ringkasan

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** adalah keluarga model generatif kecil dan sangat cepat yang, berbeda dengan pembesar piksel klasik, bekerja langsung di **ruang laten VAE**. Tekstur halus yang hilang (rambut, mata, kain, tulisan, daun, dll.) dibuat ulang dalam **satu langkah**, tanpa proses difusi/hires-fix kedua dan tanpa prompt.

| Fitur | Nilai |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **Upscale gambar** | 2x atau 4x (berantai 2x → 2x), PNG tanpa kompresi rugi + perbandingan sebelum/sesudah |
| **Upscale video** | 2x resolusi dan/atau 2x FPS (membuat frame antara), audio asli dipertahankan |
| **Model yang dipakai** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | Tidak perlu semuanya — unggah dan unduh langsung dari komputer Anda |
| **Perangkat keras** | **T4 GPU** gratis di Google Colab sudah cukup (jauh lebih cepat di L4 / A100 dengan BF16 native) |
| **Biaya** | Gratis |

---

## 🚀 Cara menjalankan

1. Klik tombol **Google Colab - Run** di atas.
2. Di menu atas pilih **Runtime → Change runtime type → T4 GPU** lalu tekan **Save**.
3. Jalankan sel secara berurutan:
   - **Langkah 1 (pemasangan):** jalankan 1 kali per sesi (~1–2 menit). Otomatis memilih `float32` yang stabil di T4 dan `bfloat16` di L4/A100.
   - **Langkah 2 (satu gambar):** tekan Play ▶ dan pilih PNG/JPG/WEBP dari komputer → PNG yang dibesarkan 2x atau 4x terunduh otomatis.
   - **Langkah 3 (video):** pilih MP4/MOV/WEBM dari komputer → Anda mendapat MP4 dengan 2x resolusi + 2x FPS dan audio asli.
   - **Langkah 4 (bonus, banyak gambar):** pilih beberapa gambar dari komputer dan unduh sebagai satu ZIP.

---

## ⚙️ Panduan parameter

### Parameter gambar
| Parameter | Fungsinya | Nilai yang disarankan |
|---|---|---|
| `yukleme_yontemi` | Pilih file baru dari komputer, pilih `Son Yuklenen Gorseli Tekrar Kullan` (pakai lagi gambar terakhir) untuk mencoba pengaturan pada gambar yang sama, atau masukkan path dari panel kiri. | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | Berapa kali gambar dibesarkan (`4x` menjalankan Steppe 2x dua kali berturut-turut). | `2x` atau `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** memberi kualitas terbaik pada detail halus (wajah, tulisan, tekstur). | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` adalah model utama dengan kualitas terbaik; `20M` 10× lebih kecil dan sangat cepat (untuk pekerjaan besar seperti 4K→8K). | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | Target ketajaman/tekstur (`0.0` lembut → `1.0` sangat tajam, `-1.0` otomatis). | `0.90` atau `-1.0` |
| `guidance` | Kekuatan guidance (`1.0` nilai aman; `1.5–2.0` tekstur lebih jelas). | `1.0` |
| `maks_giris_boyutu` | Mencegah VRAM penuh saat 4x dengan foto sangat besar (`0` = tanpa batas). | `1280` |

### Parameter video
| Parameter | Fungsinya | Nilai yang disarankan |
|---|---|---|
| `cozunurluk_2x` | Menggandakan lebar dan tinggi (mis. `480×832 → 960×1664`). | Aktif (`True`) |
| `fps_2x` | Menggandakan FPS (mis. `16 FPS → 32 FPS`). | Aktif (`True`) |
| `temporal_window` | Membagi video panjang menjadi jendela waktu agar pemakaian VRAM tetap (`8–16` ideal). | `12` |
| `maks_kare_sayisi` | Perlindungan memori/waktu di T4 gratis (`81 kare ≈ 5 sn @ 16fps`, artinya 81 frame ≈ 5 detik; `0` untuk semua frame). | `81` |
| `maks_giris_kenari` | Batas sisi panjang video masukan (untuk kecepatan di T4). | `832` |
| `sesi_koru` | Jika video asli punya audio, FFmpeg otomatis menambahkannya ke MP4 hasil. | Aktif (`True`) |

---

## 🔧 Pemecahan masalah

| Galat / situasi | Solusi |
|---|---|
| `GPU algılanamadı` | Di menu atas pilih `Runtime > Change runtime type > T4 GPU`. |
| `CUDA out of memory` (gambar) | Atur `maks_giris_boyutu` ke `1024` atau `768`, atau pilih `2x`. |
| `CUDA out of memory` (video) | Atur `maks_kare_sayisi` ke `49`–`65` dan `maks_giris_kenari` ke `640`. |
| Gambar terlalu tajam / tidak alami | Atur `keskinlik_hff` ke `0.75–0.85` atau `-1.0` (otomatis). |
| Foto ponsel menjadi miring | Notebook memperbaiki orientasi `EXIF` secara otomatis; jika masih terjadi, simpan foto sebagai PNG lalu unggah. |

---

## 📜 Lisensi dan sumber

- **Kode & bobot Steppe:** Lisensi MIT — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **VAE yang dipakai:** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) dan Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Notebook Colab:** Lisensi MIT — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · Berita dan panduan AI setiap Jumat pukul 19:00 waktu Turki · ✉️ divingdeep.ai.tr@gmail.com*
