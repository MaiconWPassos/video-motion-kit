# Passo a Passo de Instalação em Novos Projetos (ou Global)

Este guia detalha como instalar a skill única `video-motion-kit` e expandir todo o conjunto de **19 skills** em qualquer projeto novo ou máquina nova, sem conflitos e sem estourar o espaço em disco.

---

## Etapa 1 — Instalar a skill única `video-motion-kit`

### Em um projeto específico (`.agents/skills/`)
```bash
cd /caminho/do/novo-projeto
npx -y skills add maiconwpassos/video-motion-kit --copy -y
```

### Globalmente (funciona em todos os projetos)
```bash
# Antigravity (~/.gemini/config/skills/)
npx -y skills add maiconwpassos/video-motion-kit -g -a antigravity --copy -y

# Claude Code / Codex / agentes padrão detectados
npx -y skills add maiconwpassos/video-motion-kit -g --copy -y
```

---

## Etapa 2 — Expandir o stack completo de 19 skills

### Caminho A — Via script automatizado (recomendado)

**Windows (PowerShell):**
```powershell
# Escopo de projeto (.agents/skills/)
.\skills\video-motion-kit\scripts\install-kit.ps1 -Scope project -ProjectDir .

# Escopo global Antigravity (~/.gemini/config/skills/)
.\skills\video-motion-kit\scripts\install-kit.ps1 -Scope global

# Com diretório temporário em outro disco (útil se C: tiver < 2 GB livres)
.\skills\video-motion-kit\scripts\install-kit.ps1 -Scope global -TempDir "D:\_tmp_skills_install"
```

**macOS / Linux (Bash):**
```bash
# Escopo de projeto (.agents/skills/)
bash ./skills/video-motion-kit/scripts/install-kit.sh --scope project --project-dir .

# Escopo global Antigravity (~/.gemini/config/skills/)
bash ./skills/video-motion-kit/scripts/install-kit.sh --scope global

# Escopo global em outro diretório (ex: Claude Code)
bash ./skills/video-motion-kit/scripts/install-kit.sh --scope global --target-dir "$HOME/.claude/skills"
```

---

### Caminho B — Instalação manual passo a passo (comandos equivalentes)

Use esta sequência se preferir executar cada repositório manualmente:

#### 1. HeyGen HyperFrames (4 skills do núcleo)
```bash
npx -y skills add heygen-com/hyperframes -g -a antigravity --copy \
  --skill hyperframes hyperframes-cli hyperframes-registry media-use -y
```
*(Para escopo de projeto, remova `-g`.)*

#### 2. Nate Herk Edit Kit (12 skills via *sparse-checkout*, excluindo as 3 da HeyGen)
> **Por que usar sparse-checkout?** O repositório `nateherkai/herk-edit-kit` contém vários arquivos `.mp4` pesados em `examples/` e `video-projects/`. O sparse-checkout baixa apenas `.agents/skills` (alguns kilobytes) e evita erro de `No space left on device`. Além disso, copia também `motion-showreel` sem bloqueio de parser YAML estrito.

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/nateherkai/herk-edit-kit.git /tmp/herk-edit-kit
git -C /tmp/herk-edit-kit sparse-checkout set .agents/skills
```

Copie todas as pastas de `/tmp/herk-edit-kit/.agents/skills/` para o destino (`~/.gemini/config/skills/` ou `.agents/skills/`), **exceto**:
- `hyperframes` (fica a versão da HeyGen)
- `hyperframes-cli` (fica a versão da HeyGen)
- `hyperframes-registry` (fica a versão da HeyGen)

As **12 skills instaladas** deste kit são:
`cut-mistakes`, `cut-silences`, `edit-video`, `gsap`, `hyperframes-video-beats`, `make-a-video`, `motion-showreel`, `short-form-edit`, `short-form-video`, `style-library`, `video-storytelling`, `website-to-hyperframes`.

#### 3. Brad Automates — `watch` (1 skill)
```bash
npx -y skills add bradautomates/claude-video -g -a antigravity --copy --skill watch -y
```

#### 4. Corey Haines — `copywriting` (1 skill)
```bash
npx -y skills add coreyhaines31/marketingskills -g -a antigravity --copy --skill copywriting -y
```

#### 5. Blender 3D Procedural — `blender-3d-motion` (1 skill)
Copie `templates/blender-3d-motion/SKILL.md.tmpl` para `<destino>/blender-3d-motion/SKILL.md`.

---

## Etapa 3 — Verificação pós-instalação

Confira se todas as **19 skills** têm `SKILL.md` válido e que não houve sobrescrita das 4 skills da HeyGen:

- As 4 skills da HeyGen (`hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`) devem referenciar `plugin-cli.mjs` no topo do `SKILL.md`.
- Se estiver no Windows com pouco espaço em `C:`, sempre configure `HYPERFRAMES_EXTRACT_CACHE_DIR` e `TEMP`/`TMP` para um disco com espaço livre ao rodar `hyperframes render`.

---

## Como publicar este repositório no GitHub (primeira vez)

Dentro da pasta `video-motion-kit`:

```powershell
# 1. Autenticar no GitHub CLI (abre navegador para login OAuth)
gh auth login

# 2. Criar o repositório público na sua conta e fazer push da branch main
gh repo create maiconwpassos/video-motion-kit --public --source=. --remote=origin --push
```

Depois disso, qualquer projeto novo poderá instalar com um único comando:

```bash
npx skills add maiconwpassos/video-motion-kit --copy -y
```
