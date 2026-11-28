# Blender 3D Motion Graphics From Code (Referência)

Resumo operacional da skill standalone `blender-3d-motion`, adaptada de *"Claude + Blender: Make 3D Motion Graphics From Code"* (Nate Herk / AI Automation Society, baseado no método Motion Engineering de rari `@0xwhrrari`).

> **Escopo estrito:** Use este pipeline **somente** quando o objetivo for renderização 3D procedural em **Blender + Cycles** via Python headless (`blender -b`). Para vídeos em HTML/CSS/GSAP, continue usando HyperFrames (`production-playbook.md`).

## Pré-requisitos
- **Blender 5+** (instalado ou portátil, acessível via `blender -b --version`)
- **Node.js + Puppeteer** (`npm i puppeteer`) para gerar texturas de interface (ex.: `3840×2160`) e frames de canvas
- **Python 3** com `numpy`, `scipy` e `pedalboard`
- **FFmpeg (full build)** — builds mínimos não têm filtros como `vignette`
- **GPU NVIDIA** recomendada para Cycles OptiX/CUDA (CPU funciona, mas é bem mais lento)

## Arquitetura: `timeline.py` único
Um único arquivo `timeline.py` centraliza posições de interface (px), timestamps de eventos, poses, movimentos de câmera e impactos de som:

| Peça | Ferramenta | Saída |
| --- | --- | --- |
| Timeline | `timeline.py` | Coordenadas, timestamps, saltos/poses, câmera e cues de som |
| Interface | HTML + Puppeteer (`build_ui.py`, `render_ui.js`, `src/ui.html`) | Workspace em alta resolução (`3840×2160`) |
| Comp | HTML Canvas (`src/comp.html`) | Composição dinâmica frame a frame |
| Mundo 3D | Blender Python headless (`scene.py`, `gpu.py`, `render.py`, `render_chunks.sh`) | Painéis de vidro, hero 3D, câmera, luzes e animação |
| Som | Python (`sound.py` com `numpy`, `scipy`, `pedalboard`) | Beat travado no BPM + SFX no frame exato |
| Finalização | `contact.py`, `encode.py` (FFmpeg) | Contact sheets e MP4 final |

## Brief de produção em 6 blocos
1. **BRAND:** Hero/mascote, app/interface, resultado visível construído na tela e cenário 3D.
2. **FORMAT:** Blender + Cycles GPU, resolução, fps, duração, BPM, interface HTML, comp canvas, `timeline.py`. *(Para 9:16 vertical: composição dedicada com tipografia maior e menos elementos — nunca cortar o 16:9.)*
3. **BEATS:** O que acontece em cada segundo; cada ação altera algo visível na comp.
4. **CAMERA:** Plano aberto inicial, tracking no nível do hero com profundidade de campo rasa e fechamento limpo.
5. **LOOK:** Telas emissivas sob vidro escuro brilhante, luzes fora dos reflexos especulares.
6. **CHECKS:** Contact sheet da comp → 18 stills em meia resolução (40 samples) → ajustes numéricos → render completo em chunks.

## Gates de verificação e render
1. Gerar contact sheet da interface e da comp antes de renderizar 3D.
2. Renderizar **18 stills** (meia resolução, 40 samples) e validar: legibilidade em tela de celular, alinhamento de botões/keyframes, fidelidade de cor sob AgX, ausência de reflexo branco estourado nas telas e força do frame final como pôster.
3. Renderizar em chunks retomáveis passando **`-P gpu.py` sempre** (a preferência de GPU não fica salva no `.blend`):
   ```bash
   blender -b scene.blend -P gpu.py -P render.py -- --frames 1-360 --out renders/full
   ```
4. Varrer brilho/integridade de todos os PNGs e re-renderizar somente frames quebrados ou em branco.
5. Auditar áudio: curva de loudness a cada 0,5s + **teto true-peak em `-1 dBTP`** com roll-off de agudos.
6. Encodar MP4 final:
   ```bash
   ffmpeg -framerate 30 -i renders/full/f_%04d.png -i build/sound.wav \
     -vf "vignette=angle=PI/6" -c:v libx264 -profile:v high -crf 17 \
     -pix_fmt yuv420p -c:a aac -b:a 320k -movflags +faststart -shortest film.mp4
   ```

## Troubleshooting rápido
- **Cor lavada/rosada:** AgX clareia médios → reduza exposure (ex.: `-0.4`), escureça base color e confira o hex do pixel renderizado.
- **Blocos brancos no vidro:** desabilite `visible_glossy = False` nas luzes.
- **Objetos fora do lugar ao parentear:** chame `bpy.context.view_layer.update()` antes do parenting.
- **GPU Out of Memory:** renderize em chunks pulando frames prontos.
- **Áudio distorce no celular:** aplique teto de **true-peak** em `-1 dBTP`, não apenas sample-peak limiter.
