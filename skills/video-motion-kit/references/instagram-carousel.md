# Guia de Produção — Carrossel Contínuo para Instagram (4:5, `1080×1350px`)

Playbook completo para criar carrosséis de alta conversão para Instagram (formato vertical **4:5, `1080×1350px`**, ou quadrado **1:1, `1080×1080px`**) usando **HTML/CSS + panorama contínuo + `hyperframes snapshot`** — garantindo tipografia nítida, continuidade real entre slides, mockups 3D, privacidade P0 em prints e exportação PNG lossless pronta para publicar.

---

## 1. Por que usar Panorama Contínuo + `hyperframes snapshot`

Em vez de gerar slides isolados que parecem desconectados ao arrastar, construa **um único canvas panorâmico horizontal** de largura `N × 1080px` e altura `1350px` (para 6 slides: **`6480 × 1350px`**) dentro de um viewport `1080 × 1350px`:

1. **Continuidade visual real nas emendas (`x = 1080, 2160, 3240, ...`):**
   - Um único `<svg viewBox="0 0 6480 1350">` desenha linhas de luz / curvas que atravessam exatamente da borda direita do Slide `k` para a borda esquerda do Slide `k+1`.
   - Degradês radiais de iluminação (`radial-gradient`) posicionados sobre as junções (`1080px`, `2160px`, ...) criam passagem fluida de cor e luz ao deslizar.
   - Um grid automotivo/tech no rodapé percorre os `6480px` sem cortes.
2. **Tipografia determinística sem serrilhado:**
   - `hyperframes snapshot` baixa e injeta automaticamente Google Fonts (`Inter`, etc.) via `@font-face` determinístico e renderiza em Chromium com GPU/lossless PNG.
3. **Exportação em lote instantânea (~5s):**
   - Uma timeline GSAP simples desloca `#pano-track` em degraus exatos (`x: 0`, `-1080`, `-2160`, ..., `-(N-1)*1080`) — um slide por segundo (`t = 0..N`) — e `hyperframes snapshot --at "0.5,1.5,2.5,..."` captura todos os slides de uma só vez!

---

## 2. Privacidade e Dados Sensíveis em Prints (CRÍTICO — P0)

Antes de montar qualquer slide:

1. **Inspecione visualmente 100% dos prints originais pixel a pixel** (`read_file`).
2. Liste **todo** dado sensível visível, incluindo itens sutis:
   - Nomes completos e `@handles` / usernames;
   - CPF, RG, datas de nascimento e documentos;
   - E-mails, números de WhatsApp / telefone e **senhas visíveis** em campos de formulário;
   - Placas de veículos, endereços, cidades/CEPs e até **números de casa em muros** (inclusive em cards parciais aparecendo no rodapé do feed!).
3. **Blindagem direta no PNG em `assets/`** (nunca dependa apenas de overlay CSS):
   - Aplique blur pesado (3 passagens de box blur `r=10..12`) + tarja discreta arredondada no tom do tema escuro (`#14161F` a `78–84%` de opacidade, cantos `5–7px`) exatamente sobre as coordenadas medidas em pixels.
   - **Re-inspecione visualmente cada PNG mascarado** com `read_file` para comprovar 0% de legibilidade de dados privados e 100% de preservação dos textos de prova do app (ex.: mensagens antifraude, botões, valores).
4. **Logo em Dark Mode:**
   - Se `logo.png` tiver wordmark preto sobre fundo transparente, gere `assets/logo-dark.png` recolorindo apenas os pixels escuros do texto para `#FAFAFC` (preservando 100% do ícone e do canal alpha original).

---

## 3. Direção de Arte e Geometria 4:5 (`1080 × 1350px`)

### Grade vertical testada e equilibrada (zero aperto, zero sobreposição)

| Faixa vertical (`y`) | Elemento | Dimensões / Regras |
| --- | --- | --- |
| `52 – 88px` | **Barra superior minimalista** | Margens laterais `80px` (`x = 80..1000`). Esquerda: micro-logo + tag da feature (`MARKETPLACE`). Direita: pílula discreta `01/06` até `06/06`. |
| `116 – 326px` | **Bloco editorial (Título + Subtítulo)** | `left: 80px; right: 80px;` (`920px` úteis). Regra de ouro: **apenas 1 título** bold caixa alta (`48–52px`, máx. 2 linhas com quebra intencional `<br />`) + **1 subtítulo** direto (`23–25px`, `line-height: 1.38`, máx. 2 linhas, **zero palavra órfã**). |
| `378 – 1220px` | **Herói: Mockup 3D em destaque** | `842px` livres! Dimensione o `viewport` interno na **mesma proporção exata** do print original (ex.: para print `490×993`, use viewport `406×822px` dentro de moldura `426×842px`, `padding: 10px`) para evitar qualquer corte de UI! |
| `1266 – 1302px` | **Barra inferior de continuidade** | `bottom: 48px`, margens `80px`. Esquerda: `dots` de progresso (ativo alongado na cor de acento do slide). Direita: **`ARRASTE →`** nos slides `1..N-1` e URL da marca (ex.: `meucarro.app`) no último slide. |

