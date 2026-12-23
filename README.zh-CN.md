[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · **简体中文** · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>无审查、开源、免费的 AI 工作流</b> — 可直接在 Google Colab 免费 GPU 上运行的 notebook 合集，适合没有高性能 GPU 的用户。</p>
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

> **Derine Dalıyoruz: Yapay Zeka** 频道的官方 Google Colab 合集。每个工具都有**自己的文件夹和详细指南**；您可以先阅读工具页面，也可以通过下表一键在 Colab 中打开。

> ℹ️ notebook 内的标签和提示信息为土耳其语。本页用中文说明全部步骤和设置。

---

## 📚 Colab 目录

| 工具 | 类别 | 功能 | Token / 要求 | 工具页面 | 在 Colab 中打开 |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | 图像和视频 | 一步完成 **2x / 4x 图像放大**和 **2x 分辨率 + 2x FPS 视频放大**（FLUX.2 & Wan 2.1 VAE） | 无需 Token / Drive（T4 GPU） | [📖 详情](steppe-upscaler/README.zh-CN.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | 音乐 / 音频 | 使用 Stability AI 的 **Stable Audio 3** 从文字生成 **44.1 kHz 立体声音乐**（[📺 视频](https://youtu.be/GXMSZlWhkjk)） | 免费 HF Token（T4 GPU） | [📖 详情](stable-audio-3/README.zh-CN.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 第一次使用？（该点哪里？）

从未用过 Google Colab 或 GitHub 也不用担心，无需在电脑上安装任何程序，只需 **4 个简单步骤**：

1. **打开 Colab：** 在上表中点击所需工具右侧的橙色 **`Colab | Open`** 按钮 *（如果想先了解详情，请点击 **`📖 详情`**）*。
2. **用 Google 账号登录：** 在打开的 Google Colab 页面右上角用 Gmail 账号登录 *（完全免费）*。
3. **开启免费 GPU（显卡）：** 在 Colab 顶部菜单中依次选择：
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **按顺序点击 `▶`（播放）按钮：** 从上到下依次点击各步骤（`Adım 1` = 第 1 步，`Adım 2` = 第 2 步……）左侧的 **`▶`** 按钮。
   - 首次运行时如果弹出 *"Warning: This notebook was not authored by Google"* 窗口，请点击 **`Run anyway`**。
   - 第一个单元格（安装）需要 1–2 分钟；完成后，旋转图标会变成绿色对勾（✅），即可进入下一步。

> 💡 **小提示：** 用完后请通过 **`Runtime → Disconnect and delete runtime`** 关闭会话，以免浪费免费 GPU 额度。

---

## 🗂️ 文件夹结构

每个工具都独立存放在自己的文件夹中：

```text
Google-Colab-Workflow/
├── README.md                              ← 本目录页面
├── steppe-upscaler/
│   ├── README.md                          ← Steppe AI 页面与参数指南
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Steppe AI Colab notebook
└── stable-audio-3/
    ├── README.md                          ← Stable Audio 3 页面、视频与安装
    └── Stable_Audio_3_DD_YZ.ipynb         ← Stable Audio 3 Colab notebook
```

> ℹ️ *注：保留根目录中的 `Stable_Audio_3_DD_YZ.ipynb` 文件，是为了让以前 YouTube 视频说明中的 Colab 直达链接继续有效。*

---

## 📜 许可证

本仓库中的 notebook（粘合代码）采用 **MIT 许可证**，您可以自由使用、分享和改进。各模型的许可证见相应文件夹中的 `README.md` 页面。

---

## 📬 联系与社区

- 📺 **YouTube：** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *（每周五土耳其时间 19:00 发布 AI 新闻和教程）*
- 💬 遇到问题时，请在视频下方留言，或在本仓库中提交 **Issue**。
- ✉️ **电子邮件：** divingdeep.ai.tr@gmail.com
