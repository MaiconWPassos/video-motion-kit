# Organização de Artefatos e Prompts de Exemplo

Guia prático para organizar os arquivos de qualquer novo projeto de vídeo e prompts prontos para copiar, colar e adaptar.

---

## 1. Como organizar os artefatos em um novo projeto

### A. Anúncio Vertical / Promo de App (HyperFrames 9:16 ou 16:9)

Mantenha sempre os **arquivos brutos intactos** e deixe os arquivos processados (prints com blur de privacidade, logo dark-mode, áudio normalizado, BGM e SFX) dentro de `assets/`:

```text
meu-novo-anuncio/
├── brief.md                        # Opcional: roteiro, público, oferta e regras do projeto
├── raw/                            # Arquivos originais enviados (nunca sobrescrever)
│   ├── audio-locucao.mp3           # Locução mestre (evite extensão dupla como .mp3.mp3)
│   ├── logo.png                    # Logo oficial em PNG transparente (alta resolução)
│   ├── print-1.png                 # Tela 1 (em ordem narrativa)
│   ├── print-2.png                 # Tela 2
│   ├── print-3.png                 # Tela 3
│   └── print-4.png                 # Tela 4
├── assets/                         # Mídia final consumida pela composição (gerada/tratada)
│   ├── audio-locucao.mp3           # Locução normalizada (-16 LUFS)
│   ├── bgm-trilha.mp3              # Trilha de fundo (CC0/licenciada, normalizada + EQ de voz)
│   ├── logo.png                    # Logo original
│   ├── logo-dark.png               # Variante dark-mode (se o wordmark original for preto)
│   ├── print-1.png                 # Cópia limpa ou tratada
│   ├── print-2.png
│   ├── print-3.png                 # Ex.: com dados sensíveis (nomes/CPF/placas) mascarados no PNG
│   ├── print-4.png
│   └── sfx/
│       ├── whoosh-a.mp3
│       ├── whoosh-b.mp3
│       ├── pop-norm.mp3
│       └── impact-norm.mp3
├── compositions/                   # Uma sub-composição por cena + 1 trilha única de legendas
│   ├── scene-1-hook.html
│   ├── scene-2-beneficio.html
│   ├── scene-3-prova.html
│   ├── scene-4-cta.html
│   └── captions.html
├── renders/                        # Vídeos finais exportados
│   └── meu-novo-anuncio-9x16-60fps.mp4
├── hyperframes.json                # Configuração do projeto HyperFrames
├── index.html                      # Composição raiz (timeline mestre + palco + áudio)
├── transcript_words.json           # Transcrição palavra por palavra usada para sincronizar cortes e legendas
└── REVIEW.md                       # Relatório técnico de QA (auditoria, áudio, privacidade, ajustes)
```

> **Boas práticas de nomenclatura de artefatos:**
> - Use nomes minúsculos, sem espaços e sem acentos (`audio-locucao.mp3`, `print-1.png`, `logo-oficial.png`).
> - Numere os prints na ordem em que aparecem no roteiro (`print-1.png`, `print-2.png`, ...).
> - Se o projeto estiver no Windows com disco `C:` cheio, crie pastas temporárias fora do projeto em outro disco (ex.: `D:\.hf-cache`) e limpe ao terminar.

---

### B. Edição de Vídeo Talking-Head Longo (`edit-video`)

```text
video-youtube-episodio-01/
├── raw/
│   └── gravacao-bruta.mp4          # Arquivo original intocado
├── transcripts/
│   ├── raw-words.json              # Transcrição original palavra por palavra
│   └── retimed-words.json          # Transcrição ajustada após cut-silences e cut-mistakes
├── edl/
│   ├── silences-edl.json           # Lista de cortes de silêncio
│   └── mistakes-review.md          # Cortes de erros/retakes aprovados
├── assets/
│   ├── base-cut.mp4                # Vídeo já limpo (sem pausas nem erros)
│   ├── b-roll/                     # Clipes ou imagens de apoio
│   └── sfx/                        # Efeitos sutis de transição
├── compositions/
│   ├── beat-01-abertura.html
│   ├── beat-02-conceito.html
│   └── captions.html
├── renders/
│   ├── draft-v1.mp4
│   └── final-1080p.mp4
├── index.html
├── hyperframes.json
└── VERIFY.md                       # Checklist de checagem final (A/V sync, cortes, frames)
```

---

