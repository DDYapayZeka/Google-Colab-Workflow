[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · **Português (Brasil)** · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="104" alt="Derine Dalıyoruz: Yapay Zeka Logo" />
  </a>
  <h1>🚀 Google-Colab-Workflow</h1>
  <p><b>Fluxos de trabalho de IA sem censura, de código aberto e gratuitos</b> — uma coleção de notebooks prontos que rodam nas GPUs gratuitas do Google Colab, para quem não tem uma GPU potente.</p>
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

> A coleção oficial do Google Colab do canal **Derine Dalıyoruz: Yapay Zeka**. Cada ferramenta tem **sua própria pasta e um guia detalhado**; leia primeiro a página dela ou abra no Colab com um clique pela tabela abaixo.

> ℹ️ Os rótulos e as mensagens do notebook estão em turco. Esta página explica em português todas as etapas e configurações.

---

## 📚 Catálogo do Colab

| Ferramenta | Categoria | O que faz? | Token / requisitos | Página | Abrir no Colab |
|---|---|---|---|---|---|
| **🌾 Steppe AI Upscaler** | Imagem e vídeo | **Ampliação de imagens 2x / 4x** e **upscale de vídeo com 2x resolução + 2x FPS** em uma única etapa (FLUX.2 & Wan 2.1 VAE) | Sem token / Drive (T4 GPU) | [📖 Detalhes](steppe-upscaler/README.pt-BR.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/steppe-upscaler/Steppe_Upscaler_DD_YZ.ipynb) |
| **🎵 Stable Audio 3** | Música / áudio | Cria **música estéreo em 44,1 kHz** a partir de texto com o **Stable Audio 3** da Stability AI ([📺 Vídeo](https://youtu.be/GXMSZlWhkjk)) | Token HF gratuito (T4 GPU) | [📖 Detalhes](stable-audio-3/README.pt-BR.md) | [![Colab](https://img.shields.io/badge/Colab-Open-F9AB00?style=flat-square&logo=googlecolab&logoColor=white)](https://colab.research.google.com/github/DDYapayZeka/Google-Colab-Workflow/blob/main/stable-audio-3/Stable_Audio_3_DD_YZ.ipynb) |

---

## 🧭 É a sua primeira vez? (Onde eu clico?)

Nunca usou o Google Colab ou o GitHub? Sem problema: dá para rodar tudo em **4 etapas simples**, sem instalar nenhum programa:

1. **Abra o Colab:** na tabela acima, clique no botão laranja **`Colab | Open`** à direita da ferramenta desejada *(se quiser ler os detalhes antes, clique em **`📖 Detalhes`**)*.
2. **Entre com sua conta Google:** faça login com sua conta do Gmail no canto superior direito da página do Google Colab *(totalmente gratuito)*.
3. **Ative a GPU gratuita (placa de vídeo):** siga este caminho no menu superior do Colab:
   > **`Runtime` → `Change runtime type` → `T4 GPU`** → **`Save`**
4. **Aperte os botões `▶` (Play) em ordem:** clique de cima para baixo nos botões **`▶`** à esquerda de cada etapa (`Adım 1` = Etapa 1, `Adım 2` = Etapa 2...).
   - Se na primeira vez aparecer a janela *"Warning: This notebook was not authored by Google"*, clique em **`Run anyway`**.
   - A primeira célula (instalação) leva 1–2 minutos; ao terminar, o ícone giratório vira um tique verde (✅) e você pode ir para a próxima etapa.

> 💡 **Dica rápida:** ao terminar, encerre a sessão com **`Runtime → Disconnect and delete runtime`** para não gastar sua cota de GPU gratuita.

---

## 🗂️ Estrutura de pastas

Cada ferramenta fica separada em sua própria pasta:

```text
Google-Colab-Workflow/
├── README.md                              ← Esta página de catálogo
├── steppe-upscaler/
│   ├── README.md                          ← Página do Steppe AI e guia de parâmetros
│   └── Steppe_Upscaler_DD_YZ.ipynb        ← Notebook do Colab do Steppe AI
└── stable-audio-3/
    ├── README.md                          ← Página do Stable Audio 3, vídeo e instalação
    └── Stable_Audio_3_DD_YZ.ipynb         ← Notebook do Colab do Stable Audio 3
```

> ℹ️ *Observação: o arquivo `Stable_Audio_3_DD_YZ.ipynb` na pasta principal é mantido para que o link direto do Colab em uma descrição antiga do YouTube continue funcionando.*

---

## 📜 Licença

Os notebooks deste repositório (código de integração) têm **licença MIT**: use, compartilhe e melhore como quiser. A licença de cada modelo está na página `README.md` da pasta correspondente.

---

## 📬 Contato e comunidade

- 📺 **YouTube:** [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka) *(notícias e guias de IA toda sexta-feira às 19:00, horário da Turquia)*
- 💬 Se tiver dificuldade, deixe um comentário no vídeo ou abra uma **Issue** neste repositório.
- ✉️ **E-mail:** divingdeep.ai.tr@gmail.com
