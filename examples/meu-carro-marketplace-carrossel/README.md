# Exemplo Real — Carrossel Contínuo 4:5 (`meucarro.app Marketplace`)

Carrossel de **6 slides em 4:5 (`1080×1350px`)** para Instagram gerado com a skill [`video-motion-kit`](../../skills/video-motion-kit/SKILL.md) seguindo o guia [`references/instagram-carousel.md`](../../skills/video-motion-kit/references/instagram-carousel.md).

![Prévia panorâmica contínua dos 6 slides](./exports/preview-carrossel-continuo.jpg)

## Destaques técnicos deste exemplo

- **Panorama contínuo real (`6480×1350px` fatiado em 6 painéis):** linha luminosa dupla SVG (dourado `#FFC400` / esmeralda `#10B981`), halos atmosféricos e grid automotivo atravessam as emendas perfeitamente ao arrastar no Instagram.
- **Privacidade P0 aplicada direto nos PNGs em `assets/`:**
  - `print-1.png`: localização tarjada e números pintados no muro borrados.
  - `print-2.png`: e-mail, CPF, data de nascimento, WhatsApp e senha visível 100% ocultados com tarja escura arredondada (`#14161F`), preservando o aviso antifraude e a validação Cloudflare.
  - `print-3.png`: nomes completos, `@handles` e telefones dos interessados 100% ocultados, destacando os botões `Chamar para negociar`.
- **Margens seguras de `80px`** nas laterais, mockups de smartphone com proporção exata `406×822px` (zero corte na UI) e perspectiva 3D alternada, sem palavras órfãs nos subtítulos.

## Arquivos incluídos

- [`index.html`](index.html) — Panorama HTML/CSS + stepping GSAP determinístico (editável).
- [`exports/slide-01-capa.png`](exports/slide-01-capa.png) até [`exports/slide-06-cta-meucarro.png`](exports/slide-06-cta-meucarro.png) — 6 PNGs lossless `1080×1350px` prontos para publicar.
- [`exports/preview-carrossel-continuo.jpg`](exports/preview-carrossel-continuo.jpg) — Faixa panorâmica horizontal validando a continuidade entre slides.
- [`exports/preview-grade-3x2.jpg`](exports/preview-grade-3x2.jpg) — Grade 3×2 de revisão.

## Como re-exportar após editar `index.html`

```powershell
$cli = "$env:USERPROFILE\.gemini\config\skills\hyperframes\scripts\plugin-cli.mjs"
node $cli snapshot --at "0.5,1.5,2.5,3.5,4.5,5.5" --out .\exports-raw --json
```