### C. Motion Graphics 3D Procedural em Blender (`blender-3d-motion`)

```text
filme-3d-blender/
├── brief.md                        # Brief em 6 blocos (BRAND, FORMAT, BEATS, CAMERA, LOOK, CHECKS)
├── timeline.py                     # Fonte única da verdade (layout, eventos, câmera, som)
├── src/
│   ├── ui.html                     # Interface renderizada via Puppeteer (3840x2160)
│   └── comp.html                   # Canvas dinâmico renderizado frame a frame
├── build_ui.py                     # Preenche HTML com coordenadas de timeline.py
├── render_ui.js                    # Puppeteer: captura interface e frames da comp
├── scene.py                        # Constrói cena 3D e keyframes no Blender headless
├── gpu.py                          # Configuração Cycles GPU (passada sempre com -P gpu.py)
├── render.py                       # Render por intervalos retomáveis (--frames)
├── render_chunks.sh                # Lote de chunks para evitar GPU OOM
├── sound.py                        # Trilha e SFX sintetizados em Python (-1 dBTP)
├── contact.py                      # Monta contact sheets (stills 40 samples + revisão)
├── encode.py                       # Montagem final via FFmpeg (CRF 17, yuv420p, AAC 320k)
├── build/
│   ├── ui.png
│   ├── comp/                       # PNGs da comp por frame
│   └── sound.wav
└── renders/
    ├── stills/                     # 18 stills meia resolução (40 samples) para aprovação
    ├── full/                       # Sequência PNG completa
    └── final.mp4
```

---

### D. Carrossel Contínuo para Instagram (4:5, `1080×1350px`)

```text
meu-carrossel-instagram/
├── raw/                            # Prints originais e logo sem alterar
│   ├── logo.png
│   ├── print-1.png                 # Um print por slide na ordem da narrativa
│   ├── print-2.png
│   └── print-N.png
├── assets/                         # Prints já auditados com blur/tarja dark de privacidade + logo-dark.png
│   ├── logo-dark.png
│   ├── print-1.png
│   └── print-N.png
├── exports/                        # Slides prontos para upload no Instagram + prévias de conferência
│   ├── slide-01-capa.png           # 1080x1350 PNG lossless
│   ├── slide-02-<tema>.png
│   ├── ...
│   ├── slide-06-cta.png
│   ├── preview-carrossel-continuo.jpg  # Faixa horizontal 0px gap validando continuidade nas emendas
│   └── preview-grade-3x2.jpg           # Grade visual rápida
├── hyperframes.json                # Configuração para captura determinística via snapshot
└── index.html                      # Panorama único (N x 1080 x 1350px) + stepping GSAP
```

---

## 2. Prompts de Exemplo (Copiar, Colar e Adaptar)

### Prompt 1 — Instalar o stack completo de 19 skills em um projeto novo

```text
Use a skill video-motion-kit para instalar o stack completo de 19 skills neste projeto
(em .agents/skills/), mantendo as 4 skills oficiais da HeyGen (hyperframes, hyperframes-cli,
hyperframes-registry, media-use) e excluindo as duplicatas do herk-edit-kit.
Se o disco C: tiver pouco espaço livre, use um diretório temporário no disco D: e limpe no final.
Ao terminar, valide e liste todas as skills instaladas.
```

---

### Prompt 2 — Criar anúncio vertical 9:16 (Reels/TikTok) com prints + locução

