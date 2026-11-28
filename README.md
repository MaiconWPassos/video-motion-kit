# video-motion-kit

Skill única (`video-motion-kit`) que consolida **todas as 19 skills** de produção de vídeo, motion graphics 3D, edição talking-head, copywriting, análise de vídeos e Blender procedural em um **único repositório instalável** — com guia passo a passo e scripts automatizados para replicar o setup completo em qualquer projeto novo ou máquina nova.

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
└── skills/
    └── video-motion-kit/
        ├── SKILL.md                              # Skill única (ponto de entrada)
        ├── references/
        │   ├── install-guide.md                  # Passo a passo completo de instalação
        │   ├── skill-matrix.md                   # Mapa das 19 skills e roteamento
        │   ├── production-playbook.md            # Playbook unificado de produção e QA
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
