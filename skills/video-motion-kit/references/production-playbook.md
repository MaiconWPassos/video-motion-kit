# Playbook Unificado de Produção e QA (Anúncios 9:16, HyperFrames & 3D)

Boas práticas consolidadas das 19 skills e validadas em produção real (incluindo armadilhas encontradas e resolvidas).

---

## 1. Auditoria de Assets e Privacidade (Antes de escrever código)

1. **Inspecione visualmente 100% dos prints e logos** antes de montar qualquer cena.
2. **Privacidade / PII (P0):**
   - Procure nomes completos, `@usuários`, CPF/RG, placas de carro, e-mails, telefones, endereços e dados bancários.
   - Aplique a proteção **diretamente no asset processado** (ex.: `gblur=sigma=18` + tarja arredondada discreta no tom do tema escuro) para que nunca haja risco de vazar um frame sem blur durante transições.
   - Re-inspecione o PNG mascarado antes de usá-lo.
3. **Logos em Dark Mode:**
   - Verifique se o PNG transparente tem texto escuro (ex.: wordmark preto). Sobre `#0B0B0F` ele some!
   - Nunca redesenhe o logo do zero; preserve 100% da geometria original e crie uma variante dark-mode (recolorindo apenas o wordmark escuro para `#FAFAFC` mantendo o alpha original e o símbolo intacto, ou usando badge de alto contraste).

---

## 2. Sincronização de Áudio, Trilha e SFX

1. **Transcrição palavra por palavra:**
   - Com locução externa, obtenha timestamps exatos por palavra (`faster-whisper` com `language="pt"` + `word_timestamps=True`, ou `hyperframes transcribe --model small --language pt`).
   - Se o PyAV falhar no `faster-whisper`, decodifique o áudio com `ffmpeg` para PCM float32 16 kHz mono e passe o array `numpy` direto para `model.transcribe()`.
2. **Alinhamento de cenas e legendas:**
   - Trave cada corte de cena e giro 3D na palavra-âncora exata da locução.
   - Grupos de legenda curtos (2–4 palavras para alta energia), um grupo visível por vez, destaque ativo na cor da marca (`#FFC400` ou accent do cliente) com espaçamento horizontal generoso (`gap: 20px`) e micro-elevação (`y: -3px`, `scale: 1.03`) para evitar colisão entre palavras.
3. **Trilha (BGM) e SFX:**
   - Normalize a locução (`-16 LUFS`, `TP -1.5 dBTP`).
   - Use trilha CC0/royalty-free (Openverse CC0 ou catálogo HeyGen autenticado), abra um recorte sutil de EQ na região da voz (`~2.2 kHz`, `-3 dB`), normalize para `-16 LUFS` e posicione em `data-volume="0.15"`–`"0.16"` (~15% da voz). Alinhe o *drop* da trilha na virada do gancho.
   - Use SFX da biblioteca local (`whoosh`, `pop`, `impact`, `sparkle`), rotacionando 2–3 variações de `whoosh` (pitch/velocidade leve) e compensando o tempo de pico (ex.: `whoosh` atinge pico em `+0.16s`, então dispare ~`0.14s` antes do corte).
   - Mantenha todas as trilhas de áudio sem sobreposição dentro da mesma lane (`data-track-index`).
   - Verifique o MP4 final com `hyperframes audio <video> --json`: **0 clips**, pico real `<= -1 dBTP` e loudness social (`-17` a `-14 LUFS`). Sempre informe que o áudio foi verificado por medição, não ouvido.

---

## 3. Contrato Técnico HyperFrames & Armadilhas de 3D CSS

1. **Launcher oficial:** rode comandos via `node "<SKILLS>/hyperframes/scripts/plugin-cli.mjs" <cmd>`.
2. **Estrutura de sub-composições:**
   - Raiz (`index.html`): documento HTML completo com `data-width="1080" data-height="1920" data-fps="60" data-duration="..."`.
   - Cenas (`compositions/*.html`): tudo dentro de `<template>`, root estilizado como `#root`, mesmo `data-composition-id` no host, no `#root` e na chave `window.__timelines["<id>"]`.
