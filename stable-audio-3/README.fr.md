[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · **Français** · [Português (Brasil)](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Retour à la collection Colab](../README.fr.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — Du texte à la musique</h1>
  <p>Créez en quelques secondes de la <b>musique stéréo 44,1 kHz</b> à partir d'un texte (prompt) avec <b>Stable Audio 3</b> de Stability AI — le <b>GPU T4 gratuit de Colab</b> suffit.</p>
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

> ℹ️ Les libellés et messages du notebook sont en turc. Cette page explique en français toutes les étapes et tous les réglages.

---

## 📋 Aperçu

Exécute le modèle **Stable Audio 3** de Stability AI sur le **GPU gratuit** de Google Colab. Le texte (prompt) que vous écrivez devient en quelques secondes de la **musique stéréo 44,1 kHz**. Vous n'avez pas besoin de votre propre GPU.

| Caractéristique | Valeur |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **Sortie** | 44.1 kHz stereo WAV / MP3 |
| **Durée** | Jusqu'à 384 secondes |
| **Token** | Token Read gratuit de Hugging Face requis (gated model) |
| **Matériel** | Le GPU T4 gratuit de Colab suffit |
| **Coût** | Gratuit |

---

## 📺 Guide vidéo

J'explique pas à pas l'utilisation de ce notebook dans cette vidéo (en turc) 👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 Comment le lancer ?

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Les modèles Stable Audio 3 sont **gated** (autorisation d'accès requise). C'est gratuit, mais il faut accepter les conditions :

1. **Acceptez la licence :** ouvrez https://huggingface.co/stabilityai/stable-audio-3-small-music et cliquez sur **"Agree and access repository"**.
2. **Créez un token :** créez sur https://huggingface.co/settings/tokens un token avec le droit **Read**. Dans Colab, cliquez à gauche sur l'**icône de clé** (Secrets), collez-le sous le nom `HF_TOKEN` et activez **Notebook access**.
3. Choisissez **Runtime > Change runtime type > T4 GPU** et exécutez les cellules dans l'ordre.

> 💡 **Astuce :** pour un bon résultat, écrivez le prompt en anglais. Modèle :
> `[genre] + [instruments] + [ambiance] + [tempo/BPM] + [texture d'enregistrement]`
> Exemple : `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 Dépannage

| Erreur | Solution |
|---|---|
| `401 / GatedRepoError` | Acceptez la licence sur la page du modèle ; le token doit avoir le droit READ et l'accès gated |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"`, puis **Restart session** |
| `CUDA out of memory` | Baissez `SECONDS` et `STEPS` ; utilisez le modèle `small-music` ; redémarrez le runtime |
| `No module named 'stable_audio_tools'` | Relancez la 2e cellule, puis Restart session |
| Sortie silencieuse/vide | Gardez `CFG` entre 6 et 8, mettez `STEPS` >= 50 et enrichissez le prompt |
| Avertissement flash-attn | Sans gravité ; PyTorch SDPA est utilisé à la place |

---

## 📜 Licence et usage commercial

Les sons générés relèvent de la **Stability AI Community License**. Elle est gratuite pour un usage personnel et pour les organisations dont le chiffre d'affaires annuel est inférieur à 1 million de dollars. Vérifiez la licence pour votre cas avant de les utiliser dans vos vidéos :
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

Les notebooks de ce dépôt sont sous **licence MIT** : utilisez-les, distribuez-les et modifiez-les librement.

---

*Derine Dalıyoruz: Yapay Zeka · Actualités et guides sur l'IA chaque vendredi à 19:00, heure de Turquie · ✉️ divingdeep.ai.tr@gmail.com*
