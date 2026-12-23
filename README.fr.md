[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · **Français** · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>Workflows d'IA sans censure, open source et gratuits</b> — une collection de notebooks prêts à l'emploi qui tournent sur les GPU gratuits de Google Colab, pour ceux qui n'ont pas de GPU puissant.</p>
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

> La collection Google Colab officielle de la chaîne **Derine Dalıyoruz: Yapay Zeka**. Chaque outil a **son propre dossier et un guide détaillé** ; lisez d'abord sa page ou ouvrez-le dans Colab en un clic depuis le tableau ci-dessous.

> ℹ️ Les libellés et messages du notebook sont en turc. Cette page explique en français toutes les étapes et tous les réglages.

---

## 📚 Catalogue Colab

| Outil | Catégorie | À quoi sert-il ? | Token / prérequis | Page de l'outil | Ouvrir dans Colab |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | Image et vidéo | **Agrandissement d'images 2x / 4x** et **upscale vidéo avec 2x résolution + 2x FPS** en une seule étape (FLUX.2 & Wan 2.1 VAE) | Sans token / Drive (T4 GPU) | [📖 Détails](steppe-upscaler/README.fr.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | Musique / audio | Crée de la **musique stéréo 44,1 kHz** à partir de texte avec **Stable Audio 3** de Stability AI ([📺 Vidéo](https://youtu.be/GXMSZlWhkjk)) | Token HF gratuit (T4 GPU) | [📖 Détails](stable-audio-3/README.fr.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 Première visite ? (Où cliquer ?)

Vous n'avez jamais utilisé Google Colab ou GitHub ? Pas d'inquiétude : tout fonctionne en **4 étapes simples**, sans installer de programme :

1. **Ouvrez Colab :** dans le tableau ci-dessus, cliquez sur le bouton orange **`Colab | Open`** à droite de l'outil voulu *(pour lire d'abord les détails, cliquez sur **`📖 Détails`**)*.
2. **Connectez-vous avec votre compte Google :** connectez-vous avec votre compte Gmail en haut à droite de la page Google Colab *(entièrement gratuit)*.
3. **Activez le GPU gratuit (carte graphique) :** suivez ce chemin dans le menu supérieur de Colab :
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **Cliquez sur les boutons `▶` (Play) dans l'ordre :** cliquez de haut en bas sur les boutons **`▶`** à gauche de chaque étape (`Adım 1` = Étape 1, `Adım 2` = Étape 2...).
   - Si la fenêtre *"Warning: This notebook was not authored by Google"* s'affiche la première fois, cliquez sur **`Run anyway`**.
   - La première cellule (installation) prend 1–2 minutes ; à la fin, l'icône qui tourne devient une coche verte (✅) et vous pouvez passer à l'étape suivante.

> 💡 **Astuce :** quand vous avez terminé, fermez la session avec **`Runtime → Disconnect and delete runtime`** pour ne pas gaspiller votre quota de GPU gratuit.

---

## 🗂️ Structure des dossiers

Chaque outil est conservé séparément dans son propre dossier :

```text
Google-Colab-Workflow/
├── README.md                              ← Cette page de catalogue
├── steppe-upscaler/
│   ├── README.md                          ← Page de Steppe AI et guide des paramètres
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Notebook Colab de Steppe AI
└── stable-audio-3/
    ├── README.md                          ← Page de Stable Audio 3, vidéo et installation
    └── Stable_Audio_3_DD_YZ.ipynb         ← Notebook Colab de Stable Audio 3
```

> ℹ️ *Remarque : le fichier `Stable_Audio_3_DD_YZ.ipynb` du dossier principal est conservé pour que le lien Colab direct d'une ancienne description YouTube continue de fonctionner.*

---

## 📜 Licence

Les notebooks de ce dépôt (code de liaison) sont sous **licence MIT** : utilisez-les, partagez-les et améliorez-les librement. La licence de chaque modèle est indiquée sur la page `README.md` de son dossier.

---

## 📬 Contact et communauté

- 📺 **YouTube :** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(actualités et guides sur l'IA chaque vendredi à 19:00, heure de Turquie)*
- 💬 En cas de blocage, laissez un commentaire sous la vidéo ou ouvrez une **Issue** dans ce dépôt.
- ✉️ **E-mail :** divingdeep.ai.tr@gmail.com
