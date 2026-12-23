[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · **简体中文** · [繁體中文](README.zh-TW.md)

[← 返回 Colab 合集](../README.zh-CN.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — 文字生成音乐</h1>
  <p>使用 Stability AI 的 <b>Stable Audio 3</b> 模型，几秒内即可从文字（prompt）生成 <b>44.1 kHz 立体声音乐</b> — <b>免费的 Colab T4 GPU</b> 就足够。</p>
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

> ℹ️ notebook 内的标签和提示信息为土耳其语。本页用中文说明全部步骤和设置。

---

## 📋 概览

在 Google Colab 的**免费 GPU** 上运行 Stability AI 的 **Stable Audio 3** 模型。您输入的文字（prompt）会在几秒内变成 **44.1 kHz 立体声音乐**。自己的电脑无需配备 GPU。

| 项目 | 内容 |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **输出** | 44.1 kHz stereo WAV / MP3 |
| **时长** | 最长 384 秒 |
| **Token** | 需要免费的 Hugging Face Read Token（gated model） |
| **硬件** | 免费的 Colab T4 GPU 即可 |
| **费用** | 免费 |

---

## 📺 视频教程

我在这个视频中逐步讲解了此 notebook 的用法（土耳其语）👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 如何运行？

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Stable Audio 3 模型为 **gated**（需要访问许可）。免费，但必须先同意条款：

1. **接受许可证：** 打开 https://huggingface.co/stabilityai/stable-audio-3-small-music ，点击 **"Agree and access repository"**。
2. **创建 token：** 在 https://huggingface.co/settings/tokens 创建具有 **Read** 权限的 token。在 Colab 中点击左侧的**钥匙图标**（Secrets），以 `HF_TOKEN` 为名粘贴，并开启 **Notebook access**。
3. 选择 **Runtime > Change runtime type > T4 GPU**，然后按顺序运行单元格。

> 💡 **提示：** 用英语写 prompt 效果更好。格式：
> `[风格] + [乐器] + [情绪] + [速度/BPM] + [录音质感]`
> 示例：`warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 故障排除

| 错误 | 解决方法 |
|---|---|
| `401 / GatedRepoError` | 在模型页面接受许可证；token 需具备 READ 权限和 gated 访问权限 |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"`，然后 **Restart session** |
| `CUDA out of memory` | 降低 `SECONDS` 和 `STEPS`；使用 `small-music` 模型；重启 Runtime |
| `No module named 'stable_audio_tools'` | 重新运行第 2 个单元格，然后 Restart session |
| 输出无声/为空 | 将 `CFG` 保持在 6-8 之间，`STEPS` 设为 >= 50，并丰富 prompt |
| flash-attn 警告 | 无影响；会改用 PyTorch SDPA |

---

## 📜 许可证与商业使用

生成的音频受 **Stability AI Community License** 约束。个人使用以及年收入低于 100 万美元的机构可免费使用。在视频中使用前，请根据自己的情况查看许可证：
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

本仓库中的 notebook 采用 **MIT 许可证**，您可以自由使用、分发和修改。

---

*Derine Dalıyoruz: Yapay Zeka · 每周五土耳其时间 19:00 发布 AI 新闻和教程 · ✉️ divingdeep.ai.tr@gmail.com*
