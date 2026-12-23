[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · **हिन्दी** · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← पूरे Colab संग्रह पर लौटें](../README.hi.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — 2x / 4x इमेज और वीडियो Upscaler</h1>
  <p><b>एक ही चरण में generative latent upscaling:</b> इमेज के लिए 2x/4x, वीडियो के लिए 2x रिज़ॉल्यूशन + 2x FPS — <b>मुफ़्त Colab T4 GPU</b> पर, ComfyUI/Drive/Token के बिना।</p>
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

> ℹ️ notebook के अंदर के लेबल और संदेश तुर्की में हैं। यह पेज सभी चरणों और सेटिंग्स को हिन्दी में समझाता है।

---

## 📋 एक नज़र में

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** छोटे और बहुत तेज़ generative मॉडल का परिवार है, जो पारंपरिक pixel upscaler के उलट सीधे **VAE latent space** में काम करता है। दूसरी diffusion/hires-fix प्रक्रिया या prompt के बिना, यह खोई हुई बारीक बनावट (बाल, आँखें, कपड़ा, लिखावट, पत्ते आदि) को **एक ही चरण** में दोबारा बनाता है।

| विशेषता | मान |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **इमेज Upscale** | 2x या 4x (एक के बाद एक 2x → 2x), बिना नुकसान वाला PNG + पहले/बाद की तुलना |
| **वीडियो Upscale** | 2x रिज़ॉल्यूशन और/या 2x FPS (बीच के फ़्रेम बनाना), मूल आवाज़ बनी रहती है |
| **इस्तेमाल किए गए मॉडल** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | किसी की ज़रूरत नहीं — सीधे अपने कंप्यूटर से अपलोड और डाउनलोड करें |
| **हार्डवेयर** | मुफ़्त Google Colab **T4 GPU** काफ़ी है (L4 / A100 पर नेटिव BF16 के साथ बहुत तेज़) |
| **लागत** | मुफ़्त |

---

## 🚀 कैसे चलाएँ?

1. ऊपर दिए **Google Colab - Run** बटन पर क्लिक करें।
2. ऊपर वाले मेनू में **Runtime → Change runtime type → T4 GPU** चुनें और **Save** दबाएँ।
3. सेल क्रम से चलाएँ:
   - **चरण 1 (इंस्टॉलेशन):** हर सेशन में 1 बार चलाएँ (~1–2 मिनट)। T4 पर अपने-आप स्थिर `float32` और L4/A100 पर `bfloat16` चुनता है।
   - **चरण 2 (एक इमेज):** Play ▶ दबाएँ और कंप्यूटर से PNG/JPG/WEBP चुनें → 2x या 4x बड़ा PNG अपने-आप डाउनलोड होता है।
   - **चरण 3 (वीडियो):** कंप्यूटर से MP4/MOV/WEBM चुनें → 2x रिज़ॉल्यूशन + 2x FPS और मूल आवाज़ वाला MP4 मिलता है।
   - **चरण 4 (बोनस, कई इमेज):** कंप्यूटर से कई इमेज चुनें और एक ही ZIP में डाउनलोड करें।

---

## ⚙️ पैरामीटर गाइड

### इमेज पैरामीटर
| पैरामीटर | क्या काम करता है? | सुझाया गया मान |
|---|---|---|
| `yukleme_yontemi` | कंप्यूटर से नई फ़ाइल चुनें, उसी इमेज पर सेटिंग आज़माने के लिए `Son Yuklenen Gorseli Tekrar Kullan` (पिछली इमेज दोबारा इस्तेमाल करें) चुनें, या बाएँ पैनल का पाथ डालें। | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | इमेज कितनी गुना बड़ी हो (`4x` में 2x Steppe लगातार दो बार चलता है)। | `2x` या `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** बारीक चीज़ों (चेहरा, लिखावट, बनावट) में सबसे अच्छी गुणवत्ता देता है। | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` सबसे अच्छी गुणवत्ता वाला मुख्य मॉडल है; `20M` 10× छोटा और बहुत तेज़ है (4K→8K जैसे बड़े कामों के लिए)। | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | चाही गई शार्पनेस/बनावट (`0.0` मुलायम → `1.0` बहुत शार्प, `-1.0` ऑटोमैटिक)। | `0.90` या `-1.0` |
| `guidance` | Guidance की ताक़त (`1.0` सुरक्षित डिफ़ॉल्ट; `1.5–2.0` ज़्यादा साफ़ बनावट)। | `1.0` |
| `maks_giris_boyutu` | बहुत बड़ी फ़ोटो को 4x करते समय VRAM भरने से रोकता है (`0` = कोई सीमा नहीं)। | `1280` |

### वीडियो पैरामीटर
| पैरामीटर | क्या काम करता है? | सुझाया गया मान |
|---|---|---|
| `cozunurluk_2x` | चौड़ाई और ऊँचाई दोगुनी करता है (जैसे `480×832 → 960×1664`)। | चालू (`True`) |
| `fps_2x` | FPS दोगुना करता है (जैसे `16 FPS → 32 FPS`)। | चालू (`True`) |
| `temporal_window` | लंबे वीडियो को समय के हिस्सों में बाँटकर VRAM का इस्तेमाल स्थिर रखता है (`8–16` आदर्श)। | `12` |
| `maks_kare_sayisi` | मुफ़्त T4 पर मेमोरी/समय की सुरक्षा (`81 kare ≈ 5 sn @ 16fps`, यानी 81 फ़्रेम ≈ 5 सेकंड; सभी के लिए `0`)। | `81` |
| `maks_giris_kenari` | इनपुट वीडियो की लंबी भुजा की सीमा (T4 पर तेज़ी के लिए)। | `832` |
| `sesi_koru` | मूल वीडियो में आवाज़ हो तो FFmpeg से उसे आउटपुट MP4 में अपने-आप जोड़ता है। | चालू (`True`) |

---

## 🔧 समस्या समाधान

| त्रुटि / स्थिति | समाधान |
|---|---|
| `GPU algılanamadı` | ऊपर वाले मेनू में `Runtime > Change runtime type > T4 GPU` चुनें। |
| `CUDA out of memory` (इमेज) | `maks_giris_boyutu` को `1024` या `768` करें, या `2x` चुनें। |
| `CUDA out of memory` (वीडियो) | `maks_kare_sayisi` को `49`–`65` और `maks_giris_kenari` को `640` करें। |
| इमेज बहुत शार्प / बनावटी | `keskinlik_hff` को `0.75–0.85` के बीच या `-1.0` (ऑटोमैटिक) करें। |
| फ़ोन की फ़ोटो आड़ी आ गई | notebook `EXIF` दिशा अपने-आप ठीक करता है; फिर भी समस्या हो तो फ़ोटो को PNG में सहेजकर अपलोड करें। |

---

## 📜 लाइसेंस और स्रोत

- **Steppe कोड और weights:** MIT लाइसेंस — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **इस्तेमाल किए गए VAE:** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) और Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Colab notebook:** MIT लाइसेंस — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · हर शुक्रवार तुर्की समय 19:00 बजे AI समाचार और गाइड · ✉️ divingdeep.ai.tr@gmail.com*
