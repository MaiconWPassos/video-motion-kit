# Review — meucarro.app Vertical Ad (9:16, 1080×1920, 60fps)

## Creative Calls
- **Brand palette & dark-mode logo adaptation:** Preserved the official `logo.png` geometry (`640×162`), retaining the exact yellow car mark (`#FFC400`) and converting the dark `"meucarro"` wordmark (`x >= 170`) to pure white (`#FAFAFC`) in `assets/logo-dark.png` so it sits natively on `#0B0B0F` dark mode without redrawing.
- **3D motion stage:** Built a dark automotive carbon stage (`#0B0B0F`) with a continuous 3D perspective grid, subtle dual ambient lighting, and 3D titanium-bezel phone mockups using perspective rotations (`rotateX`/`rotateY`), spring entrances (`back.out`), smooth float, 3D card flip transitions, and unclipped zoom punch-ins.
- **Privacy protection (CRITICAL):** Audited all 6 app screenshots pixel by pixel. Identified personal names and `@handles` on two user cards in `print-5.png` and baked heavy Gaussian blur (`sigma=18`) + dark-mode rounded pills (`#12121A`) directly into `assets/print-5.png`, keeping `"· 1 carro"`, `"Visitar"`, and `"Cancelar"` sharp. No raw unmasked PII is stored in this repository.
- **Audio & timing:** Transcribed the voiceover (`38.426s`, 104 words) with word-level timestamps via `faster-whisper` (`small`, Portuguese) and synchronized every scene cut, 3D flip, 25 caption groups (with active word highlight), and SFX peak to the spoken words. Used a CC0 Drift Phonk track aligned so its main beat drop lands at `t = 4.0s` right on *"mas o meucarro.app conta!"*, mixed at `0.16` (~15% relative to normalized voiceover).

## Fixes Applied During Visual Review
1. **3D shadow Z-plane intersection (P0):** Separated shadow/glow layers into flat `z-index: 1` backdrops behind each `preserve-3d` phone stage so tilted 3D cards never clip diagonally against their shadow plane.
2. **Zoom margin clipping (P0):** Adjusted `scene-1-hook` (`print-3.png`) and `scene-4-premium` (`print-6.png`) zoom curves + wrapper grouping so `"R$ 15.600,00"` and `"Gastos / Total R$ 200,00"` remain 100% unclipped with generous breathing room below top headers.
3. **Caption spacing & lint contract (P0):** Increased word gap to `20px` with vertical micro-pop (`y: -3px`, `scale: 1.03`), used standard `.clip` + `data-start` + `data-duration`, and removed initial `tl.set(..., 0)` and tween overlaps.

## Verification
- **`hyperframes check --json`:** Passed with **0 errors and 0 warnings** across `lint`, `runtime`, `layout`, `contrast` (26/26), and `craft` (308 samples).
- **Visual inspection:** Verified 15 contact-sheet snapshots, close-ups of `print-3`, `print-5` (privacy), `print-6`, and CTA end card, plus frames decoded directly from the rendered MP4 (`preview-frames.jpg`).
- **Audio:** Measured `-17.2 LUFS` integrated, `-3.6 dBTP` true peak, `0` clipping via `hyperframes audio` / `ffprobe` (measured programmatically, not listened to by ear).
