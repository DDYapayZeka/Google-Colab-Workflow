**Türkçe** · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>Sansürsüz, açık kaynak ve ücretsiz yapay zeka iş akışları</b> — Kendi bilgisayarında güçlü GPU olmayanlar için Google Colab'in ücretsiz GPU'larında çalışan hazır notebook koleksiyonu.</p>
  <p>
    <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka?sub_confirmation=1">
      <img src="https://img.shields.io/badge/YouTube-Derine%20Dal%C4%B1yoruz%3A%20Yapay%20Zeka-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="YouTube Abone Ol" />
    </a>
    <a href="https://github.com/DDYapayZeka">
      <img src="https://img.shields.io/badge/GitHub-DDYapayZeka-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub" />
    </a>
    <img src="https://img.shields.io/badge/Maliyet-0_TL_(Colab_T4)-2ea44f?style=for-the-badge" alt="Ücretsiz T4 GPU" />
  </p>
</div>

> **Derine Dalıyoruz: Yapay Zeka** kanalının resmi Google Colab koleksiyonu. Her aracın **kendi klasörü ve detaylı rehber sayfası** bulunur; aşağıdaki tablodan önce araç sayfasını inceleyebilir ya da tek tıkla doğrudan Colab'da açabilirsiniz.

---

## 📚 Colab Kataloğu

| Araç | Kategori | Ne Yapar? | Token / Gereksinim | Araç Sayfası | Colab'da Aç |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | Görsel & Video | Tek adımda **2x / 4x görsel büyütme** ve **2x çözünürlük + 2x FPS video upscale** (FLUX.2 & Wan 2.1 VAE) | Token / Drive gerekmez (T4 GPU) | [📖 Detay Sayfası](steppe-upscaler/) | [![Colab](https://img.shields.io/badge/Colab-Ac-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | Müzik / Ses | Stability AI **Stable Audio 3** ile metinden **44.1 kHz stereo müzik** üretimi ([📺 Video](https://youtu.be/GXMSZlWhkjk)) | Ücretsiz HF Token (T4 GPU) | [📖 Detay Sayfası](stable-audio-3/) | [![Colab](https://img.shields.io/badge/Colab-Ac-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 İlk Kez mi Kullanıyorsun? (Nereye Tıklayacağım?)

Daha önce hiç Google Colab veya GitHub kullanmadıysan endişelenme — bilgisayarına hiçbir program kurmadan **4 basit adımda** çalıştırabilirsin:

1. **Colab'ı Aç:** Yukarıdaki tablodan kullanmak istediğin aracın sağındaki turuncu **`Colab | Aç`** butonuna tıkla *(önce detaylarını okumak istersen **`📖 Detay Sayfası`** linkine tıklayabilirsin)*.
2. **Google Hesabınla Giriş Yap:** Açılan Google Colab sayfasında sağ üstten Gmail hesabınla oturum aç *(tamamen ücretsizdir)*.
3. **Ücretsiz GPU'yu (Ekran Kartını) Aç:** Colab'ın üst menüsünden şu yolu izle:
   > **`Çalışma zamanı (Runtime)` → `Çalışma zamanı türünü değiştir (Change runtime type)` → `T4 GPU`** seç → **`Kaydet`**
4. **Sırayla `▶` (Oynat) Butonlarına Bas:** Sayfadaki adımların (Adım 1, Adım 2...) solundaki **`▶`** butonlarına yukarıdan aşağıya sırayla tıkla.
   - İlk çalıştırmada *"Uyarı: Bu not defteri Google tarafından oluşturulmadı"* penceresi çıkarsa **`Yine de çalıştır (Run anyway)`** butonuna bas.
   - İlk hücre (Kurulum) 1–2 dakika sürer; bitince yanındaki dönen simge yeşil tik (✅) olur, sonra bir sonraki adıma geçebilirsin.

> 💡 **Kısa İpucu:** İşin bittiğinde ücretsiz GPU kotanı boşa harcamamak için üst menüden **`Çalışma zamanı → Bağlantıyı kes ve çalışma zamanını sil`** diyerek oturumu kapatabilirsin.

---

## 🗂️ Klasör Yapısı

Her araç kendi klasöründe bağımsız olarak tutulur:

```text
Google-Colab-Workflow/
├── README.md                              ← Bu ana katalog sayfası
├── steppe-upscaler/
│   ├── README.md                          ← Steppe AI model/araç sayfası ve parametre rehberi
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Steppe AI Colab notebook
└── stable-audio-3/
    ├── README.md                          ← Stable Audio 3 model/araç sayfası, video ve kurulum
    └── Stable_Audio_3_DD_YZ.ipynb         ← Stable Audio 3 Colab notebook
```

> ℹ️ *Not: Ana dizindeki `Stable_Audio_3_DD_YZ.ipynb` dosyası, önceki YouTube video açıklamasındaki doğrudan Colab linkinin kırılmaması için uyumluluk amacıyla korunmaktadır.*

---

## 📜 Lisans

Bu depodaki notebook'lar (yapıştırma kodu) **MIT lisanslı**dır — istediğin gibi kullanabilir, paylaşabilir ve geliştirebilirsin. Her modelin kendi kullanım lisansı ilgili klasördeki `README.md` sayfasında belirtilmiştir.

---

## 📬 İletişim ve Topluluk

- 📺 **YouTube:** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(Her Cuma saat 19:00'da güncel yapay zeka haberleri ve rehberler)*
- 💬 Takıldığın yer olursa video altına yorum bırak ya da bu repoda **Issue** aç.
- ✉️ **E-posta:** divingdeep.ai.tr@gmail.com
