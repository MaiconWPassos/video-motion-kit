# Exemplo Real — Anúncio Vertical `meucarro.app` (9:16, 1080×1920, 60fps)

Exemplo completo gerado com o stack do **`video-motion-kit`** (HyperFrames + GSAP 3D + transcrição palavra por palavra + áudio normalizado + auditoria `hyperframes check` com **0 erros e 0 avisos**).

![Frames decodificados do MP4 final de meucarro.app](./preview-frames.jpg)

## Resultado final
- **Vídeo renderizado:** [`renders/meucarro-anuncio-9x16-60fps.mp4`](./renders/meucarro-anuncio-9x16-60fps.mp4) (`1080×1920` · `60fps` · `H.264 yuv420p` · `AAC estéreo` · `38,5s`)
- **Composição editável:** [`index.html`](./index.html) + 5 cenas em [`compositions/`](./compositions/) + trilha dedicada de legendas ([`compositions/captions.html`](./compositions/captions.html))
- **Relatório de revisão:** [`REVIEW.md`](./REVIEW.md)

## Cenas sincronizadas com a locução (`38,43s`, 104 palavras)

| Cena | Janela | Visual 3D & Destaques |
| --- | --- | --- |
| **1 — Gancho** | `0.00s–6.45s` | Texto 3D `"FIPE NÃO PAGA PROJETO"` → giro 3D na virada (`3.92s`) para `print-3.png` com zoom punch-in e destaque dourado em `R$ 15.600,00` |
| **2 — FIPE + Melhorias** | `6.45s–16.10s` | Apoio `"FIPE + UPGRADES"` + transições em perspectiva 3D entre `print-1.png` → `print-2.png` → `print-3.png` |
| **3 — Garagem 3D + Social** | `16.10s–22.60s` | Apoio `"GARAGEM 3D"` + `print-4.png` com inclinação 3D/pan suave → giro 3D para `print-5.png` (com nomes e `@usuários` 100% mascarados) |
| **4 — Premium (Gastos)** | `22.60s–30.35s` | Apoio `"CONTROLE TOTAL"` + `print-6.png` subindo em 3D com zoom suave nos gráficos de gastos |
| **5 — Autoridade + CTA** | `30.35s–38.50s` | Logo oficial dark-mode (`logo-dark.png`) em escala 3D centralizada + `"meucarro.app"` + seta minimalista animada dentro da safe zone |

## Privacidade & Áudio
- **Privacidade:** Todos os nomes completos e `@usuários` em `assets/print-5.png` foram previamente ocultados com blur pesado (`sigma=18`) + pílula escura arredondada (`#12121A`). Nenhum dado pessoal bruto foi incluído neste repositório.
- **Áudio:** Locução mestre normalizada em `-16 LUFS`, trilha Drift Phonk CC0 (`volume: 0.16`, ~15% da voz, drop alinhado em `t = 4.0s`) + 13 SFX de `whoosh`, `pop`, `impact` e `sparkle`. Mix final medido com **0 clips** e pico real **`<= -1 dBTP`**.

## Como abrir, editar ou re-renderizar localmente

```bash
cd examples/meu-carro-anuncio

# Auditar contrato, layout, contraste e craft
npx hyperframes check --json

# Abrir editor visual Studio no navegador
npx hyperframes preview

# Re-renderizar em 1080x1920 60fps
npx hyperframes render --fps 60 --quality delivery -o renders/meucarro-anuncio-9x16-60fps.mp4
```
