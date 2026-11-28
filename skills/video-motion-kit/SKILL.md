---
name: video-motion-kit
description: >-
  All-in-one video production, motion graphics, Instagram carousels, copywriting, and
  kit-bootstrap skill. Use when setting up a new video/marketing project to install the
  complete 19-skill stack (HeyGen HyperFrames core, Nate Herk Edit Kit without HyperFrames
  conflicts, watch, copywriting, and blender-3d-motion), or when planning, scripting,
  editing, animating, auditing, and rendering vertical ads (9:16), Reels/Shorts,
  continuous Instagram 4:5 carousel slide decks (1080x1350px), talking-head videos,
  showreels, website promos, or procedural Blender 3D films.
---

# Video Motion Kit (Skill Única & Bootstrap)

Esta skill concentra em um único ponto de entrada:
1. **Bootstrap passo a passo** para instalar todas as **19 skills especializadas** em qualquer projeto novo (`.agents/skills/`) ou globalmente (`~/.gemini/config/skills/`), preservando a precedência oficial da HeyGen.
2. **Roteamento e playbook unificado** de produção de vídeo, motion graphics 3D em HyperFrames/GSAP, **carrosséis contínuos de Instagram (4:5, `1080×1350px`)**, copy de conversão, revisão visual, privacidade de prints, áudio normalizado e Blender procedural.

## 1. Quando instalar o kit completo vs. usar direto

- **Novo projeto ou nova máquina pedindo instalação do stack completo:** siga [references/install-guide.md](references/install-guide.md) ou execute os instaladores prontos em [scripts/install-kit.ps1](scripts/install-kit.ps1) (Windows) / [scripts/install-kit.sh](scripts/install-kit.sh) (macOS/Linux).
- **Produção imediata de vídeo/anúncio/copy:** aplique o roteamento abaixo e leia apenas a referência necessária (progressive disclosure).

## 2. Mapa rápido de decisão (19 skills unificadas)

Consulte o catálogo completo em [references/skill-matrix.md](references/skill-matrix.md).

| Objetivo do usuário | Fluxo / Skill principal | Referência neste kit |
| --- | --- | --- |
| Instalar o stack de 19 skills em projeto novo ou global | `scripts/install-kit.ps1` ou `.sh` | [references/install-guide.md](references/install-guide.md) |
| Organizar pastas/artefatos ou escolher prompt pronto | Templates de pastas + 10 prompts prontos | [references/prompts-and-structure.md](references/prompts-and-structure.md) |
| Anúncio vertical 9:16 (Reels/TikTok/Shorts), promo de app, vídeo em HTML/GSAP | `hyperframes` + `hyperframes-cli` + `hyperframes-registry` + `media-use` + `gsap` + `short-form-edit` | [references/production-playbook.md](references/production-playbook.md) |
| **Carrossel contínuo para Instagram (4:5, `1080×1350px` / slides estáticos)** | Panorama HTML/CSS (`N×1080×1350`) + GSAP stepping + `hyperframes snapshot` + FFmpeg previews | [references/instagram-carousel.md](references/instagram-carousel.md) |
| Edição completa de talking-head longo | `edit-video` → `cut-silences` → `cut-mistakes` → `video-storytelling` → `hyperframes-video-beats` → `style-library` | [references/skill-matrix.md](references/skill-matrix.md) |
| Showreel / brand reel no ritmo de BPM | `motion-showreel` + `gsap` + `hyperframes` | [references/skill-matrix.md](references/skill-matrix.md) |
| Vídeo a partir de URL / site existente | `website-to-hyperframes` + `hyperframes` | [references/skill-matrix.md](references/skill-matrix.md) |
| Assistir e analisar vídeo de referência (URL ou local) | `watch` (`bradautomates/claude-video`) | [references/skill-matrix.md](references/skill-matrix.md) |
| Copy de anúncio, hook, landing page ou CTA | `copywriting` (`coreyhaines31/marketingskills`) | [references/skill-matrix.md](references/skill-matrix.md) |
| Cena 3D raytraced/path-traced em **Blender / Cycles** via Python headless | `blender-3d-motion` *(nunca ativar para HTML/GSAP)* | [references/blender-3d-motion.md](references/blender-3d-motion.md) |

