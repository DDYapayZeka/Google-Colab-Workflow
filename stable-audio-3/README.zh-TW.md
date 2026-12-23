[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · **繁體中文**

[← 返回 Colab 合輯](../README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — 文字生成音樂</h1>
  <p>使用 Stability AI 的 <b>Stable Audio 3</b> 模型，幾秒內即可從文字（prompt）生成 <b>44.1 kHz 立體聲音樂</b> — <b>免費的 Colab T4 GPU</b> 就足夠。</p>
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

> ℹ️ notebook 內的標籤和提示訊息為土耳其文。本頁用中文說明全部步驟和設定。

---

## 📋 概覽

在 Google Colab 的**免費 GPU** 上執行 Stability AI 的 **Stable Audio 3** 模型。您輸入的文字（prompt）會在幾秒內變成 **44.1 kHz 立體聲音樂**。自己的電腦無需配備 GPU。

| 項目 | 內容 |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **輸出** | 44.1 kHz stereo WAV / MP3 |
| **時長** | 最長 384 秒 |
| **Token** | 需要免費的 Hugging Face Read Token（gated model） |
| **硬體** | 免費的 Colab T4 GPU 即可 |
| **費用** | 免費 |

---

## 📺 影片教學

我在這個影片中逐步講解了此 notebook 的用法（土耳其文）👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 如何執行？

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Stable Audio 3 模型為 **gated**（需要存取許可）。免費，但必須先同意條款：

1. **接受授權條款：** 開啟 https://huggingface.co/stabilityai/stable-audio-3-small-music ，點選 **"Agree and access repository"**。
2. **建立 token：** 在 https://huggingface.co/settings/tokens 建立具有 **Read** 權限的 token。在 Colab 中點選左側的**鑰匙圖示**（Secrets），以 `HF_TOKEN` 為名貼上，並開啟 **Notebook access**。
3. 選擇 **Runtime > Change runtime type > T4 GPU**，然後按順序執行儲存格。

> 💡 **提示：** 用英文寫 prompt 效果更好。格式：
> `[風格] + [樂器] + [情緒] + [速度/BPM] + [錄音質感]`
> 範例：`warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 故障排除

| 錯誤 | 解決方法 |
|---|---|
| `401 / GatedRepoError` | 在模型頁面接受授權條款；token 需具備 READ 權限和 gated 存取權限 |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"`，然後 **Restart session** |
| `CUDA out of memory` | 降低 `SECONDS` 和 `STEPS`；使用 `small-music` 模型；重新啟動 Runtime |
| `No module named 'stable_audio_tools'` | 重新執行第 2 個儲存格，然後 Restart session |
| 輸出無聲/為空 | 將 `CFG` 保持在 6-8 之間，`STEPS` 設為 >= 50，並豐富 prompt |
| flash-attn 警告 | 無影響；會改用 PyTorch SDPA |

---

## 📜 授權條款與商業使用

生成的音訊受 **Stability AI Community License** 約束。個人使用以及年收入低於 100 萬美元的機構可免費使用。在影片中使用前，請根據自己的情況查看授權條款：
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

本儲存庫中的 notebook 採用 **MIT 授權條款**，您可以自由使用、分發和修改。

---

*Derine Dalıyoruz: Yapay Zeka · 每週五土耳其時間 19:00 發布 AI 新聞和教學 · ✉️ divingdeep.ai.tr@gmail.com*
