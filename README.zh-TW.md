[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · **繁體中文**

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>無審查、開放原始碼、免費的 AI 工作流程</b> — 可直接在 Google Colab 免費 GPU 上執行的 notebook 合輯，適合沒有高效能 GPU 的使用者。</p>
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

> **Derine Dalıyoruz: Yapay Zeka** 頻道的官方 Google Colab 合輯。每個工具都有**自己的資料夾和詳細指南**；您可以先閱讀工具頁面，也可以透過下表一鍵在 Colab 中開啟。

> ℹ️ notebook 內的標籤和提示訊息為土耳其文。本頁用中文說明全部步驟和設定。

---

## 📚 Colab 目錄

| 工具 | 類別 | 功能 | Token / 要求 | 工具頁面 | 在 Colab 中開啟 |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | 圖片和影片 | 一步完成 **2x / 4x 圖片放大**和 **2x 解析度 + 2x FPS 影片放大**（FLUX.2 & Wan 2.1 VAE） | 無需 Token / Drive（T4 GPU） | [📖 詳情](steppe-upscaler/README.zh-TW.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | 音樂 / 音訊 | 使用 Stability AI 的 **Stable Audio 3** 從文字生成 **44.1 kHz 立體聲音樂**（[📺 影片](https://youtu.be/GXMSZlWhkjk)） | 免費 HF Token（T4 GPU） | [📖 詳情](stable-audio-3/README.zh-TW.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 第一次使用？（該點哪裡？）

從未用過 Google Colab 或 GitHub 也不用擔心，無需在電腦上安裝任何程式，只需 **4 個簡單步驟**：

1. **開啟 Colab：** 在上表中點選所需工具右側的橙色 **`Colab | Open`** 按鈕 *（如果想先了解詳情，請點選 **`📖 詳情`**）*。
2. **用 Google 帳號登入：** 在開啟的 Google Colab 頁面右上角用 Gmail 帳號登入 *（完全免費）*。
3. **開啟免費 GPU（顯示卡）：** 在 Colab 頂部選單中依次選擇：
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **按順序點選 `▶`（播放）按鈕：** 從上到下依次點選各步驟（`Adım 1` = 第 1 步，`Adım 2` = 第 2 步……）左側的 **`▶`** 按鈕。
   - 首次執行時如果彈出 *"Warning: This notebook was not authored by Google"* 視窗，請點選 **`Run anyway`**。
   - 第一個儲存格（安裝）需要 1–2 分鐘；完成後，旋轉圖示會變成綠色勾號（✅），即可進入下一步。

> 💡 **小提示：** 用完後請透過 **`Runtime → Disconnect and delete runtime`** 關閉工作階段，以免浪費免費 GPU 額度。

---

## 🗂️ 資料夾結構

每個工具都獨立存放在自己的資料夾中：

```text
Google-Colab-Workflow/
├── README.md                              ← 本目錄頁面
├── steppe-upscaler/
│   ├── README.md                          ← Steppe AI 頁面與參數指南
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Steppe AI Colab notebook
└── stable-audio-3/
    ├── README.md                          ← Stable Audio 3 頁面、影片與安裝
    └── Stable_Audio_3_DD_YZ.ipynb         ← Stable Audio 3 Colab notebook
```

> ℹ️ *註：保留根目錄中的 `Stable_Audio_3_DD_YZ.ipynb` 檔案，是為了讓以前 YouTube 影片說明中的 Colab 直達連結繼續有效。*

---

## 📜 授權條款

本儲存庫中的 notebook（串接程式碼）採用 **MIT 授權條款**，您可以自由使用、分享和改進。各模型的授權條款見相應資料夾中的 `README.md` 頁面。

---

## 📬 聯絡與社群

- 📺 **YouTube：** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *（每週五土耳其時間 19:00 發布 AI 新聞和教學）*
- 💬 遇到問題時，請在影片下方留言，或在本儲存庫中提交 **Issue**。
- ✉️ **電子郵件：** divingdeep.ai.tr@gmail.com