3. **Regras GSAP que evitam erros de lint:**
   - Sempre use `gsap.fromTo()` (nunca `gsap.from()` solto) dentro de sub-composições.
   - Nunca coloque `transform:` no CSS de um elemento que o GSAP anima (`gsap_css_transform_conflict`).
   - Nunca use `tl.set(..., 0)` para esconder elementos iniciais (`gsap_timeline_set_initial_hide`): defina `opacity: 0` no CSS.
   - Nunca anime `display`/`visibility`/`autoAlpha` em elemento `.clip`: anime um elemento filho.
   - Nunca use `data-end` no HTML: use `class="clip" data-start="..." data-duration="..."`.
   - Nunca deixe dois tweens do mesmo elemento sobreporem propriedades no mesmo intervalo de tempo (`overlapping_gsap_tweens`).
   - Zero `Math.random()`, `Date.now()` ou `repeat: -1`.
4. **Armadilha clássica de 3D CSS (Z-plane shadow clip):**
   - **Nunca** coloque o elemento de sombra/halo dentro do mesmo container `transform-style: preserve-3d` do mockup que rotaciona em `rotationY`/`rotationX`. Quando o card gira em 3D, ele atravessa o plano `z = 0` da sombra e cria um corte diagonal escuro sobre a tela!
   - **Solução:** coloque sombras e glows em um container 2D plano (`z-index: 1`) **fora** do palco `preserve-3d` (`z-index: 5`).
5. **Zoom sem cortar bordas:**
   - Em prints de app com margens estreitas, evite `scale > 1.15` apenas na imagem interna. Prefira combinar um leve zoom interno (`1.05–1.07`) com o zoom do próprio mockup 3D (`1.12–1.18`), mantendo destaques luminosos dentro do mesmo wrapper da imagem para ficarem 100% travados no pixel.

---

## 4. Safe Zone Vertical (Reels, TikTok & Shorts — 1080×1920)

- **Regra de anúncio:** nada importante nos **20% inferiores** (`y >= 1536px`, botão de CTA do anúncio) nem nos **15% da lateral direita** (`x >= 918px`, ícones laterais).
- **Layout testado e equilibrado (1080×1920):**
  - Frase curta de apoio (2–3 palavras): `top: ~196px`, largura centralizada `<= 760px`.
  - Mockup 3D do app: `468×948px`, `top: 325px`, centralizado em `x = 540` (`x ∈ [306, 774]`, >28% livres à direita).
  - Legendas limpas sincronizadas: `top: 1345px`, altura `~90px` (`y <= 1455px`, >24% livres abaixo), largura máxima da pílula `<= 740px`.
  - Cena final (Logo + URL + seta animada): `y ∈ [580, 1200]`, 100% dentro da área segura.

---

## 5. Gate de Verificação e Render Seguro (Windows / Disco / RAM)

1. Rode `hyperframes check --json` e zere erros e avisos (`lint`, `runtime`, `layout`, `contrast`, `craft`).
2. Rode `hyperframes snapshot --at ...` cobrindo **Frame 0** (nunca preto!), cada cena, cada zoom, telas com privacidade mascarada e CTA final. Inspecione os contact sheets e close-ups.
3. Antes do render em máquinas com disco `C:` apertado ou RAM baixa:
   - Defina `TEMP`, `TMP` e `--frames-cache-dir` para um disco com espaço livre (ex.: `D:`).
   - Use `--workers 2` se a memória disponível for reduzida.
   - Renderize com `--fps 60 --quality delivery -o renders/<nome>.mp4`.
4. Pós-render obrigatório:
   - Confirme dimensões, fps, codec e duração via `ffprobe`.
   - Extraia frames decodificados direto do MP4 e inspecione visualmente.
   - Confirme loudness e pico real com `hyperframes audio <mp4> --json`.
   - Limpe pastas temporárias ao final.
