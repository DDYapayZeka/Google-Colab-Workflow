[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · **हिन्दी** · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>बिना सेंसर वाले, ओपन सोर्स और मुफ़्त AI workflow</b> — Google Colab के मुफ़्त GPU पर चलने वाले तैयार notebook का संग्रह, उनके लिए जिनके पास ताक़तवर GPU नहीं है।</p>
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

> **Derine Dalıyoruz: Yapay Zeka** चैनल का आधिकारिक Google Colab संग्रह। हर टूल का **अपना फ़ोल्डर और विस्तृत गाइड** है; पहले टूल का पेज पढ़ें या नीचे की तालिका से एक क्लिक में सीधे Colab में खोलें।

> ℹ️ notebook के अंदर के लेबल और संदेश तुर्की में हैं। यह पेज सभी चरणों और सेटिंग्स को हिन्दी में समझाता है।

---

## 📚 Colab सूची

| टूल | श्रेणी | क्या करता है? | Token / ज़रूरतें | टूल का पेज | Colab में खोलें |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | इमेज और वीडियो | एक ही चरण में **2x / 4x इमेज बड़ी करना** और **2x रिज़ॉल्यूशन + 2x FPS वीडियो upscale** (FLUX.2 & Wan 2.1 VAE) | Token / Drive की ज़रूरत नहीं (T4 GPU) | [📖 जानकारी](steppe-upscaler/README.hi.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | संगीत / ऑडियो | Stability AI के **Stable Audio 3** से टेक्स्ट से **44.1 kHz स्टीरियो संगीत** बनाना ([📺 वीडियो](https://youtu.be/GXMSZlWhkjk)) | मुफ़्त HF Token (T4 GPU) | [📖 जानकारी](stable-audio-3/README.hi.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 पहली बार इस्तेमाल कर रहे हैं? (कहाँ क्लिक करूँ?)

अगर आपने पहले कभी Google Colab या GitHub इस्तेमाल नहीं किया, तो चिंता न करें। कोई प्रोग्राम इंस्टॉल किए बिना **4 आसान चरणों** में सब चल जाता है:

1. **Colab खोलें:** ऊपर की तालिका में अपने टूल के दाईं ओर नारंगी **`Colab | Open`** बटन पर क्लिक करें *(पहले जानकारी पढ़नी हो तो **`📖 जानकारी`** पर क्लिक करें)*।
2. **Google खाते से साइन इन करें:** खुले Google Colab पेज पर ऊपर दाईं ओर अपने Gmail खाते से साइन इन करें *(पूरी तरह मुफ़्त)*।
3. **मुफ़्त GPU (ग्राफ़िक्स कार्ड) चालू करें:** Colab के ऊपर वाले मेनू में यह रास्ता अपनाएँ:
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **`▶` (Play) बटन क्रम से दबाएँ:** हर चरण (`Adım 1` = चरण 1, `Adım 2` = चरण 2...) के बाईं ओर के **`▶`** बटन पर ऊपर से नीचे क्लिक करें।
   - पहली बार चलाने पर *"Warning: This notebook was not authored by Google"* विंडो आए, तो **`Run anyway`** पर क्लिक करें।
   - पहला सेल (इंस्टॉलेशन) 1–2 मिनट लेता है; पूरा होने पर घूमता आइकन हरे टिक (✅) में बदल जाता है और आप अगले चरण पर जा सकते हैं।

> 💡 **छोटी सलाह:** काम पूरा होने पर मुफ़्त GPU कोटा बचाने के लिए **`Runtime → Disconnect and delete runtime`** से सेशन बंद करें।

---

## 🗂️ फ़ोल्डर की संरचना

हर टूल अपने अलग फ़ोल्डर में रखा गया है:

```text
Google-Colab-Workflow/
├── README.md                              ← यह सूची वाला पेज
├── steppe-upscaler/
│   ├── README.md                          ← Steppe AI का पेज और पैरामीटर गाइड
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Steppe AI Colab notebook
└── stable-audio-3/
    ├── README.md                          ← Stable Audio 3 का पेज, वीडियो और इंस्टॉलेशन
    └── Stable_Audio_3_DD_YZ.ipynb         ← Stable Audio 3 Colab notebook
```

> ℹ️ *ध्यान दें: मुख्य फ़ोल्डर की `Stable_Audio_3_DD_YZ.ipynb` फ़ाइल इसलिए रखी गई है ताकि पुराने YouTube विवरण का सीधा Colab लिंक काम करता रहे।*

---

## 📜 लाइसेंस

इस रिपॉज़िटरी के notebook (जोड़ने वाला कोड) **MIT लाइसेंस** के तहत हैं: इन्हें अपनी इच्छा से इस्तेमाल करें, साझा करें और बेहतर बनाएँ। हर मॉडल का लाइसेंस उसके फ़ोल्डर के `README.md` पेज पर दिया गया है।

---

## 📬 संपर्क और कम्युनिटी

- 📺 **YouTube:** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(हर शुक्रवार तुर्की समय 19:00 बजे AI समाचार और गाइड)*
- 💬 कहीं अटकें तो वीडियो के नीचे टिप्पणी करें या इस रिपॉज़िटरी में **Issue** खोलें।
- ✉️ **ईमेल:** divingdeep.ai.tr@gmail.com
