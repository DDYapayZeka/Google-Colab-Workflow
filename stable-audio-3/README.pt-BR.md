[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · **Português (Brasil)** · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Voltar para a coleção do Colab](../README.pt-BR.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🎵 Stable Audio 3 — De texto para música</h1>
  <p>Crie em segundos <b>música estéreo em 44,1 kHz</b> a partir de um texto (prompt) com o <b>Stable Audio 3</b> da Stability AI — a <b>GPU T4 gratuita do Colab</b> é suficiente.</p>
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

> ℹ️ Os rótulos e as mensagens do notebook estão em turco. Esta página explica em português todas as etapas e configurações.

---

## 📋 Visão geral

Executa o modelo **Stable Audio 3** da Stability AI na **GPU gratuita** do Google Colab. Transforma em segundos o texto (prompt) que você escreve em **música estéreo em 44,1 kHz**. Você não precisa ter GPU no seu computador.

| Característica | Valor |
|---|---|
| **Notebook** | [`Stable_Audio_3_DD_YZ.ipynb`](Stable_Audio_3_DD_YZ.ipynb) |
| **Model** | `stabilityai/stable-audio-3-small-music` (568M) |
| **Saída** | 44.1 kHz stereo WAV / MP3 |
| **Duração** | Até 384 segundos |
| **Token** | É necessário um token Read gratuito do Hugging Face (gated model) |
| **Hardware** | A GPU T4 gratuita do Colab é suficiente |
| **Custo** | Grátis |

---

## 📺 Guia em vídeo

Neste vídeo eu mostro passo a passo como usar o notebook (em turco) 👇

[![Watch the video](https://img.youtube.com/vi/GXMSZlWhkjk/hqdefault.jpg)](https://youtu.be/GXMSZlWhkjk)

🔗 **YouTube:** https://youtu.be/GXMSZlWhkjk

---

## 🚀 Como executar

[![Open in Google Colab](https://img.shields.io/badge/Google_Colab-Run-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb)

Os modelos Stable Audio 3 são **gated** (exigem permissão de acesso). É gratuito, mas é preciso aceitar os termos:

1. **Aceite a licença:** abra https://huggingface.co/stabilityai/stable-audio-3-small-music e clique em **"Agree and access repository"**.
2. **Crie um token:** crie em https://huggingface.co/settings/tokens um token com permissão **Read**. No Colab, clique no **ícone de chave** (Secrets) à esquerda, cole com o nome `HF_TOKEN` e ative **Notebook access**.
3. Escolha **Runtime > Change runtime type > T4 GPU** e execute as células em ordem.

> 💡 **Dica:** para bons resultados, escreva o prompt em inglês. Modelo:
> `[gênero] + [instrumentos] + [clima] + [andamento/BPM] + [textura da gravação]`
> Exemplo: `warm lo-fi hip hop beat, mellow rhodes chords, soft vinyl crackle, 85 BPM`

---

## 🔧 Solução de problemas

| Erro | Solução |
|---|---|
| `401 / GatedRepoError` | Aceite a licença na página do modelo; o token precisa ter permissão READ e acesso gated |
| `cannot import name 'T5GemmaEncoderModel'` | `pip install -U "transformers>=4.53"` e depois **Restart session** |
| `CUDA out of memory` | Reduza `SECONDS` e `STEPS`; use o modelo `small-music`; reinicie o runtime |
| `No module named 'stable_audio_tools'` | Execute a 2ª célula novamente e depois Restart session |
| Saída sem som/vazia | Mantenha `CFG` entre 6 e 8, use `STEPS` >= 50 e escreva um prompt mais rico |
| Aviso do flash-attn | Inofensivo; o PyTorch SDPA é usado no lugar |

---

## 📜 Licença e uso comercial

O áudio gerado segue a **Stability AI Community License**. É gratuita para uso pessoal e para organizações com receita anual abaixo de 1 milhão de dólares. Antes de usar nos seus vídeos, confira a licença para o seu caso:
https://huggingface.co/stabilityai/stable-audio-3-small-music (`LICENSE.md`)

Os notebooks deste repositório têm **licença MIT**: use, distribua e modifique como quiser.

---

*Derine Dalıyoruz: Yapay Zeka · Notícias e guias de IA toda sexta-feira às 19:00, horário da Turquia · ✉️ divingdeep.ai.tr@gmail.com*
