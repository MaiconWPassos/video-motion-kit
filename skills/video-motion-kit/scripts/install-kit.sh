#!/usr/bin/env bash
set -euo pipefail

# Instala o stack completo de 19 skills de vídeo e motion:
# - HeyGen HyperFrames (4 do núcleo)
# - Nate Herk Edit Kit (12 skills via sparse-checkout, preservando as 3 da HeyGen)
# - Brad Automates (watch)
# - Corey Haines (copywriting)
# - blender-3d-motion (template local adaptado)

SCOPE="project"
PROJECT_DIR="$(pwd)"
TARGET_DIR=""
AGENT="antigravity"
TEMP_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --scope) SCOPE="$2"; shift 2 ;;
    --project-dir) PROJECT_DIR="$2"; shift 2 ;;
    --target-dir) TARGET_DIR="$2"; shift 2 ;;
    --agent) AGENT="$2"; shift 2 ;;
    --temp-dir) TEMP_DIR="$2"; shift 2 ;;
    -h|--help)
      echo "Uso: $0 [--scope project|global] [--project-dir DIR] [--target-dir DIR] [--agent antigravity] [--temp-dir DIR]"
      exit 0
      ;;
    *) echo "Opção desconhecida: $1" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BLENDER_TMPL="$SKILL_ROOT/templates/blender-3d-motion/SKILL.md.tmpl"

if [[ -z "$TARGET_DIR" ]]; then
  if [[ "$SCOPE" == "global" ]]; then
    TARGET_DIR="$HOME/.gemini/config/skills"
  else
    TARGET_DIR="$(cd "$PROJECT_DIR" && pwd)/.agents/skills"
  fi
fi
mkdir -p "$TARGET_DIR"

OWN_TEMP=0
if [[ -z "$TEMP_DIR" ]]; then
  TEMP_DIR="$(mktemp -d)"
  OWN_TEMP=1
else
  mkdir -p "$TEMP_DIR"
fi

cleanup() {
  if [[ "$OWN_TEMP" -eq 1 && -d "$TEMP_DIR" ]]; then
    rm -rf "$TEMP_DIR"
  fi
}
trap cleanup EXIT

export TMPDIR="$TEMP_DIR"

SCOPE_ARGS=()
if [[ "$SCOPE" == "global" ]]; then
  SCOPE_ARGS=(-g)
fi

echo "=== Video Motion Kit Installer ==="
echo "Scope     : $SCOPE"
echo "TargetDir : $TARGET_DIR"
echo "TempDir   : $TEMP_DIR"
echo ""

DEFAULT_GLOBAL="$HOME/.gemini/config/skills"

echo "[1/5] Instalando 4 skills do núcleo HeyGen (heygen-com/hyperframes)..."
(
  [[ "$SCOPE" == "project" ]] && cd "$PROJECT_DIR"
  npx -y skills add heygen-com/hyperframes "${SCOPE_ARGS[@]}" -a "$AGENT" --copy \
    --skill hyperframes hyperframes-cli hyperframes-registry media-use -y
)
if [[ "$SCOPE" == "global" && "$TARGET_DIR" != "$DEFAULT_GLOBAL" ]]; then
  for core in hyperframes hyperframes-cli hyperframes-registry media-use; do
    if [[ -d "$DEFAULT_GLOBAL/$core" ]]; then
      rm -rf "$TARGET_DIR/$core"
      cp -R "$DEFAULT_GLOBAL/$core" "$TARGET_DIR/$core"
    fi
  done
fi

echo ""
echo "[2/5] Instalando 12 skills do Nate Herk (sparse-checkout; mantendo versão da HeyGen)..."
NATE_CLONE="$TEMP_DIR/herk-edit-kit"
rm -rf "$NATE_CLONE"
git clone --depth 1 --filter=blob:none --sparse https://github.com/nateherkai/herk-edit-kit.git "$NATE_CLONE"
git -C "$NATE_CLONE" sparse-checkout set .agents/skills

for dir in "$NATE_CLONE/.agents/skills"/*; do
  [[ -d "$dir" ]] || continue
  name="$(basename "$dir")"
  case "$name" in
    hyperframes|hyperframes-cli|hyperframes-registry)
      echo "  [SKIP] $name (preservando versão da HeyGen)"
      continue
      ;;
  esac
  rm -rf "$TARGET_DIR/$name"
  cp -R "$dir" "$TARGET_DIR/$name"
  echo "  [OK] $name -> $TARGET_DIR/$name"
done

echo ""
echo "[3/5] Instalando skill watch (bradautomates/claude-video)..."
(
  [[ "$SCOPE" == "project" ]] && cd "$PROJECT_DIR"
  npx -y skills add bradautomates/claude-video "${SCOPE_ARGS[@]}" -a "$AGENT" --copy --skill watch -y
)
if [[ "$SCOPE" == "global" && "$TARGET_DIR" != "$DEFAULT_GLOBAL" && -d "$DEFAULT_GLOBAL/watch" ]]; then
  rm -rf "$TARGET_DIR/watch"
  cp -R "$DEFAULT_GLOBAL/watch" "$TARGET_DIR/watch"
fi

echo ""
echo "[4/5] Instalando skill copywriting (coreyhaines31/marketingskills)..."
(
  [[ "$SCOPE" == "project" ]] && cd "$PROJECT_DIR"
  npx -y skills add coreyhaines31/marketingskills "${SCOPE_ARGS[@]}" -a "$AGENT" --copy --skill copywriting -y
)
if [[ "$SCOPE" == "global" && "$TARGET_DIR" != "$DEFAULT_GLOBAL" && -d "$DEFAULT_GLOBAL/copywriting" ]]; then
  rm -rf "$TARGET_DIR/copywriting"
  cp -R "$DEFAULT_GLOBAL/copywriting" "$TARGET_DIR/copywriting"
fi

echo ""
echo "[5/5] Instalando skill blender-3d-motion (template local)..."
mkdir -p "$TARGET_DIR/blender-3d-motion"
cp "$BLENDER_TMPL" "$TARGET_DIR/blender-3d-motion/SKILL.md"
echo "  [OK] blender-3d-motion -> $TARGET_DIR/blender-3d-motion"

echo ""
echo "=== Verificação Final (19 skills) ==="
EXPECTED=(
  hyperframes hyperframes-cli hyperframes-registry media-use
  cut-mistakes cut-silences edit-video gsap
  hyperframes-video-beats make-a-video motion-showreel
  short-form-edit short-form-video style-library
  video-storytelling website-to-hyperframes
  watch copywriting blender-3d-motion
)

MISSING=0
for s in "${EXPECTED[@]}"; do
  if [[ -f "$TARGET_DIR/$s/SKILL.md" ]]; then
    echo "  ✓ $s"
  else
    echo "  ✗ $s (AUSENTE)"
    MISSING=1
  fi
done

if [[ "$MISSING" -ne 0 ]]; then
  echo "Erro: uma ou mais skills não foram instaladas corretamente." >&2
  exit 1
fi

echo ""
echo "Concluído! Todas as 19 skills foram instaladas em: $TARGET_DIR"