```text
@[./meu-anuncio] Crie um vídeo vertical de anúncio (9:16, 1080x1920, 60fps) para Instagram Reels
e TikTok promovendo [NOME DO APP/PRODUTO], usando a locução e os prints da pasta.

### Regras Obrigatórias
- Sincronização com Áudio: Use `raw/audio-locucao.mp3` como timeline mestre; transcreva palavra por
  palavra e sincronize cortes, animações 3D e legendas exatamente nas falas.
- Privacidade (CRÍTICO): Inspecione todos os prints e aplique blur + tarja discreta combinando com o
  tema escuro sobre qualquer dado sensível (nomes completos, @usuários, CPF, placas, e-mails, telefones).
- Minimalismo: Destaque total nos prints; frases curtas de impacto (máx. 3–4 palavras) e legendas limpas.
- Safe Zone: Mantenha textos, legendas e CTA fora dos 20% inferiores e dos 15% da lateral direita.

### Estilo Visual e Animações 3D
- Estética: Dark mode moderno (fundo #0B0B0F, acento [COR DA MARCA]), ritmo dinâmico de anúncio.
- Animações 3D: Mockups em perspectiva 3D fluida (rotateX/rotateY, giros 3D entre telas, flutuação suave,
  zoom punch-in sem cortar texto e física spring). Nunca deixe a imagem estática.

### Assets e Cenas
- `raw/print-1.png`: [Descrição da tela 1]
- `raw/print-2.png`: [Descrição da tela 2]
- `raw/print-3.png`: [Descrição da tela 3]
- `raw/logo.png`: Logo oficial (adaptar para dark mode se o texto for escuro)

Cena 1 (Gancho): "[Fala exata]" -> Texto 3D "[FRASE CURTA]" + giro 3D para print-1.
Cena 2 (Benefício): "[Fala exata]" -> print-1 -> print-2 com texto apoio "[FRASE CURTA]".
Cena 3 (Prova/Feature): "[Fala exata]" -> print-3 com destaque luminoso sutil + texto "[FRASE CURTA]".
Cena 4 (CTA): "[Fala exata]" -> Logo oficial centralizado + "[seu-site.app]" + seta animada para baixo.

### Áudio
- Trilha [ESTILO, ex: Drift Phonk / Eletrônica limpa] em ~15% da voz, com drop na virada do gancho.
- SFX sutis (whooshes e pops) sincronizados nos giros 3D.
- Antes do render final, rode `hyperframes check`, inspecione os snapshots e valide áudio (-1 dBTP, 0 clips).
```

---

### Prompt 3 — Editar vídeo longo talking-head (YouTube / Aula)

```text
Use a skill edit-video para editar a gravação em raw/gravacao-bruta.mp4.
1. Transcreva com timestamps por palavra.
2. Remova silêncios longos com cut-silences mantendo respiração natural.
3. Liste os candidatos de erros/retakes com cut-mistakes para eu aprovar antes de cortar.
4. Planeje o arco visual com video-storytelling e overlays minimalistas com hyperframes-video-beats
   usando o estilo dark graph-paper.
5. Rode preflight/check, me mostre o preview e depois gere o MP4 final com VERIFY.md.
```

---

### Prompt 4 — Transformar gravação bruta em Reel / YouTube Short

```text
Use a skill short-form-edit para transformar raw/gravacao.mp4 em um Reel 9:16 (1080x1920) de até 45s.
- Comece com um gancho forte no frame 0 (sem tela preta).
- Remova pausas mortas e gaguejos preservando o sentido original.
- Adicione legendas limpas sincronizadas palavra por palavra dentro da safe zone (fora dos 20% inferiores
  e 15% da direita), B-roll em movimento nos momentos-chave, trilha discreta em ~15% e SFX pontuais.
- Revise os snapshots antes de renderizar o MP4 final.
```

---

### Prompt 5 — Criar Motion Showreel / Brand Reel no ritmo de BPM

```text
Use a skill motion-showreel para criar um brand reel de 15 segundos (1920x1080, 60fps, 128 BPM)
para [NOME DA MARCA], usando o logotipo oficial em raw/logo.png.
- Escolha um único elemento gráfico da marca e transforme-o em 6 capítulos rotulados no HUD.
- Trave todos os cortes no grid de 128 BPM, inclua uma sequência rápida sub-segundo no clímax e
  feche com o lockup oficial da marca.
```

---

### Prompt 6 — Criar vídeo promocional a partir de um site

```text
Use a skill website-to-hyperframes para capturar https://[SEU-SITE.COM] e criar um vídeo
promocional de 25 segundos (9:16 ou 16:9) destacando a proposta de valor real do site,
telas reais capturadas, animações fluidas e CTA final com a URL oficial.
```

---

### Prompt 7 — Analisar vídeo concorrente e escrever roteiro/copy de anúncio

```text
1. Use a skill watch para assistir e analisar [URL OU CAMINHO DO VÍDEO DE REFERÊNCIA]:
   mapeie o gancho dos primeiros 3 segundos, ritmo de cortes, estrutura de prova e CTA.
2. Depois use a skill copywriting para escrever 3 opções de roteiro de anúncio de 30–40 segundos
   para [MEU PRODUTO] (público: [PÚBLICO], dor principal: [DOR], diferencial: [DIFERENCIAL]),
   sem clichês de IA, com falas naturais prontas para gravação de locução.
```

