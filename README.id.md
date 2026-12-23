[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · **Bahasa Indonesia** · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>Alur kerja AI tanpa sensor, open source, dan gratis</b> — koleksi notebook siap pakai yang berjalan di GPU gratis Google Colab, untuk Anda yang tidak punya GPU kencang.</p>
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

> Koleksi resmi Google Colab dari kanal **Derine Dalıyoruz: Yapay Zeka**. Setiap alat punya **folder sendiri dan panduan lengkap**; baca dulu halamannya, atau buka langsung di Colab dengan satu klik dari tabel di bawah.

> ℹ️ Label dan pesan di dalam notebook berbahasa Turki. Halaman ini menjelaskan semua langkah dan pengaturan dalam bahasa Indonesia.

---

## 📚 Katalog Colab

| Alat | Kategori | Fungsinya | Token / kebutuhan | Halaman alat | Buka di Colab |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | Gambar & video | **Pembesaran gambar 2x / 4x** dan **upscale video 2x resolusi + 2x FPS** dalam satu langkah (FLUX.2 & Wan 2.1 VAE) | Tanpa token / Drive (T4 GPU) | [📖 Detail](steppe-upscaler/README.id.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | Musik / audio | Membuat **musik stereo 44,1 kHz** dari teks dengan **Stable Audio 3** dari Stability AI ([📺 Video](https://youtu.be/GXMSZlWhkjk)) | Token HF gratis (T4 GPU) | [📖 Detail](stable-audio-3/README.id.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 Baru pertama kali? (Klik di mana?)

Belum pernah memakai Google Colab atau GitHub? Jangan khawatir, semuanya bisa berjalan dalam **4 langkah mudah** tanpa memasang program apa pun:

1. **Buka Colab:** di tabel di atas, klik tombol oranye **`Colab | Open`** di sebelah kanan alat yang Anda inginkan *(jika ingin membaca detailnya dulu, klik **`📖 Detail`**)*.
2. **Masuk dengan akun Google:** masuk dengan akun Gmail Anda di kanan atas halaman Google Colab *(sepenuhnya gratis)*.
3. **Aktifkan GPU gratis (kartu grafis):** ikuti menu atas Colab berikut:
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **Tekan tombol `▶` (Play) secara berurutan:** klik tombol **`▶`** di sebelah kiri tiap langkah (`Adım 1` = Langkah 1, `Adım 2` = Langkah 2...) dari atas ke bawah.
   - Jika saat pertama kali muncul jendela *"Warning: This notebook was not authored by Google"*, klik **`Run anyway`**.
   - Sel pertama (pemasangan) butuh 1–2 menit; setelah selesai, ikon yang berputar berubah menjadi centang hijau (✅) dan Anda bisa lanjut ke langkah berikutnya.

> 💡 **Tips singkat:** setelah selesai, tutup sesi dengan **`Runtime → Disconnect and delete runtime`** agar kuota GPU gratis Anda tidak terbuang.

---

## 🗂️ Struktur folder

Setiap alat disimpan terpisah di foldernya sendiri:

```text
Google-Colab-Workflow/
├── README.md                              ← Halaman katalog ini
├── steppe-upscaler/
│   ├── README.md                          ← Halaman Steppe AI dan panduan parameter
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Notebook Colab Steppe AI
└── stable-audio-3/
    ├── README.md                          ← Halaman Stable Audio 3, video, dan pemasangan
    └── Stable_Audio_3_DD_YZ.ipynb         ← Notebook Colab Stable Audio 3
```

> ℹ️ *Catatan: file `Stable_Audio_3_DD_YZ.ipynb` di folder utama dipertahankan agar tautan Colab langsung di deskripsi YouTube sebelumnya tetap berfungsi.*

---

## 📜 Lisensi

Notebook di repositori ini (kode penghubung) berlisensi **MIT**: silakan pakai, bagikan, dan kembangkan. Lisensi tiap model tercantum di halaman `README.md` pada foldernya.

---

## 📬 Kontak dan komunitas

- 📺 **YouTube:** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(berita dan panduan AI setiap Jumat pukul 19:00 waktu Turki)*
- 💬 Jika menemui kendala, tulis komentar di bawah video atau buka **Issue** di repositori ini.
- ✉️ **Email:** divingdeep.ai.tr@gmail.com
