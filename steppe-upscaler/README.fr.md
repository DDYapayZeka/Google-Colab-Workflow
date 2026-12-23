[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · **Français** · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Retour à la collection Colab](../README.fr.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — Upscaler 2x / 4x pour images et vidéos</h1>
  <p><b>Upscaling latent génératif en une seule étape :</b> 2x/4x pour les images, 2x résolution + 2x FPS pour les vidéos — sur le <b>GPU T4 gratuit de Colab</b>, sans ComfyUI/Drive/token.</p>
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

> ℹ️ Les libellés et messages du notebook sont en turc. Cette page explique en français toutes les étapes et tous les réglages.

---

## 📋 Aperçu

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** est une famille de petits modèles génératifs très rapides qui, contrairement aux agrandisseurs de pixels classiques, travaillent directement dans l'**espace latent du VAE**. Les textures fines perdues (cheveux, yeux, tissu, texte, feuilles, etc.) sont recréées en **une seule étape**, sans deuxième passe de diffusion/hires-fix ni prompt.

| Caractéristique | Valeur |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **Upscale d'image** | 2x ou 4x (enchaînement 2x → 2x), PNG sans perte + comparaison avant/après |
| **Upscale vidéo** | 2x résolution et/ou 2x FPS (images intermédiaires), le son d'origine est conservé |
| **Modèles utilisés** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | Aucun n'est nécessaire : envoi et téléchargement directs depuis votre ordinateur |
| **Matériel** | Le **T4 GPU** gratuit de Google Colab suffit (bien plus rapide sur L4 / A100 en BF16 natif) |
| **Coût** | Gratuit |

---

## 🚀 Comment le lancer ?

1. Cliquez sur le bouton **Google Colab - Run** ci-dessus.
2. Dans le menu supérieur, choisissez **Runtime → Change runtime type → T4 GPU** et cliquez sur **Save**.
3. Exécutez les cellules dans l'ordre :
   - **Étape 1 (installation) :** à exécuter 1 fois par session (~1–2 min). Choisit automatiquement `float32`, stable, sur T4 et `bfloat16` sur L4/A100.
   - **Étape 2 (une image) :** cliquez sur Play ▶ et choisissez un PNG/JPG/WEBP sur votre ordinateur → le PNG agrandi 2x ou 4x se télécharge automatiquement.
   - **Étape 3 (vidéo) :** choisissez un MP4/MOV/WEBM sur votre ordinateur → vous obtenez un MP4 avec 2x résolution + 2x FPS et le son d'origine.
   - **Étape 4 (bonus, plusieurs images) :** choisissez plusieurs images et téléchargez-les dans un seul ZIP.

---

## ⚙️ Guide des paramètres

### Paramètres d'image
| Paramètre | À quoi sert-il ? | Valeur conseillée |
|---|---|---|
| `yukleme_yontemi` | Choisissez un nouveau fichier sur votre ordinateur, sélectionnez `Son Yuklenen Gorseli Tekrar Kullan` (réutiliser la dernière image) pour tester des réglages sur la même image, ou saisissez un chemin du panneau gauche. | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | Facteur d'agrandissement (`4x` applique deux fois de suite Steppe 2x). | `2x` ou `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** donne la meilleure qualité dans les détails fins (visage, texte, texture). | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` est le modèle principal, de meilleure qualité ; `20M` est 10× plus petit et très rapide (pour les gros travaux comme 4K→8K). | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | Netteté/texture visée (`0.0` doux → `1.0` très net, `-1.0` automatique). | `0.90` ou `-1.0` |
| `guidance` | Force de guidage (`1.0` valeur sûre ; `1.5–2.0` texture plus marquée). | `1.0` |
| `maks_giris_boyutu` | Évite de saturer la VRAM en 4x avec de très grandes photos (`0` = illimité). | `1280` |

### Paramètres vidéo
| Paramètre | À quoi sert-il ? | Valeur conseillée |
|---|---|---|
| `cozunurluk_2x` | Double la largeur et la hauteur (par ex. `480×832 → 960×1664`). | Activé (`True`) |
| `fps_2x` | Double les FPS (par ex. `16 FPS → 32 FPS`). | Activé (`True`) |
| `temporal_window` | Découpe les longues vidéos en fenêtres de temps pour garder une VRAM constante (`8–16` est idéal). | `12` |
| `maks_kare_sayisi` | Protection mémoire/durée sur le T4 gratuit (`81 kare ≈ 5 sn @ 16fps`, soit 81 images ≈ 5 s ; `0` pour toutes). | `81` |
| `maks_giris_kenari` | Limite du grand côté de la vidéo d'entrée (pour la vitesse sur T4). | `832` |
| `sesi_koru` | Si la vidéo d'origine a une piste audio, FFmpeg l'ajoute automatiquement au MP4. | Activé (`True`) |

---

## 🔧 Dépannage

| Erreur / situation | Solution |
|---|---|
| `GPU algılanamadı` | Dans le menu supérieur, choisissez `Runtime > Change runtime type > T4 GPU`. |
| `CUDA out of memory` (image) | Mettez `maks_giris_boyutu` à `1024` ou `768`, ou choisissez `2x`. |
| `CUDA out of memory` (vidéo) | Mettez `maks_kare_sayisi` à `49`–`65` et `maks_giris_kenari` à `640`. |
| Image trop nette / artificielle | Mettez `keskinlik_hff` entre `0.75–0.85`, ou à `-1.0` (automatique). |
| La photo du téléphone est couchée | Le notebook corrige automatiquement l'orientation `EXIF` ; si le problème persiste, enregistrez la photo en PNG et envoyez-la. |

---

## 📜 Licence et sources

- **Code et poids de Steppe :** licence MIT — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **VAE utilisés :** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) et Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Notebook Colab :** licence MIT — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · Actualités et guides sur l'IA chaque vendredi à 19:00, heure de Turquie · ✉️ divingdeep.ai.tr@gmail.com*
