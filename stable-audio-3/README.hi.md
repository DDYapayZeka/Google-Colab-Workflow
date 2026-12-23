[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · **हिन्दी** · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← पूरे Colab संग्रह पर लौटें](../README.hi.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — टेक्स्ट से संगीत</h1>
  <p>Stability AI के <b>Stable Audio 3</b> मॉडल से टेक्स्ट (prompt) के ज़रिए कुछ ही सेकंड में <b>44.1 kHz स्टीरियो संगीत</b> बनाएँ — <b>मुफ़्त Colab T4 GPU</b> काफ़ी है।</p>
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

> ℹ️ notebook के अंदर के लेबल और संदेश तुर्की में हैं। यह पेज सभी चरणों और सेटिंग्स को हिन्दी में समझाता है।

---

## 📋 एक नज़र में

Stability AI के **Stable Audio 3** मॉडल को Google Colab के **मुफ़्त GPU** पर चलाता है। आपका लिखा टेक्स्ट (prompt) कुछ ही सेकंड में **44.1 kHz स्टीरियो संगीत** बन जाता है। अपने कंप्यूटर में GPU होना ज़रूरी नहीं।

| विशेषता | मान |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **आउटपुट** | 44.1 kHz stereo WAV / MP3 |
| **अवधि** | 384 सेकंड तक |
| **Token** | मुफ़्त Hugging Face Read Token ज़रूरी (gated model) |
| **हार्डवेयर** | मुफ़्त Colab T4 GPU काफ़ी है |
| **लागत** | मुफ़्त |

---

## 📺 वीडियो गाइड

इस notebook का इस्तेमाल मैंने इस वीडियो में चरण-दर-चरण समझाया है (तुर्की में) 👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 कैसे चलाएँ?

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Stable Audio 3 मॉडल **gated** हैं (पहुँच की अनुमति चाहिए)। यह मुफ़्त है, पर शर्तें स्वीकार करना ज़रूरी है:

1. **लाइसेंस स्वीकार करें:** https://huggingface.co/stabilityai/stable-audio-3-small-music पेज पर जाकर **"Agree and access repository"** पर क्लिक करें।
2. **Token बनाएँ:** https://huggingface.co/settings/tokens पर **Read** अनुमति वाला token बनाएँ। Colab में बाईं ओर **चाबी के आइकन** (Secrets) पर क्लिक करें, उसे `HF_TOKEN` नाम से चिपकाएँ और **Notebook access** चालू करें।
3. **Runtime > Change runtime type > T4 GPU** चुनें और सेल क्रम से चलाएँ।

> 💡 **सलाह:** अच्छे नतीजे के लिए prompt अंग्रेज़ी में लिखें। पैटर्न:
> `[शैली] + [वाद्य यंत्र] + [मूड] + [टेम्पो/BPM] + [रिकॉर्डिंग का टेक्सचर]`
> उदाहरण: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 समस्या समाधान

| त्रुटि | समाधान |
|---|---|
| `401 / GatedRepoError` | मॉडल पेज पर लाइसेंस स्वीकार करें; token में READ और gated पहुँच हो |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"` और फिर **Restart session** |
| `CUDA out of memory` | `SECONDS` और `STEPS` घटाएँ; `small-music` मॉडल इस्तेमाल करें; Runtime दोबारा शुरू करें |
| `No module named 'stable_audio_tools'` | दूसरा (2.) सेल फिर से चलाएँ, उसके बाद Restart session |
| आउटपुट में आवाज़ नहीं/ख़ाली | `CFG` को 6 से 8 के बीच रखें, `STEPS` >= 50 करें और prompt को विस्तार से लिखें |
| flash-attn चेतावनी | कोई नुकसान नहीं; इसकी जगह PyTorch SDPA इस्तेमाल होता है |

---

## 📜 लाइसेंस और व्यावसायिक इस्तेमाल

बना हुआ ऑडियो **Stability AI Community License** के अंतर्गत आता है। निजी इस्तेमाल और 1 मिलियन डॉलर से कम सालाना आय वाले संगठनों के लिए यह मुफ़्त है। अपने वीडियो में इस्तेमाल करने से पहले अपनी स्थिति के लिए लाइसेंस जाँच लें:
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

इस रिपॉज़िटरी के notebook **MIT लाइसेंस** के तहत हैं: अपनी इच्छा से इस्तेमाल करें, बाँटें और बदलें।

---

*Derine Dalıyoruz: Yapay Zeka · हर शुक्रवार तुर्की समय 19:00 बजे AI समाचार और गाइड · ✉️ divingdeep.ai.tr@gmail.com*
