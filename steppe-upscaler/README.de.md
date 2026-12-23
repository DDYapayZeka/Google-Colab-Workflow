[Türkçe](README.md) · [English](README.en.md) · **Deutsch** · [Español](README.es.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Zurück zur Colab-Sammlung](../README.de.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — 2x / 4x Upscaler für Bild & Video</h1>
  <p><b>Generatives Latent-Upscaling in einem Schritt:</b> 2x/4x für Bilder, 2x Auflösung + 2x FPS für Videos — auf der <b>kostenlosen Colab T4 GPU</b>, ohne ComfyUI/Drive/Token.</p>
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

> ℹ️ Beschriftungen und Meldungen im Notebook sind auf Türkisch. Diese Seite erklärt alle Schritte und Einstellungen auf Deutsch.

---

## 📋 Überblick

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** ist eine Familie kleiner, sehr schneller generativer Modelle, die anders als klassische Pixel-Upscaler direkt im **latenten VAE-Raum** arbeiten. Verlorene feine Texturen (Haare, Augen, Stoff, Schrift, Blätter usw.) werden in **einem einzigen Schritt** neu erzeugt, ohne zweiten Diffusions-/Hires-Fix-Durchlauf und ohne Prompt.

| Merkmal | Wert |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **Bild-Upscaling** | 2x oder 4x (verkettet 2x → 2x), verlustfreies PNG + Vorher/Nachher-Vergleich |
| **Video-Upscaling** | 2x Auflösung und/oder 2x FPS (Zwischenbilder), der Originalton bleibt erhalten |
| **Verwendete Modelle** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | Nichts davon nötig — Sie laden direkt vom eigenen Computer hoch und wieder herunter |
| **Hardware** | Die kostenlose Google Colab **T4 GPU** genügt (auf L4 / A100 mit nativem BF16 deutlich schneller) |
| **Kosten** | Kostenlos |

---

## 🚀 So starten Sie es

1. Klicken Sie oben auf den Button **Google Colab - Run**.
2. Wählen Sie im oberen Menü **Runtime → Change runtime type → T4 GPU** und klicken Sie auf **Save**.
3. Führen Sie die Zellen der Reihe nach aus:
   - **Schritt 1 (Installation):** einmal pro Sitzung (~1–2 Min.). Wählt auf T4 automatisch das stabile `float32`, auf L4/A100 `bfloat16`.
   - **Schritt 2 (einzelnes Bild):** Drücken Sie Play ▶ und wählen Sie ein PNG/JPG/WEBP von Ihrem Computer → das 2x oder 4x vergrößerte PNG wird automatisch heruntergeladen.
   - **Schritt 3 (Video):** Wählen Sie ein MP4/MOV/WEBM von Ihrem Computer → Sie erhalten ein MP4 mit 2x Auflösung + 2x FPS und Originalton.
   - **Schritt 4 (Bonus, mehrere Bilder):** Wählen Sie mehrere Bilder aus und laden Sie sie als eine ZIP-Datei herunter.

---

## ⚙️ Parameterübersicht

### Bildparameter
| Parameter | Wozu dient er? | Empfohlener Wert |
|---|---|---|
| `yukleme_yontemi` | Wählen Sie eine neue Datei vom Computer, `Son Yuklenen Gorseli Tekrar Kullan` (letztes Bild erneut verwenden), um Einstellungen am selben Bild zu testen, oder geben Sie einen Pfad aus der linken Leiste ein. | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | Vergrößerungsfaktor (`4x` wendet 2x Steppe zweimal nacheinander an). | `2x` oder `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** liefert bei feinen Details (Gesicht, Schrift, Textur) die höchste Qualität. | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` ist das Hauptmodell mit der besten Qualität; `20M` ist 10× kleiner und sehr schnell (für große Aufgaben wie 4K→8K). | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | Gewünschte Schärfe/Textur (`0.0` weich → `1.0` sehr scharf, `-1.0` automatisch). | `0.90` oder `-1.0` |
| `guidance` | Stärke der Führung (`1.0` sicherer Standard; `1.5–2.0` deutlichere Textur). | `1.0` |
| `maks_giris_boyutu` | Verhindert VRAM-Überlauf bei 4x mit sehr großen Fotos (`0` = unbegrenzt). | `1280` |

### Videoparameter
| Parameter | Wozu dient er? | Empfohlener Wert |
|---|---|---|
| `cozunurluk_2x` | Verdoppelt Breite und Höhe (z. B. `480×832 → 960×1664`). | Ein (`True`) |
| `fps_2x` | Verdoppelt die FPS (z. B. `16 FPS → 32 FPS`). | Ein (`True`) |
| `temporal_window` | Teilt lange Videos in Zeitfenster und hält so den VRAM-Verbrauch konstant (`8–16` ist ideal). | `12` |
| `maks_kare_sayisi` | Speicher-/Zeitschutz auf der kostenlosen T4 (`81 kare ≈ 5 sn @ 16fps`, also 81 Bilder ≈ 5 s; `0` für alle). | `81` |
| `maks_giris_kenari` | Grenze für die lange Kante des Eingangsvideos (für Tempo auf der T4). | `832` |
| `sesi_koru` | Hat das Originalvideo eine Tonspur, wird sie per FFmpeg automatisch in das MP4 übernommen. | Ein (`True`) |

---

## 🔧 Fehlerbehebung

| Fehler / Situation | Lösung |
|---|---|
| `GPU algılanamadı` | Wählen Sie im oberen Menü `Runtime > Change runtime type > T4 GPU`. |
| `CUDA out of memory` (Bild) | Setzen Sie `maks_giris_boyutu` auf `1024` oder `768` oder wählen Sie `2x`. |
| `CUDA out of memory` (Video) | Setzen Sie `maks_kare_sayisi` auf `49`–`65` und `maks_giris_kenari` auf `640`. |
| Bild zu scharf / künstlich | Setzen Sie `keskinlik_hff` auf `0.75–0.85` oder `-1.0` (automatisch). |
| Handyfoto liegt auf der Seite | Das Notebook korrigiert die `EXIF`-Ausrichtung automatisch; falls es trotzdem auftritt, speichern Sie das Foto als PNG und laden dieses hoch. |

---

## 📜 Lizenz und Quellen

- **Code & Gewichte von Steppe:** MIT-Lizenz — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **Verwendete VAEs:** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) und Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Colab-Notebook:** MIT-Lizenz — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · KI-News und Anleitungen jeden Freitag um 19:00 Uhr türkischer Zeit · ✉️ divingdeep.ai.tr@gmail.com*
