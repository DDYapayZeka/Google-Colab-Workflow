[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · **Bahasa Indonesia** · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Kembali ke koleksi Colab](../README.id.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — Teks ke Musik</h1>
  <p>Buat <b>musik stereo 44,1 kHz</b> dari teks (prompt) dalam hitungan detik dengan <b>Stable Audio 3</b> dari Stability AI — <b>GPU T4 gratis di Colab</b> sudah cukup.</p>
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

> ℹ️ Label dan pesan di dalam notebook berbahasa Turki. Halaman ini menjelaskan semua langkah dan pengaturan dalam bahasa Indonesia.

---

## 📋 Ringkasan

Menjalankan model **Stable Audio 3** dari Stability AI di **GPU gratis** Google Colab. Teks (prompt) yang Anda tulis berubah menjadi **musik stereo 44,1 kHz** dalam hitungan detik. Anda tidak perlu punya GPU sendiri.

| Fitur | Nilai |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **Hasil** | 44.1 kHz stereo WAV / MP3 |
| **Durasi** | Hingga 384 detik |
| **Token** | Butuh token Read gratis dari Hugging Face (gated model) |
| **Perangkat keras** | GPU T4 gratis di Colab sudah cukup |
| **Biaya** | Gratis |

---

## 📺 Panduan video

Cara memakai notebook ini saya jelaskan langkah demi langkah di video ini (bahasa Turki) 👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 Cara menjalankan

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Model Stable Audio 3 bersifat **gated** (butuh izin akses). Gratis, tetapi Anda harus menyetujui ketentuannya:

1. **Setujui lisensi:** buka https://huggingface.co/stabilityai/stable-audio-3-small-music lalu klik **"Agree and access repository"**.
2. **Buat token:** buat token berizin **Read** di https://huggingface.co/settings/tokens. Di Colab, klik **ikon kunci** (Secrets) di kiri, tempel dengan nama `HF_TOKEN`, dan aktifkan **Notebook access**.
3. Pilih **Runtime > Change runtime type > T4 GPU** dan jalankan sel secara berurutan.

> 💡 **Tips:** untuk hasil yang baik, tulis prompt dalam bahasa Inggris. Pola:
> `[genre] + [instrumen] + [suasana] + [tempo/BPM] + [tekstur rekaman]`
> Contoh: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 Pemecahan masalah

| Galat | Solusi |
|---|---|
| `401 / GatedRepoError` | Setujui lisensi di halaman model; token harus punya izin READ dan akses gated |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"` lalu **Restart session** |
| `CUDA out of memory` | Turunkan `SECONDS` dan `STEPS`; pakai model `small-music`; mulai ulang runtime |
| `No module named 'stable_audio_tools'` | Jalankan lagi sel ke-2, lalu Restart session |
| Hasil hening/kosong | Jaga `CFG` antara 6 dan 8, atur `STEPS` >= 50, dan perkaya prompt |
| Peringatan flash-attn | Tidak berbahaya; PyTorch SDPA dipakai sebagai gantinya |

---

## 📜 Lisensi dan penggunaan komersial

Audio yang dihasilkan tunduk pada **Stability AI Community License**. Gratis untuk penggunaan pribadi dan organisasi dengan pendapatan tahunan di bawah 1 juta dolar. Sebelum memakainya di video, periksa lisensinya untuk situasi Anda:
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

Notebook di repositori ini berlisensi **MIT**: silakan pakai, bagikan, dan ubah.

---

*Derine Dalıyoruz: Yapay Zeka · Berita dan panduan AI setiap Jumat pukul 19:00 waktu Turki · ✉️ divingdeep.ai.tr@gmail.com*
