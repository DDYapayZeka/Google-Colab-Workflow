[Türkçe](README.md) · [English](README.en.md) · **Deutsch** · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>Unzensierte, quelloffene und kostenlose KI-Workflows</b> — eine Sammlung fertiger Notebooks, die auf den kostenlosen GPUs von Google Colab laufen, für alle ohne eigene starke GPU.</p>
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

> Die offizielle Google-Colab-Sammlung des Kanals **Derine Dalıyoruz: Yapay Zeka**. Jedes Tool hat **einen eigenen Ordner und eine ausführliche Anleitung**; lesen Sie zuerst die Seite des Tools oder öffnen Sie es über die Tabelle unten mit einem Klick in Colab.

> ℹ️ Beschriftungen und Meldungen im Notebook sind auf Türkisch. Diese Seite erklärt alle Schritte und Einstellungen auf Deutsch.

---

## 📚 Colab-Katalog

| Tool | Kategorie | Was macht es? | Token / Voraussetzung | Seite des Tools | In Colab öffnen |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | Bild & Video | **2x / 4x Bildvergrößerung** und **Video-Upscaling mit 2x Auflösung + 2x FPS** in einem einzigen Schritt (FLUX.2 & Wan 2.1 VAE) | Kein Token / Drive nötig (T4 GPU) | [📖 Details](steppe-upscaler/README.de.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | Musik / Audio | Erzeugt aus Text **Stereomusik mit 44,1 kHz** mit **Stable Audio 3** von Stability AI ([📺 Video](https://youtu.be/GXMSZlWhkjk)) | Kostenloses HF-Token (T4 GPU) | [📖 Details](stable-audio-3/README.de.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 Zum ersten Mal hier? (Wo klicke ich?)

Sie haben Google Colab oder GitHub noch nie benutzt? Kein Problem: In **4 einfachen Schritten** läuft alles, ohne ein Programm zu installieren:

1. **Colab öffnen:** Klicken Sie in der Tabelle oben rechts neben dem gewünschten Tool auf den orangefarbenen Button **`Colab | Open`** *(wenn Sie zuerst mehr lesen möchten, auf **`📖 Details`**)*.
2. **Mit dem Google-Konto anmelden:** Melden Sie sich oben rechts auf der Colab-Seite mit Ihrem Gmail-Konto an *(völlig kostenlos)*.
3. **Kostenlose GPU (Grafikkarte) einschalten:** Folgen Sie im oberen Menü von Colab diesem Weg:
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **Die `▶`-Buttons (Play) der Reihe nach drücken:** Klicken Sie links neben den Schritten (`Adım 1` = Schritt 1, `Adım 2` = Schritt 2 ...) von oben nach unten auf **`▶`**.
   - Erscheint beim ersten Start das Fenster *"Warning: This notebook was not authored by Google"*, klicken Sie auf **`Run anyway`**.
   - Die erste Zelle (Installation) dauert 1–2 Minuten; danach wird das drehende Symbol zu einem grünen Haken (✅) und Sie können mit dem nächsten Schritt weitermachen.

> 💡 **Kurzer Tipp:** Beenden Sie die Sitzung am Ende über **`Runtime → Disconnect and delete runtime`**, damit Ihr kostenloses GPU-Kontingent nicht unnötig verbraucht wird.

---

## 🗂️ Ordnerstruktur

Jedes Tool liegt unabhängig in seinem eigenen Ordner:

```text
Google-Colab-Workflow/
├── README.md                              ← Diese Katalogseite
├── steppe-upscaler/
│   ├── README.md                          ← Seite zu Steppe AI mit Parameterübersicht
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Colab-Notebook zu Steppe AI
└── stable-audio-3/
    ├── README.md                          ← Seite zu Stable Audio 3 mit Video und Installation
    └── Stable_Audio_3_DD_YZ.ipynb         ← Colab-Notebook zu Stable Audio 3
```

> ℹ️ *Hinweis: Die Datei `Stable_Audio_3_DD_YZ.ipynb` im Hauptordner bleibt erhalten, damit der direkte Colab-Link aus einer früheren YouTube-Beschreibung weiter funktioniert.*

---

## 📜 Lizenz

Die Notebooks in diesem Repository (Verbindungscode) stehen unter der **MIT-Lizenz**: Sie dürfen sie frei nutzen, teilen und weiterentwickeln. Die Lizenz jedes Modells steht auf der `README.md`-Seite im jeweiligen Ordner.

---

## 📬 Kontakt und Community

- 📺 **YouTube:** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(KI-News und Anleitungen jeden Freitag um 19:00 Uhr türkischer Zeit)*
- 💬 Wenn Sie nicht weiterkommen, schreiben Sie einen Kommentar unter das Video oder öffnen Sie in diesem Repository ein **Issue**.
- ✉️ **E-Mail:** divingdeep.ai.tr@gmail.com