### Regras visuais essenciais
- **Estética Dark Mode:** fundo `#0B0B0F` + acento primário da marca (ex.: `#FFC400`) + acento semântico secundário opcional em slides de segurança/verificação (ex.: esmeralda `#10B981`).
- **Perspectiva 3D alternada:** alterne inclinação sutil entre slides ímpares (`rotateY(-7deg) rotateX(3deg)`) e pares (`rotateY(7deg) rotateX(3deg)`) dentro de um container com `perspective: 1550px`.
- **Sombra 2D separada:** mantenha o brilho/sombra atrás do mockup (`.phone-glow`) em camada 2D plana **fora** do container `preserve-3d` para impedir qualquer corte diagonal no plano Z.
- **Destaques pixel-locked:** converta coordenadas medidas no print original multiplicando por `scale = viewport_width / original_width` (ex.: `406 / 490 = 0.82857`) e coloque os boxes luminosos **dentro** de `.phone-viewport` para ficarem 100% travados na UI mesmo com inclinação 3D.
- **Slide final (CTA):** fundo escuro limpo com halo sutil, logo oficial centralizada em grande destaque (`~520px` de largura), título forte em 2 linhas, subtítulo curto sem palavra órfã destacando o domínio em negrito/cor de acento e **botão visual estilizado** de alto contraste (ex.: `"ACESSE MEUCARRO.APP →"`).

---

## 4. Contrato Técnico do `carrossel/index.html`

```html
<div id="root" data-composition-id="main" data-start="0" data-duration="6" data-width="1080" data-height="1350" data-fps="30">
  <div id="pano-track"> <!-- width: N * 1080px; height: 1350px -->
    <div id="pano-ambient"></div>
    <div id="pano-grid-wrap"><div id="pano-grid"></div></div>
    <svg id="pano-ribbon" viewBox="0 0 6480 1350">...</svg>
    <section id="slide-1" class="slide">...</section> <!-- left: 0px -->
    <section id="slide-2" class="slide">...</section> <!-- left: 1080px -->
    <!-- ... até slide-N (left: (N-1)*1080px) -->
  </div>
</div>

<script>
  const tl = gsap.timeline({ paused: true });
  tl.fromTo("#pano-track", { x: 0 }, { x: 0, duration: 0.99, ease: "none" }, 0);
  tl.to("#pano-track", { x: -1080, duration: 0.001, ease: "none" }, 1.0);
  tl.to("#pano-track", { x: -2160, duration: 0.001, ease: "none" }, 2.0);
  // ... continuar até -(N-1)*1080
  window.__timelines["main"] = tl;
  tl.seek(0);
</script>
```

> **Nota:** Como apenas `#pano-track` é animado pelo GSAP, você pode aplicar `transform: rotateY(±7deg) rotateX(3deg)` diretamente via CSS nos `.phone-card` estáticos sem conflito de lint.

---

## 5. Exportação em Lote e QA Visual Obrigatório

### 1. Capturar todos os `N` slides em PNG lossless (`1080×1350`)
```powershell
$env:TEMP = 'D:\caminho\.tmp'; $env:TMP = 'D:\caminho\.tmp'
$cli = "$env:USERPROFILE\.gemini\config\skills\hyperframes\scripts\plugin-cli.mjs"
node $cli snapshot --at "0.5,1.5,2.5,3.5,4.5,5.5" --out "$env:TEMP\carrossel-raw" --json
```
Copie e renomeie semanticamente para `exports/`:
- `exports/slide-01-capa.png`
- `exports/slide-02-<tema>.png`
- ...
- `exports/slide-06-cta.png`

### 2. Gerar prévias de revisão (panorâmica contínua + grade)
```bash
# Faixa panorâmica 0px gap (valida continuidade de luz e grid nas emendas!)
ffmpeg -y -v error \
  -i exports/slide-01-capa.png -i exports/slide-02-seguranca.png \
  -i exports/slide-03-controle.png -i exports/slide-04-preco.png \
  -i exports/slide-05-liberdade.png -i exports/slide-06-cta.png \
  -filter_complex "[0:v][1:v][2:v][3:v][4:v][5:v]hstack=inputs=6,scale=2160:450" \
  exports/preview-carrossel-continuo.jpg

# Grade 3x2 para revisão rápida
ffmpeg -y -v error \
  -i exports/slide-01-capa.png -i exports/slide-02-seguranca.png \
  -i exports/slide-03-controle.png -i exports/slide-04-preco.png \
  -i exports/slide-05-liberdade.png -i exports/slide-06-cta.png \
  -filter_complex "[0:v][1:v][2:v]hstack=inputs=3[top];[3:v][4:v][5:v]hstack=inputs=3[bot];[top][bot]vstack=inputs=2,scale=1620:1350" \
  exports/preview-grade-3x2.jpg
```

### 3. Checklist de QA antes de entregar ao usuário
- [ ] `ffprobe` confirma exatamente `1080x1350` em todos os PNGs exportados.
- [ ] Inspeção visual de **todos os slides individuais** + `preview-carrossel-continuo.jpg` via `read_file`.
- [ ] **Privacidade 100% blindada:** zero CPF, e-mail, senha, telefone, nome completo, `@handle`, placa ou endereço legível.
- [ ] **Margens seguras de `80px`** respeitadas nas laterais em todos os textos e badges.
- [ ] **Tipografia limpa:** nenhum subtítulo com >2 linhas e nenhuma linha com palavra órfã isolada (ex.: quebre intencionalmente com `<br />` quando sobrar 1 palavra sozinha na 2ª linha).
- [ ] **Continuidade real:** linha luminosa, degradês e grid conectam perfeitamente entre as bordas dos slides adjacentes; `01/0N`..`0N/0N` e `ARRASTE →` consistentes.
- [ ] Pastas temporárias removidas ao final.
