# Google-Colab-Workflow

**Sansursuz, lokal, ücretsiz yapay zeka iş akışları** — Google Colab'in ücretsiz GPU'larında çalışan, kendi bilgisayarında GPU olmayanlar için hazırlanmış notebook'lar.

> **Derine Dalıyoruz: Yapay Zeka** kanalının Colab koleksiyonu. Her notebook, sıfır maliyetle çalışacak şekilde tasarlandı.

[![YouTube](https://img.shields.io/badge/YouTube-Abone_Ol-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@derinedaliyoruzyapayzeka?sub_confirmation=1)
[![GitHub](https://img.shields.io/badge/GitHub-DDYapayZeka-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/DDYapayZeka)
[![License](https://img.shields.io/badge/lisans-MIT-blue?style=for-the-badge)](LICENSE)

---

## İçindekiler

| Notebook | Açıklama |
|---|---|
| [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) | Stability AI **Stable Audio 3** ile metinden müzik üretimi (ücretsiz T4 GPU) |
| [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) | **Steppe AI** ile tek adımda 2x / 4x görsel büyütme ve 2x çözünürlük + 2x FPS video upscale (ücretsiz T4 GPU, token gerekmez) |

---

## 🌾 Steppe AI — 2x / 4x Görsel & Video Upscaler

**[ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** üretken latent upscaler modelini ComfyUI veya Google Drive bağlantısı gerekmeden doğrudan Google Colab'in **ücretsiz T4 GPU**'sunda çalıştırır. Bilgisayarınızdan görsel veya videonuzu seçip tek tıkla 2x/4x büyütebilir, videolarda hem çözünürlüğü hem FPS'yi 2 katına çıkarabilirsiniz.

| Özellik | Değer |
|---|---|
| Modeller | `Steppe-Flux.2` (200M / 20M) + `Steppe-Wan2.1` (200M / 20M) |
| Görsel Çıktı | 2x veya 4x (zincirli 2x → 2x) kayıpsız PNG + Önce/Sonra karşılaştırma |
| Video Çıktı | 2x çözünürlük ve/veya 2x FPS MP4 (orijinal ses korunur) |
| Token / Drive | Gerekmez (tüm modeller açık lisanslı, doğrudan bilgisayardan yükle & indir) |
| Donanım | Colab ücretsiz T4 GPU yeterli |

### 🚀 Nasıl çalıştırılır?

[![Google Colab'da Aç](https://img.shields.io/badge/Google_Colab-Calistir-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/Steppe_Upscaler_DD_YZ.ipynb)

1. Yukarıdaki **Google Colab - Çalıştır** butonuna tıklayın.
2. **Çalışma zamanı (Runtime) > Çalışma zamanı türünü değiştir > T4 GPU** seçip kaydedin.
3. **Adım 1 (Kurulum)** hücresini çalıştırın, ardından **Adım 2 (Görsel)** veya **Adım 3 (Video)** hücresine basıp bilgisayarınızdan dosyanızı seçin.

---

## 🎵 Stable Audio 3 — Metinden Müzik Üretimi

Stability AI'nin **Stable Audio 3** modelini Google Colab'in **ücretsiz GPU**'sunda çalıştırır. Yazdığın metni (prompt) saniyeler içinde **44.1 kHz stereo müziğe** çevirir. Kendi bilgisayarında GPU olmasına gerek yok.

| Özellik | Değer |
|---|---|
| Model | `stabilityai/stable-audio-3-small-music` (568M) |
| Çıktı | 44.1 kHz stereo WAV / MP3 |
| Süre | 384 saniyeye kadar |
| Donanım | Colab ücretsiz T4 GPU yeterli |
| Maliyet | 0 TL |

### 📺 Video anlatım

Bu notebook'un adım adım kullanımını şu videoda anlattım 👇

[![Video'yu İzle](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

### 🚀 Nasıl çalıştırılır?

[![Google Colab'da Aç](https://img.shields.io/badge/Google_Colab-Calistir-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/Stable_Audio_3_DD_YZ.ipynb)

Stable Audio 3 modelleri **gated** (erişim izni gerekiyor). Ücretsiz ama onay şart:

1. **Lisansı kabul et:** https://huggingface.co/stabilityai/stable-audio-3-small-music
   sayfasına git, **"Agree and access repository"** butonuna bas.
2. **Token oluştur:** https://huggingface.co/settings/tokens adresinden **Read** yetkili
   bir token üret. Colab'de soldaki **anahtar ikonuna** (Secrets) tıkla,
   `HF_TOKEN` adıyla yapıştır ve **Notebook access**'i aç.
3. **Runtime > Change runtime type > T4 GPU** seç ve hücreleri sırayla çalıştır.

> 💡 İpucu: İyi sonuç için prompt'u İngilizce yaz. Kalıp:
> `[tür] + [enstrümanlar] + [ruh hali] + [tempo/BPM] + [kayıt dokusu]`
> Örnek: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

### 🔧 Sorun giderme

| Hata | Çözüm |
|---|---|
| `401 / GatedRepoError` | Model sayfasında lisansı kabul et; token READ + gated erişimli olsun |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"` sonra **Restart session** |
| `CUDA out of memory` | `SECONDS` ve `STEPS` düşür; `small-music` modelini kullan; Runtime restart |
| `No module named 'stable_audio_tools'` | 2. hücreyi tekrar çalıştır, sonra Restart session |
| Çıktı sessiz/boş | `CFG` değerini 6-8 arası tut, `STEPS`>=50 yap, prompt'u zenginleştir |
| flash-attn uyarısı | Zararsız; PyTorch SDPA'ya düşer |

---

## 📜 Lisans ve ticari kullanım

Üretilen sesler **Stability AI Community License** kapsamındadır.
Kişisel kullanım ve yıllık geliri 1 milyon doların altındaki kurumlar için ücretsizdir.
Videolarında kullanmadan önce kendi durumun için lisansı kontrol et:
https://huggingface.co/stabilityai/stable-audio-3-small-music (LICENSE.md)

Bu depodaki notebook'lar (yapıştırma kodu) **MIT lisanslı**dır — istediğin gibi kullan, dağıt, değiştir.

---

## 📬 İletişim

Takıldığın yer olursa **video altına yorum bırak** ya da GitHub'da **issue aç** — ikisine de bakıyorum.

✉️ divingdeep.ai.tr@gmail.com

---

*Derine Dalıyoruz: Yapay Zeka — Sansursuz, lokal, ücretsiz yapay zeka iş akışları*
