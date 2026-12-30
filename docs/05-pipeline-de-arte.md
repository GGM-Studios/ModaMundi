# 05 · Pipeline de arte

A arte é feita à mão em papel e digitalizada. Este documento é a ficha técnica para quem desenha e para quem integra no jogo.

## Fluxo
1. **Manequim base:** impresso em folhas A4, com linhas de referência. Entregue à Sabs e à Hynak4 **[DECIDIDO]**.
2. **Desenho:** a peça é desenhada por cima do manequim, na posição correta.
3. **Escaneamento:** a folha escaneada tem **1654×2339 px** (A4 a 200 dpi) **[DECIDIDO]**.
4. **Corte a 90%:** a folha é cortada para **1488×2104 px**. É corte, não redimensionamento: o desenho mantém a escala original **[DECIDIDO]**.
5. **Tratamento:** limpar fundo, tornar transparente, converter para tons de cinza, ajustar contraste.
6. **Exportação:** WebP transparente **[DECIDIDO]**.
7. **Nomeação e pasta:** ver abaixo.
8. **Cadastro:** criar o `DadosPeca` ([04](04-dados-e-save.md)).
9. **Teste:** colocar no ateliê e conferir alinhamento, cor e textura.

## Alinhamento (o ponto mais crítico)
Todas as peças precisam cair no lugar sem ajuste manual. Isso exige que o corte da folha seja **sempre a mesma região** da folha escaneada.

**[PROPOSTA]** Imprimir no manequim quatro marcas de registro nos cantos. Ao cortar, usar as mesmas marcas como referência. Registrar as coordenadas do corte (a 90% de 1654×2339 sobram cerca de 83 px de cada lado e 117 px em cima e embaixo, se o corte for centralizado) e usar a mesma receita sempre.

Se o scanner deslocar a folha, corrija pela marca, e não pelo olho.

## Tons de cinza
O jogo aplica cor e textura por shader. Por isso a peça é desenhada em cinza.
- Evite preto e branco puros: o preto não recebe cor e o branco estoura. Use valores médios **[PROPOSTA]**.
- Sombras e dobras em cinza ficam por baixo da cor. Ótimo para volume.
- O que **não** deve mudar de cor (bordados, detalhes fixos) precisa de decisão à parte **[A DEFINIR]**: camada separada ou aceitar que tinge.
- Cor da pele do corpo, da cabeça e das orelhas também é aplicada por shader.

## Camadas (de trás para frente) **[DECIDIDO]**
| # | Camada | Observação |
|---|---|---|
| 1 | Cabelo (trás) | Parte que passa atrás do corpo |
| 2 | Corpo | Manequim fixo, sem variação de forma. Tom de pele por shader |
| 3 | Cabeça | Formato do rosto. Pode variar |
| 4 | Orelha | |
| 5 | Boca | |
| 6 | Nariz | |
| 7 | Olhos | |
| 8 | Cabelo (frente) | Cobre o rosto |
| 9 | Calçado | |
| 10 | Inferior | Calça, saia, short |
| 11 | Superior | Camisa, blusa |
| 12 | Casaco | Casacos, moletons, ternos, sobretudos |
| 13 | Acessório | |

No código, é o enum `Camada` em `src/data/dados_peca.gd` (0 = cabelo trás, 12 = acessório). Cada `DadosPeca` informa a sua em `camada`. Mudou a ordem? Atualize o enum, os `.tres` (guardam o número), este documento, o AGENTS.md e os README.

A arte da cabeça fica em `assets/personagem/cabeca/`. A do corpo (manequim) vai em `assets/personagem/corpo/` **[PROPOSTA]**.

Peças que passam por trás do corpo (capa, gola, cabelo comprido) precisam de duas imagens, uma para frente e outra para trás **[A DEFINIR como tratar]**.

## Formato do arquivo
- WebP com transparência, canvas 1488×2104 px.
- Compressão com perda ou sem perda: **[A TESTAR]**. Comece com qualidade alta e confira se o contorno e as texturas não ficam com artefatos.
- O WebP reduz o tamanho no repositório. O tamanho do export Web depende das configurações de importação do Godot. Confira o tamanho do export a cada semana.
- **Memória:** na memória de vídeo, cada camada de 1488×2104 ocupa cerca de 12,5 MB (1488 × 2104 × 4 bytes). Por isso só se carrega a peça quando selecionada.

## Pastas e nomes
Separadas por região, depois por tipo de peça **[DECIDIDO]**.

```
assets/pecas/
├── america_norte/
│   ├── superior/
│   ├── inferior/
│   ├── casaco/
│   ├── calcado/
│   └── acessorio/
├── america_latina/
├── norte_africa/
├── sul_africa/
├── asia/
├── europa/
└── oceania/
```

Nome **[DECIDIDO]**: `<reg>_<peca>_<variante>_<nn>.webp`, em minúsculas, sem acento e sem espaço. Ex.: `asia/superior/asi_camisa_lisa_01.webp`. O ícone usa o mesmo nome com `_icone`. O ID é o caminho (`asia/superior/asi_camisa_lisa_01`), e os `.tres` seguem as mesmas pastas.

A região entra no nome com 3 letras: as 3 primeiras do nome, ou a primeira letra mais as 2 primeiras da segunda palavra principal.

| Região | Sigla |
|---|---|
| América do Norte | `ano` |
| América Latina | `ala` |
| Norte da África | `naf` |
| Sul da África | `saf` |
| Ásia | `asi` |
| Europa | `eur` |
| Oceania | `oce` |

## Shader de cor e textura **[PROPOSTA, validar no protótipo]**
```glsl
shader_type canvas_item;
uniform vec4 cor : source_color = vec4(1.0);
uniform sampler2D textura : source_color, repeat_enable;
uniform float mistura_textura : hint_range(0.0, 1.0) = 0.0;
uniform vec2 escala_textura = vec2(4.0);

void fragment() {
    vec4 base = texture(TEXTURE, UV);
    vec3 col = base.rgb * cor.rgb;
    vec3 padrao = texture(textura, UV * escala_textura).rgb;
    col = mix(col, col * padrao, mistura_textura);
    COLOR = vec4(col, base.a);
}
```
A textura é recortada pela transparência da peça (o alfa vem da base).

## Personagem
Arte em `assets/personagem/`, hoje só com imagens provisórias.

- Um corpo base, fixo.
- Variações por camada: cabeça, cabelo, orelha, boca, nariz, olhos.
- Pele: tom aplicado ao corpo, à cabeça e às orelhas pelo shader.
- Poses e expressões: Hynak4. Elas usam o mesmo canvas e a mesma posição.

## Checklist por peça
- [ ] Desenhada sobre o manequim, na posição certa.
- [ ] Escaneada e cortada pela mesma receita (1488×2104).
- [ ] Fundo transparente.
- [ ] Em tons de cinza, sem preto ou branco puro.
- [ ] Nome e pasta corretos.
- [ ] Ícone da grade feito.
- [ ] Ficha cultural preenchida ([07](07-conteudo-cultural.md)).
- [ ] Testada no ateliê (cor, textura, alinhamento).

## Ferramentas
Krita, paint.net, scanner da impressora, Canva e material de desenho físico (caneta, lápis etc.).

## Estilo e paleta
**[A PREENCHER]** Espessura de traço, uso de sombra e paleta de apoio. Registre aqui antes de produzir a coleção inteira.
