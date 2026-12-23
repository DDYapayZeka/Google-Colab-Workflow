[Türkçe](README.md) · [English](README.en.md) · **Deutsch** · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Zurück zur Colab-Sammlung](../README.de.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — Text zu Musik</h1>
  <p>Erzeugen Sie mit <b>Stable Audio 3</b> von Stability AI in Sekunden <b>Stereomusik mit 44,1 kHz</b> aus einem Text-Prompt — die <b>kostenlose Colab T4 GPU</b> genügt.</p>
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

> ℹ️ Beschriftungen und Meldungen im Notebook sind auf Türkisch. Diese Seite erklärt alle Schritte und Einstellungen auf Deutsch.

---

## 📋 Überblick

Führt das Modell **Stable Audio 3** von Stability AI auf der **kostenlosen GPU** von Google Colab aus. Ihr Text (Prompt) wird in Sekunden zu **Stereomusik mit 44,1 kHz**. Eine eigene GPU brauchen Sie nicht.

| Merkmal | Wert |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **Ausgabe** | 44.1 kHz stereo WAV / MP3 |
| **Länge** | Bis zu 384 Sekunden |
| **Token** | Kostenloses Hugging-Face-Read-Token erforderlich (gated model) |
| **Hardware** | Die kostenlose Colab T4 GPU genügt |
| **Kosten** | Kostenlos |

---

## 📺 Videoanleitung

In diesem Video zeige ich Schritt für Schritt, wie das Notebook funktioniert (auf Türkisch) 👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 So starten Sie es

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Die Modelle von Stable Audio 3 sind **gated** (Zugriffsfreigabe nötig). Das ist kostenlos, Sie müssen aber zustimmen:

1. **Lizenz akzeptieren:** Öffnen Sie https://huggingface.co/stabilityai/stable-audio-3-small-music und klicken Sie auf **"Agree and access repository"**.
2. **Token erstellen:** Erstellen Sie unter https://huggingface.co/settings/tokens ein Token mit **Read**-Berechtigung. Klicken Sie in Colab links auf das **Schlüsselsymbol** (Secrets), fügen Sie es unter dem Namen `HF_TOKEN` ein und schalten Sie **Notebook access** ein.
3. Wählen Sie **Runtime > Change runtime type > T4 GPU** und führen Sie die Zellen der Reihe nach aus.

> 💡 **Tipp:** Schreiben Sie den Prompt für gute Ergebnisse auf Englisch. Muster:
> `[Genre] + [Instrumente] + [Stimmung] + [Tempo/BPM] + [Klangtextur]`
> Beispiel: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 Fehlerbehebung

| Fehler | Lösung |
|---|---|
| `401 / GatedRepoError` | Lizenz auf der Modellseite akzeptieren; das Token braucht READ- und Gated-Zugriff |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"`, danach **Restart session** |
| `CUDA out of memory` | `SECONDS` und `STEPS` senken; das Modell `small-music` verwenden; Runtime neu starten |
| `No module named 'stable_audio_tools'` | Die 2. Zelle erneut ausführen, danach Restart session |
| Ausgabe ist stumm/leer | `CFG` zwischen 6 und 8 halten, `STEPS` >= 50 setzen, den Prompt ausführlicher schreiben |
| flash-attn-Warnung | Harmlos; es wird PyTorch SDPA verwendet |

---

## 📜 Lizenz und kommerzielle Nutzung

Die erzeugten Audiodateien fallen unter die **Stability AI Community License**. Für private Nutzung und Organisationen mit einem Jahresumsatz unter 1 Million Dollar ist sie kostenlos. Prüfen Sie die Lizenz für Ihren Fall, bevor Sie die Musik in Videos verwenden:
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

Die Notebooks in diesem Repository stehen unter der **MIT-Lizenz**: Sie dürfen sie frei nutzen, weitergeben und ändern.

---

*Derine Dalıyoruz: Yapay Zeka · KI-News und Anleitungen jeden Freitag um 19:00 Uhr türkischer Zeit · ✉️ divingdeep.ai.tr@gmail.com*
