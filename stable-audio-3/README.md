**Türkçe** · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Tüm Colab Koleksiyonuna Dön](../README.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — Metinden Müzik Üretimi</h1>
  <p>Stability AI'nin <b>Stable Audio 3</b> modeliyle metin (prompt) kullanarak saniyeler içinde <b>44.1 kHz stereo müzik</b> üretin — <b>ücretsiz Colab T4 GPU</b> yeterli.</p>
  <p>
    <a href="https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb">
      <img src="https://img.shields.io/badge/Google_Colab-Calistir-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white" alt="Google Colab'da Aç" />
    </a>
    <a href="https://youtu.be/GXMSZlWhkjk">
      <img src="https://img.shields.io/badge/YouTube-Anlatim_Videosu-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="Video Anlatım" />
    </a>
    <a href="https://huggingface.co/stabilityai/stable-audio-3-small-music">
      <img src="https://img.shields.io/badge/HuggingFace-Model_Sayfasi-FFD21E?style=for-the-badge&logo=huggingface&logoColor=black" alt="Hugging Face Model" />
    </a>
  </p>
</div>

---

## 📋 Genel Bakış

Stability AI'nin **Stable Audio 3** modelini Google Colab'in **ücretsiz GPU**'sunda çalıştırır. Yazdığın metni (prompt) saniyeler içinde **44.1 kHz stereo müziğe** çevirir. Kendi bilgisayarında GPU olmasına gerek yok.

| Özellik | Değer |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **Çıktı** | 44.1 kHz stereo WAV / MP3 |
| **Süre** | 384 saniyeye kadar |
| **Token** | Ücretsiz Hugging Face Read Token gerekli (gated model) |
| **Donanım** | Colab ücretsiz T4 GPU yeterli |
| **Maliyet** | 0 TL |

---

## 📺 Video Anlatım

Bu notebook'un adım adım kullanımını şu videoda anlattım 👇

[![Video'yu İzle](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 Nasıl Çalıştırılır?

[![Google Colab'da Aç](https://img.shields.io/badge/Google_Colab-Calistir-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Stable Audio 3 modelleri **gated** (erişim izni gerekiyor). Ücretsiz ama onay şart:

1. **Lisansı kabul et:** https://huggingface.co/stabilityai/stable-audio-3-small-music sayfasına git, **"Agree and access repository"** butonuna bas.
2. **Token oluştur:** https://huggingface.co/settings/tokens adresinden **Read** yetkili bir token üret. Colab'de soldaki **anahtar ikonuna** (Secrets) tıkla, `HF_TOKEN` adıyla yapıştır ve **Notebook access**'i aç.
3. **Runtime > Change runtime type > T4 GPU** seç ve hücreleri sırayla çalıştır.

> 💡 **İpucu:** İyi sonuç için prompt'u İngilizce yaz. Kalıp:
> `[tür] + [enstrümanlar] + [ruh hali] + [tempo/BPM] + [kayıt dokusu]`
> Örnek: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 Sorun Giderme

| Hata | Çözüm |
|---|---|
| `401 / GatedRepoError` | Model sayfasında lisansı kabul et; token READ + gated erişimli olsun |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"` sonra **Restart session** |
| `CUDA out of memory` | `SECONDS` ve `STEPS` düşür; `small-music` modelini kullan; Runtime restart |
| `No module named 'stable_audio_tools'` | 2. hücreyi tekrar çalıştır, sonra Restart session |
| Çıktı sessiz/boş | `CFG` değerini 6-8 arası tut, `STEPS` >= 50 yap, prompt'u zenginleştir |
| flash-attn uyarısı | Zararsız; PyTorch SDPA'ya düşer |

---

## 📜 Lisans ve Ticari Kullanım

Üretilen sesler **Stability AI Community License** kapsamındadır. Kişisel kullanım ve yıllık geliri 1 milyon doların altındaki kurumlar için ücretsizdir. Videolarında kullanmadan önce kendi durumun için lisansı kontrol et:
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

Bu depodaki notebook'lar **MIT lisanslı**dır — istediğin gibi kullan, dağıt, değiştir.

---

*Derine Dalıyoruz: Yapay Zeka · Her Cuma 19:00'da güncel yapay zeka haberleri ve rehberler · ✉️ divingdeep.ai.tr@gmail.com*
