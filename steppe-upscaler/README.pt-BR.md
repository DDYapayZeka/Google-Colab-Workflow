[Türkçe](README.md) · [English](README.en.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · **Português (Brasil)** · [Bahasa Indonesia](README.id.md) · [हिन्दी](README.hi.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

[← Voltar para a coleção do Colab](../README.pt-BR.md)

<div align="center">
  <a href="https://www.youtube.com/@derinedaliyoruzyapayzeka" target="_blank">
    <img src="https://yt3.googleusercontent.com/r7n1HohTCs7Voxu6VYAwkiHKHtU0bqUjlAVCCzVMhyxyGbiPlFjWMzJluMccIQZQtciq-Y-bOQ=s900-c-k-c0x00ffffff-no-rj" width="84" alt="Derine Dalıyoruz: Yapay Zeka" />
  </a>
  <h1>🌾 Steppe AI — Upscaler 2x / 4x para imagem e vídeo</h1>
  <p><b>Upscale latente generativo em uma única etapa:</b> 2x/4x em imagens, 2x resolução + 2x FPS em vídeos — com a <b>GPU T4 gratuita do Colab</b>, sem ComfyUI/Drive/token.</p>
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

> ℹ️ Os rótulos e as mensagens do notebook estão em turco. Esta página explica em português todas as etapas e configurações.

---

## 📋 Visão geral

**[Steppe](https://github.com/tensorforger/ComfyUI-Steppe)** é uma família de modelos generativos pequenos e muito rápidos que, diferente dos ampliadores de pixels clássicos, trabalham diretamente no **espaço latente do VAE**. As texturas finas perdidas (cabelo, olhos, tecido, texto, folhas etc.) são recriadas em **uma única etapa**, sem uma segunda passada de difusão/hires-fix e sem prompt.

| Característica | Valor |
|---|---|
| **Notebook** | [`Steppe_Upscaler_DD_YZ.ipynb`](Steppe_Upscaler_DD_YZ.ipynb) |
| **Upscale de imagem** | 2x ou 4x (em cadeia 2x → 2x), PNG sem perdas + comparação antes/depois |
| **Upscale de vídeo** | 2x resolução e/ou 2x FPS (quadros intermediários), o áudio original é mantido |
| **Modelos usados** | `Steppe-Flux.2` (200M / 20M 1-step) & `Steppe-Wan2.1` (200M / 20M 1-step) |
| **Token / Drive / ComfyUI** | Nada disso é necessário — você envia e baixa direto do seu computador |
| **Hardware** | A **T4 GPU** gratuita do Google Colab é suficiente (bem mais rápido em L4 / A100 com BF16 nativo) |
| **Custo** | Grátis |

---

## 🚀 Como executar

1. Clique no botão **Google Colab - Run** acima.
2. No menu superior, escolha **Runtime → Change runtime type → T4 GPU** e clique em **Save**.
3. Execute as células em ordem:
   - **Etapa 1 (instalação):** execute 1 vez por sessão (~1–2 min). Escolhe automaticamente `float32` estável na T4 e `bfloat16` na L4/A100.
   - **Etapa 2 (uma imagem):** aperte Play ▶ e escolha um PNG/JPG/WEBP do seu computador → o PNG ampliado 2x ou 4x é baixado automaticamente.
   - **Etapa 3 (vídeo):** escolha um MP4/MOV/WEBM do seu computador → você recebe um MP4 com 2x resolução + 2x FPS e o áudio original.
   - **Etapa 4 (bônus, várias imagens):** escolha várias imagens do computador e baixe tudo em um único ZIP.

---

## ⚙️ Guia de parâmetros

### Parâmetros de imagem
| Parâmetro | Para que serve? | Valor recomendado |
|---|---|---|
| `yukleme_yontemi` | Escolha um novo arquivo do computador, selecione `Son Yuklenen Gorseli Tekrar Kullan` (reutilizar a última imagem) para testar ajustes na mesma imagem ou informe um caminho do painel esquerdo. | `Bilgisayardan Yukle (Dosya Sec)` |
| `olcek` | Quantas vezes ampliar a imagem (`4x` aplica o Steppe 2x duas vezes seguidas). | `2x` ou `4x (2x -> 2x)` |
| `vae_modeli` | **FLUX.2 VAE** oferece a melhor qualidade em detalhes finos (rosto, texto, textura). | `FLUX.2 VAE (En Yuksek Kalite - Onerilen)` |
| `model_boyutu` | `200M` é o modelo principal, de maior qualidade; `20M` é 10× menor e muito rápido (para trabalhos grandes como 4K→8K). | `200M 1-step (En Iyi Kalite)` |
| `keskinlik_hff` | Nitidez/textura desejada (`0.0` suave → `1.0` muito nítido, `-1.0` automático). | `0.90` ou `-1.0` |
| `guidance` | Força da orientação (`1.0` padrão seguro; `1.5–2.0` textura mais marcada). | `1.0` |
| `maks_giris_boyutu` | Evita estourar a VRAM em 4x com fotos muito grandes (`0` = sem limite). | `1280` |

### Parâmetros de vídeo
| Parâmetro | Para que serve? | Valor recomendado |
|---|---|---|
| `cozunurluk_2x` | Dobra a largura e a altura (ex.: `480×832 → 960×1664`). | Ligado (`True`) |
| `fps_2x` | Dobra os FPS (ex.: `16 FPS → 32 FPS`). | Ligado (`True`) |
| `temporal_window` | Divide vídeos longos em janelas de tempo para manter estável o uso de VRAM (`8–16` é o ideal). | `12` |
| `maks_kare_sayisi` | Proteção de memória/tempo na T4 gratuita (`81 kare ≈ 5 sn @ 16fps`, ou seja, 81 quadros ≈ 5 s; `0` para todos). | `81` |
| `maks_giris_kenari` | Limite do lado maior do vídeo de entrada (para velocidade na T4). | `832` |
| `sesi_koru` | Se o vídeo original tiver áudio, ele é adicionado automaticamente ao MP4 com o FFmpeg. | Ligado (`True`) |

---

## 🔧 Solução de problemas

| Erro / situação | Solução |
|---|---|
| `GPU algılanamadı` | No menu superior, escolha `Runtime > Change runtime type > T4 GPU`. |
| `CUDA out of memory` (imagem) | Defina `maks_giris_boyutu` como `1024` ou `768`, ou escolha `2x`. |
| `CUDA out of memory` (vídeo) | Defina `maks_kare_sayisi` como `49`–`65` e `maks_giris_kenari` como `640`. |
| Imagem nítida demais / artificial | Defina `keskinlik_hff` entre `0.75–0.85` ou como `-1.0` (automático). |
| A foto do celular saiu deitada | O notebook corrige a orientação `EXIF` automaticamente; se ainda acontecer, salve a foto como PNG e envie. |

---

## 📜 Licença e fontes

- **Código e pesos do Steppe:** licença MIT — [TensorForger/ComfyUI-Steppe](https://github.com/tensorforger/ComfyUI-Steppe), [Steppe-Flux.2](https://huggingface.co/TensorForger/Steppe-Flux.2), [Steppe-Wan2.1](https://huggingface.co/TensorForger/Steppe-Wan2.1)
- **VAEs usados:** FLUX.2 VAE (`black-forest-labs/FLUX.2-klein-4B`, Apache-2.0) e Wan 2.1 VAE (`Wan-AI/Wan2.1-T2V-1.3B-Diffusers`, Apache-2.0)
- **Notebook do Colab:** licença MIT — [Derine Dalıyoruz: Yapay Zeka](https://www.youtube.com/@derinedaliyoruzyapayzeka)

---

*Derine Dalıyoruz: Yapay Zeka · Notícias e guias de IA toda sexta-feira às 19:00, horário da Turquia · ✉️ divingdeep.ai.tr@gmail.com*