---

### Prompt 8 — Criar filme 3D raytraced em Blender + Cycles (somente quando quiser Blender)

```text
Use a skill blender-3d-motion para criar um filme 3D procedural em Blender + Cycles (headless):
- BRAND: Hero [MASCOTE/OBJETO], interface [APP/PAINEL], resultado visível [RESULTADO], cenário [CENÁRIO].
- FORMAT: Blender + Cycles GPU, 1080x1920 (ou 1920x1080), 30fps, 12s a 120 BPM, timeline.py único.
- BEATS: [Descreva segundo a segundo o que muda na tela a cada ação].
- CAMERA: Plano aberto inicial -> tracking no nível do hero com DOF raso -> lockup final limpo.
- LOOK: Telas emissivas sob vidro escuro brilhante, luzes fora dos reflexos especulares.
- CHECKS: Gere primeiro contact sheet da UI/comp e 18 stills meia resolução (40 samples) para eu revisar
  antes do render completo em chunks com -P gpu.py e áudio sintetizado com teto -1 dBTP.
```

---

### Prompt 9 — Como pedir ajustes precisos após revisar o vídeo

Evite pedidos vagos como *"deixa mais bonito"*. Use o formato **tempo + local + mudança exata**:

```text
Ajuste estes pontos no projeto e gere novos snapshots antes de re-renderizar:
- t=4.2s · Cena 1 · zoom em print-3 está próximo da borda esquerda → reduza scale interno de 1.20 para 1.07 e centralize x=10.
- t=12.8s · Cena 2 · legenda colando no mockup → desça cap-band em +25px (mantendo acima de y=1536).
- t=21.0s · Cena 3 · aumentar opacidade da tarja de privacidade em print-5 para 90%.
- Áudio · reduzir trilha BGM de volume 0.16 para 0.12 mantendo a voz em 1.0.
```

---

### Prompt 10 — Criar carrossel contínuo de 6 slides para Instagram (4:5, `1080×1350px`)

```text
@[./meu-carrossel] Crie um carrossel contínuo de 6 slides para Instagram (formato vertical 4:5,
1080x1350px) promovendo [NOME DO APP/PRODUTO], usando os prints e a logo da pasta.

### Regras Obrigatórias
- Privacidade (CRÍTICO): Inspecione todos os prints e aplique blur + tarja escura arredondada sobre
  qualquer dado sensível (nomes completos, @handles, CPF, e-mails, telefones, senhas visíveis, placas ou endereços).
- Minimalismo: Apenas 1 título bold curto (máx. 2 linhas), 1 subtítulo direto (máx. 2 linhas, sem palavra órfã)
  e o print em destaque. Margens seguras de 80px nas laterais.
- Continuidade Visual: Construa como panorama contínuo (6480x1350px fatiado em 6 slides) com linha luminosa,
  degradês e grid conectando sem emenda entre os slides + indicador 01/06 a 06/06 e "Arraste →" nos slides 1 a 5.
- Estética: Dark mode moderno (#0B0B0F + cor da marca), mockups de smartphone com leve inclinação 3D alternada
  e destaques luminosos precisos nos elementos-chave da interface.

### Estrutura Slide por Slide
- Slide 1 (Capa): Título "[GANCHO]" | Subtítulo "[PROMESSA]" | Visual: print-1 em destaque.
- Slide 2 (Diferencial 1): Título "[TÍTULO]" | Subtítulo "[EXPLICAÇÃO]" | Visual: print-2 + destaque.
- Slide 3 (Diferencial 2): Título "[TÍTULO]" | Subtítulo "[EXPLICAÇÃO]" | Visual: print-3 + destaque.
- Slide 4 (Prova / Cálculo): Título "[TÍTULO]" | Subtítulo "[EXPLICAÇÃO]" | Visual: print-4 + destaque.
- Slide 5 (Controle / Benefício): Título "[TÍTULO]" | Subtítulo "[EXPLICAÇÃO]" | Visual: print-5 + destaque.
- Slide 6 (CTA): Logo oficial centralizada em dark mode + Título "[CTA]" + Subtítulo com domínio em destaque
  + botão visual estilizado "[ACESSE MEUSITE.APP]".

Exporte os 6 PNGs em 1080x1350 dentro de `exports/`, gere `preview-carrossel-continuo.jpg` e inspecione
todos os slides visualmente antes de entregar.
```
