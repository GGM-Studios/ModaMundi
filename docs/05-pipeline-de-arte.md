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
8. **Cadastro:** criar o `ItemData` ([04](04-dados-e-save.md)).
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
- Cor da pele do corpo e das orelhas também é aplicada por shader.

## Camadas (de trás para frente) **[DECIDIDO]**
| # | Camada | Observação |
|---|---|---|
| 1 | Cabelo (trás) | Parte que passa atrás do corpo |
| 2 | Corpo | Tom de pele por shader |
| 3 | Orelha | |
| 4 | Cabelo (frente) | |
| 5 | Boca | |
| 6 | Nariz | |
| 7 | Olhos | |
| 8 | Sapato | |
| 9 | Inferior | Calça, saia |
| 10 | Superior | Camisa, blusa |
| 11 | Look completo | Substitui inferior e superior |
| 12 | Acessórios | |

Peças que passam por trás do corpo (capa, gola, cabelo comprido) precisam de duas imagens, uma para frente e outra para trás **[A DEFINIR como tratar]**.

## Formato do arquivo
- WebP com transparência, canvas 1488×2104 px.
- Compressão com perda ou sem perda: **[A TESTAR]**. Comece com qualidade alta e confira se o contorno e as texturas não ficam com artefatos.
- O WebP reduz o tamanho no repositório. O tamanho do export Web depende das configurações de importação do Godot. Confira o tamanho do export a cada semana.
- **Memória:** na memória de vídeo, cada camada de 1488×2104 ocupa cerca de 12,5 MB (1488 × 2104 × 4 bytes). Por isso só se carrega a peça quando selecionada.

## Pastas e nomes
Separadas por região, depois por tipo de peça **[DECIDIDO]**.

```
assets/pieces/
├── america-do-norte/
│   ├── superior/
│   ├── inferior/
│   ├── look-completo/
│   ├── sapato/
│   └── acessorio/
├── america-latina/
├── norte-da-africa/
├── sul-da-africa/
├── asia/
└── oceania/
```

Nome do arquivo **[PROPOSTA]**: `<regiao>_<tipo>_<nn>_<nome>.webp`, em minúsculas, sem acento e sem espaço. Ex.: `asia_superior_01_kimono.webp`. O ícone da grade usa o mesmo nome com `_icon`.

## Shader de cor e textura **[PROPOSTA, validar no protótipo]**
```glsl
shader_type canvas_item;
uniform vec4 tint : source_color = vec4(1.0);
uniform sampler2D pattern : source_color, repeat_enable;
uniform float pattern_mix : hint_range(0.0, 1.0) = 0.0;
uniform vec2 pattern_scale = vec2(4.0);

void fragment() {
    vec4 base = texture(TEXTURE, UV);
    vec3 col = base.rgb * tint.rgb;
    vec3 pat = texture(pattern, UV * pattern_scale).rgb;
    col = mix(col, col * pat, pattern_mix);
    COLOR = vec4(col, base.a);
}
```
A textura é recortada pela transparência da peça (o alfa vem da base).

## Forma
Variantes da peça são arquivos extras (por exemplo, manga curta e longa). Cada uma é um desenho a mais, então o custo é alto. Decida o número por peça **[A CONFIRMAR]**.

## Personagem
- Um corpo base.
- Variações por camada: cabelo, orelha, boca, nariz, olhos.
- Pele: tom aplicado ao corpo e às orelhas pelo shader.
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
