# video-motion-kit

Skill única (`video-motion-kit`) que consolida **todas as 19 skills** de produção de vídeo, motion graphics 3D, **carrosséis contínuos para Instagram (4:5 `1080×1350px`)**, edição talking-head, copywriting, análise de vídeos e Blender procedural em um **único repositório instalável** — com guia passo a passo e scripts automatizados para replicar o setup completo em qualquer projeto novo ou máquina nova.

## O que está consolidado nesta skill

Esta skill reúne o playbook prático + instalador automatizado das **19 skills** de 5 fontes:

| Origem | Skills incluídas | Observação |
| --- | --- | --- |
| [`heygen-com/hyperframes`](https://github.com/heygen-com/hyperframes) | `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use` | **4 do núcleo oficial** (sempre prevalecem sobre duplicatas) |
| [`nateherkai/herk-edit-kit`](https://github.com/nateherkai/herk-edit-kit) | `cut-mistakes`, `cut-silences`, `edit-video`, `gsap`, `hyperframes-video-beats`, `make-a-video`, `motion-showreel`, `short-form-edit`, `short-form-video`, `style-library`, `video-storytelling`, `website-to-hyperframes` | **12 skills** — exclui `hyperframes`, `hyperframes-cli` e `hyperframes-registry` (fica a versão da HeyGen) e usa *sparse-checkout* para não baixar gigabytes de `.mp4` |
| [`bradautomates/claude-video`](https://github.com/bradautomates/claude-video) | `watch` | **1 skill** para assistir/analisar vídeos locais ou URLs |
| [`coreyhaines31/marketingskills`](https://github.com/coreyhaines31/marketingskills) | `copywriting` | **1 skill** focada em copy de conversão sem tiques de IA |
| Custom (adaptada do PDF *Claude + Blender*) | `blender-3d-motion` | **1 skill** isolada para motion 3D procedural em Blender/Cycles headless, sem interferir no HyperFrames |

---

## Como instalar em um projeto novo (passo a passo)

### Opção 1 — Instalar apenas esta skill única (recomendado para começar rápido)

No diretório raiz do seu **novo projeto**, rode:

```bash
npx skills add maiconwpassos/video-motion-kit --copy -y
```

Para instalar **globalmente** (funciona em todos os projetos da máquina):

```bash
# Antigravity (~/.gemini/config/skills)
npx skills add maiconwpassos/video-motion-kit -g -a antigravity --copy -y

# Claude Code / Codex / outros agentes detectados automaticamente
npx skills add maiconwpassos/video-motion-kit -g --copy -y
```

Depois de instalada, basta pedir ao agente no novo projeto:
> *"Use a skill `video-motion-kit` para instalar o kit completo de 19 skills neste projeto"*  
> ou começar direto a criar o vídeo usando o playbook unificado dela.

---

### Opção 2 — Instalar o pacote completo de 19 skills direto via script

Depois de instalar a skill (ou clonar este repositório), rode o instalador automatizado:

**Windows (PowerShell):**

```powershell
# Instalar apenas no projeto atual (.agents/skills/)
.\skills\video-motion-kit\scripts\install-kit.ps1 -Scope project -ProjectDir .

# Instalar globalmente no Antigravity (~/.gemini/config/skills/)
.\skills\video-motion-kit\scripts\install-kit.ps1 -Scope global

# Se o disco C: estiver com pouco espaço livre, redirecione o temp para D:
.\skills\video-motion-kit\scripts\install-kit.ps1 -Scope global -TempDir "D:\_tmp_skills_install"
```

**macOS / Linux (Bash):**

```bash
# Instalar no projeto atual (.agents/skills/)
bash ./skills/video-motion-kit/scripts/install-kit.sh --scope project --project-dir .

# Instalar globalmente no Antigravity (~/.gemini/config/skills/)
bash ./skills/video-motion-kit/scripts/install-kit.sh --scope global

# Instalar globalmente para Claude Code (~/.claude/skills/)
bash ./skills/video-motion-kit/scripts/install-kit.sh --scope global --target-dir "$HOME/.claude/skills"
```

---

## Exemplos reais gerados com este kit (`meucarro.app`)

### 1. Anúncio Vertical 9:16 60fps (`examples/meu-carro-anuncio/`)

Projeto completo e pronto para rodar em [`examples/meu-carro-anuncio/`](examples/meu-carro-anuncio/) — anúncio vertical **9:16 (1080×1920, 60fps, 38,5s)** criado seguindo exatamente o playbook do `video-motion-kit` (**0 erros e 0 avisos** no `hyperframes check`, privacidade mascarada no asset e áudio sincronizado palavra por palavra):

![Preview do anúncio vertical meucarro.app](./examples/meu-carro-anuncio/preview-frames.jpg)

- **MP4 renderizado:** [`examples/meu-carro-anuncio/renders/meucarro-anuncio-9x16-60fps.mp4`](examples/meu-carro-anuncio/renders/meucarro-anuncio-9x16-60fps.mp4)
- **Código editável (HyperFrames + GSAP 3D):** [`examples/meu-carro-anuncio/index.html`](examples/meu-carro-anuncio/index.html) e [`examples/meu-carro-anuncio/compositions/`](examples/meu-carro-anuncio/compositions/)
- **Detalhes completos e comandos para re-renderizar:** [`examples/meu-carro-anuncio/README.md`](examples/meu-carro-anuncio/README.md)

### 2. Carrossel Contínuo Instagram 4:5 (`examples/meu-carro-marketplace-carrossel/`)

Carrossel de **6 slides (`1080×1350px`)** em panorama contínuo (`6480×1350px` fatiado em 6 PNGs lossless) com linha luminosa e degradês conectando todos os slides sem emenda, mockups 3D alternados, margens seguras de `80px` e privacidade mascarada diretamente nos prints:

![Preview do carrossel contínuo meucarro.app Marketplace](./examples/meu-carro-marketplace-carrossel/exports/preview-carrossel-continuo.jpg)

- **6 slides PNG prontos (`1080×1350px`):** [`examples/meu-carro-marketplace-carrossel/exports/`](examples/meu-carro-marketplace-carrossel/exports/)
- **Panorama HTML/CSS editável:** [`examples/meu-carro-marketplace-carrossel/index.html`](examples/meu-carro-marketplace-carrossel/index.html)
- **Playbook técnico de carrossel 4:5:** [`skills/video-motion-kit/references/instagram-carousel.md`](skills/video-motion-kit/references/instagram-carousel.md)

---

## Como organizar os artefatos em um novo projeto

Antes de rodar o prompt no agente, organize os arquivos brutos do projeto assim (evite espaços, acentos ou extensões duplas como `.mp3.mp3`):

```text
meu-novo-anuncio/
├── raw/                            # Arquivos originais enviados (nunca sobrescrever)
│   ├── audio-locucao.mp3           # Locução mestre (define duração e cortes)
│   ├── logo.png                    # Logo oficial PNG transparente
│   ├── print-1.png                 # Prints numerados na ordem das cenas
│   ├── print-2.png
│   └── print-3.png
├── assets/                         # Gerado pelo agente: áudio normalizado, BGM, SFX, logo dark e prints com blur de privacidade
├── compositions/                   # Gerado pelo agente: 1 HTML por cena + captions.html
├── renders/                        # Gerado pelo agente: MP4 final (ex: anuncio-9x16-60fps.mp4)
├── hyperframes.json                # Configuração HyperFrames
├── index.html                      # Timeline mestre
├── transcript_words.json           # Timestamps por palavra da locução
└── REVIEW.md                       # Relatório de QA visual e técnico
```

> Veja também as estruturas para **vídeo longo talking-head**, **carrossel contínuo Instagram 4:5** e **Blender 3D procedural** em [`skills/video-motion-kit/references/prompts-and-structure.md`](skills/video-motion-kit/references/prompts-and-structure.md).

---

## Prompts de exemplo (copiar e colar)

### 1. Instalar o stack completo de 19 skills em um projeto novo

```text
Use a skill video-motion-kit para instalar o stack completo de 19 skills neste projeto
(em .agents/skills/), mantendo as 4 skills oficiais da HeyGen e excluindo as duplicatas do herk-edit-kit.
Ao terminar, valide e liste todas as skills instaladas.
```

### 2. Criar anúncio vertical 9:16 (Reels/TikTok) com locução e prints

```text
@[./meu-novo-anuncio] Crie um vídeo vertical de anúncio (9:16, 1080x1920, 60fps) promovendo [MEU APP]:
- Sincronize cortes, legendas e animações 3D com `raw/audio-locucao.mp3`.
- Privacidade (CRÍTICO): aplique blur + tarja discreta dark sobre nomes completos, @usuários, CPF, placas ou e-mails nos prints.
- Tela limpa (frases de 3–4 palavras) e Safe Zone (fora dos 20% inferiores e 15% da lateral direita).
- Dark mode moderno (#0B0B0F + cor da marca) com mockups 3D fluidos (rotateX/Y, giros 3D, zoom punch-in e spring).
- Trilha eletrônica/phonk limpa em ~15% da voz + SFX sutis (whooshes e pops).
- Rode `hyperframes check`, inspecione snapshots e renderize o MP4 final em `renders/`.
```

### 3. Analisar referência + escrever roteiro sem clichês de IA

```text
1. Use a skill watch para analisar [URL OU ARQUIVO DE REFERÊNCIA] (gancho, ritmo, prova e CTA).
2. Use a skill copywriting para criar 3 opções de roteiro de 35s para [MEU PRODUTO] prontas para locução.
```

### 4. Pedir ajustes finos após o preview (com precisão)

```text
Ajuste e gere novos snapshots antes de renderizar:
- t=4.2s · Cena 1 · reduzir zoom do print-1 para não encostar na borda esquerda.
- t=15.0s · Cena 3 · reforçar blur de privacidade no topo da tela.
- Áudio · baixar BGM de 0.16 para 0.12 mantendo a locução em 1.0.
```

### 5. Criar carrossel contínuo de 6 slides para Instagram (4:5, `1080×1350px`)

```text
@[./meu-carrossel] Use a skill video-motion-kit para criar um carrossel contínuo de 6 slides
para Instagram (4:5, 1080x1350px) promovendo [MEU APP] com os prints e logo da pasta:
- Privacidade (CRÍTICO): aplique blur + tarja escura arredondada sobre qualquer dado sensível nos prints.
- Construa em panorama contínuo (6480x1350px fatiado em 6 PNGs) com linha luminosa e grid conectando os slides,
  margens laterais de 80px, contador 01/06..06/06 e "Arraste →" nos slides 1 a 5.
- 1 título curto bold + 1 subtítulo direto (máx. 2 linhas, sem palavra órfã) + mockup 3D em destaque por slide.
- Exporte os 6 PNGs 1080x1350 em exports/, gere a prévia panorâmica e inspecione todos visualmente.
```

> Biblioteca completa com **10 prompts prontos** (incluindo *carrossel Instagram 4:5*, *talking-head*, *Reels/Shorts*, *Motion Showreel*, *site para vídeo* e *Blender 3D Cycles*) em [`skills/video-motion-kit/references/prompts-and-structure.md`](skills/video-motion-kit/references/prompts-and-structure.md).

---

## Pré-requisitos recomendados para produção de vídeo

- **Node.js 22+** (para HyperFrames CLI e `npx skills`)
- **Git** (com suporte a `sparse-checkout` para clonar apenas as skills do `herk-edit-kit`)
- **FFmpeg + FFprobe (full build)** no `PATH`
- **Google Chrome / Chromium** (usado pelo HyperFrames para captura de frames)
- **Python 3.10+** com `numpy` e `faster-whisper` (opcional: transcrição local palavra por palavra e pós-processamento de assets)
- **Blender 5+** (opcional: apenas quando usar a skill `blender-3d-motion`)

---

## Estrutura do repositório

```text
video-motion-kit/
├── README.md
├── LICENSE
├── examples/
│   ├── meu-carro-anuncio/                        # Exemplo real 9:16 60fps (código + assets mascarados + MP4)
│   │   ├── README.md
│   │   ├── REVIEW.md
│   │   ├── preview-frames.jpg
│   │   ├── hyperframes.json
│   │   ├── index.html
│   │   ├── transcript_words.json
│   │   ├── assets/
│   │   ├── compositions/
│   │   └── renders/meucarro-anuncio-9x16-60fps.mp4
│   └── meu-carro-marketplace-carrossel/          # Exemplo real Carrossel 4:5 (panorama + 6 PNGs + assets mascarados)
│       ├── README.md
│       ├── hyperframes.json
│       ├── index.html
│       ├── assets/
│       └── exports/
│           ├── slide-01-capa.png .. slide-06-cta-meucarro.png
│           ├── preview-carrossel-continuo.jpg
│           └── preview-grade-3x2.jpg
└── skills/
    └── video-motion-kit/
        ├── SKILL.md                              # Skill única (ponto de entrada)
        ├── references/
        │   ├── install-guide.md                  # Passo a passo completo de instalação
        │   ├── prompts-and-structure.md          # Organização de artefatos + 10 prompts prontos
        │   ├── skill-matrix.md                   # Mapa das 19 skills e roteamento
        │   ├── production-playbook.md            # Playbook unificado de produção e QA
        │   ├── instagram-carousel.md             # Guia completo de Carrossel Contínuo Instagram 4:5
        │   └── blender-3d-motion.md              # Guia completo Blender + Cycles headless
        ├── templates/
        │   └── blender-3d-motion/
        │       └── SKILL.md.tmpl                 # Template da skill standalone blender-3d-motion
        └── scripts/
            ├── install-kit.ps1                   # Instalador automatizado Windows
            └── install-kit.sh                    # Instalador automatizado macOS/Linux
```

## Licença

MIT — os scripts e a documentação deste kit estão sob licença MIT. As skills instaladas de repositórios externos mantêm as respectivas licenças de seus autores originais (`heygen-com/hyperframes`, `nateherkai/herk-edit-kit`, `bradautomates/claude-video`, `coreyhaines31/marketingskills`).