## 3. Passo a passo resumido para instalar o stack em novos projetos

### Regra de ouro de precedência
- **Sempre manter a versão da HeyGen** para as 4 skills do núcleo: `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`.
- **Nunca instalar** `hyperframes`, `hyperframes-cli` e `hyperframes-registry` vindas do `nateherkai/herk-edit-kit`.
- **Usar `git sparse-checkout`** ao clonar `nateherkai/herk-edit-kit` (apenas `.agents/skills`) para não baixar gigabytes de `.mp4` e evitar erro de `No space left on device`.

### Execução rápida (Windows PowerShell)
```powershell
# No projeto novo (.agents/skills/)
.\scripts\install-kit.ps1 -Scope project -ProjectDir "C:\caminho\do\novo-projeto"

# Global para Antigravity (~/.gemini/config/skills/) com temp em outro disco se C: estiver cheio
.\scripts\install-kit.ps1 -Scope global -TempDir "D:\_tmp_skills_install"
```

### Execução rápida (macOS / Linux)
```bash
# No projeto novo (.agents/skills/)
bash ./scripts/install-kit.sh --scope project --project-dir /caminho/do/novo-projeto

# Global para Antigravity (~/.gemini/config/skills/)
bash ./scripts/install-kit.sh --scope global
```

### Validação obrigatória pós-instalação
1. Confirmar presença das 19 pastas com `SKILL.md` válido.
2. Confirmar que `hyperframes`, `hyperframes-cli`, `hyperframes-registry` e `media-use` apontam para o launcher oficial da HeyGen (`plugin-cli.mjs`).
3. Confirmar que não existem pastas temporárias remanescentes.

## 4. Regras inegociáveis de produção (resumo)

Leia detalhes completos em [references/production-playbook.md](references/production-playbook.md):

1. **Privacidade em prints (P0):** inspecione *todos* os prints pixel a pixel antes de compor. Qualquer nome completo, `@usuário`, CPF, placa, e-mail, telefone ou endereço deve ser blindado direto no asset (blur pesado + tarja discreta combinando com o tema) e re-verificado visualmente.
2. **Áudio é o relógio mestre:** transcreva a locução com timestamps por palavra (`faster-whisper` / `hyperframes transcribe`), trave cortes, legendas e picos de SFX nas falas, mantenha BGM em ~15% da voz normalizada (`-16 LUFS` voz, `-1 dBTP` ou menor no mix final, 0 clips) e informe que o áudio foi medido tecnicamente.
3. **Contrato HyperFrames:** `class="clip"` + `data-start` + `data-duration` (nunca `data-end`), `gsap.fromTo()` (nunca `from` em sub-comps), nunca CSS `transform` em elemento animado pelo GSAP, nunca tween de `display`/`visibility` em `.clip`, nunca `Math.random()` ou `repeat: -1`, e separar sombras 2D fora de containers `preserve-3d` para evitar corte diagonal no plano Z.
4. **Safe Zone vertical (9:16 1080×1920) e Carrossel 4:5 (1080×1350):** em Reels/TikTok mantenha textos, legendas e CTA fora dos 20% inferiores (`y < 1536px`) e 15% da direita (`x < 918px`). Em carrosséis 4:5 ([references/instagram-carousel.md](references/instagram-carousel.md)), use margens laterais seguras de `80px`, panorama contínuo de `N×1080×1350px`, 1 título + 1 subtítulo (máx. 2 linhas, sem palavra órfã) e valide todos os PNGs + prévia panorâmica visualmente.
5. **Portão de QA antes do render final:** rode `hyperframes check --json` (alvo: 0 erros, 0 avisos), abra contact sheets/snapshots de todas as cenas, corrija defeitos com números exatos e só então renderize o MP4 final + verifique frames decodificados e `ffprobe`.
6. **Disco & memória (Windows):** se `C:` estiver com pouco espaço livre, redirecione `TEMP`, `TMP` e `--frames-cache-dir` para um disco com folga e limite `--workers 2` quando a RAM livre estiver baixa.
