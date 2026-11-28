# Matriz das 19 Skills do Stack

Catálogo completo de todas as skills consolidadas no `video-motion-kit`, sua origem e quando acionar cada uma.

## 1. Núcleo HyperFrames — `heygen-com/hyperframes` (4 skills)

| Skill | Função | Quando usar |
| --- | --- | --- |
| `hyperframes` | Contrato de renderização, estrutura de composições/sub-composições, ritmo, safe zones e revisão | Sempre ler primeiro em qualquer vídeo HTML/GSAP renderizado pelo HyperFrames |
| `hyperframes-cli` | Comandos `init`, `lint`, `check`, `snapshot`, `timeline`, `preview`, `render`, `audio`, `doctor` | Em todo loop de validação, preview e render |
| `hyperframes-registry` | Busca (`catalog`) e instalação (`add`) de ~450 blocos e componentes prontos | Antes de construir manualmente efeitos nomeados (transições, legendas, gráficos, overlays) |
| `media-use` | Música (`bgm`), SFX (biblioteca bundled + Openverse), imagens, logos, narração, transcrição e looks | Sempre que o vídeo precisar de mídia externa, áudio ou tratamento visual |

## 2. Herk Edit Kit — `nateherkai/herk-edit-kit` (12 skills)

*(Excluídas intencionalmente: `hyperframes`, `hyperframes-cli` e `hyperframes-registry`, para preservar as versões oficiais da HeyGen.)*

| Skill | Função | Quando usar |
| --- | --- | --- |
| `edit-video` | Pipeline completo de edição talking-head longo | Edição ponta a ponta de vídeos longos de YouTube/aulas |
| `short-form-edit` | Pipeline moderno de Reels, Shorts e anúncios curtos (hook, ritmo, B-roll, legendas, SFX) | Vídeos verticais curtos e anúncios para redes sociais |
| `short-form-video` | Scaffold legado dos exemplos May Shorts | Apenas para manter composições antigas desse padrão |
| `cut-silences` | Remove pausas e ar morto via EDL + transcrição retimada | Primeira etapa de corte em gravação bruta |
| `cut-mistakes` | Propõe cortes revisáveis de gaguejos, repetições e retakes | Segunda etapa após `cut-silences` |
| `video-storytelling` | Mundo visual persistente, gramática de câmera e loops abertos | Planejamento visual de vídeos longos |
| `hyperframes-video-beats` | Beats visuais sincronizados à transcrição, lower thirds e retenção | Overlays e cobertura de pacing em vídeos longos |
| `gsap` | Referência completa de GSAP (`fromTo`, timelines, eases, stagger, transforms 3D) | Qualquer animação GSAP em composições HyperFrames |
| `motion-showreel` | Showreel de 10–30s travado em BPM (120–130 BPM) com capítulos e HUD | Brand reels, sizzle reels e motion reels musicais |
| `make-a-video` | Entrevista guiada em passo único para gerar vídeo do zero | Quando partir de uma ideia solta sem roteiro fechado |
| `style-library` | Seleção e customização de cards reutilizáveis de motion | Escolher pack visual consistente para um projeto |
| `website-to-hyperframes` | Captura de site por URL para gerar promo/tour em vídeo | Quando o ponto de partida for a URL de um site |

## 3. Análise de Vídeo — `bradautomates/claude-video` (1 skill)

| Skill | Função | Quando usar |
| --- | --- | --- |
| `watch` | Baixa com `yt-dlp`, extrai frames + transcrição (ou usa Gemini vídeo) para analisar vídeos | Estudar vídeos de referência ou responder perguntas sobre um MP4/URL |

## 4. Copywriting — `coreyhaines31/marketingskills` (1 skill)

| Skill | Função | Quando usar |
| --- | --- | --- |
| `copywriting` | Copy de alta conversão para headlines, hooks, landing pages e CTAs sem clichês de IA | Escrever ou refinar roteiros de anúncios, ganchos e páginas |

## 5. 3D Procedural em Blender — `blender-3d-motion` (1 skill custom)

| Skill | Função | Quando usar |
| --- | --- | --- |
| `blender-3d-motion` | Filmes 3D procedurais com `blender -b` (Cycles GPU/CPU), `timeline.py` único, HTML/Puppeteer, áudio Python e FFmpeg | **Somente** quando o usuário pedir Blender/Cycles/3D raytraced; nunca substituir HyperFrames para vídeos HTML/GSAP |
