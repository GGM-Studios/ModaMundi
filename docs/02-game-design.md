# 02 · Game design

## Fluxo das telas

```mermaid
flowchart TD
  A[Tela inicial] --> B[Menu]
  B --> C[Jogar]
  B --> G[Galeria]
  B --> O[Opções]
  B --> S[Sobre e créditos]
  C --> L[Modo livre]
  C --> P[Modo pedidos]
  C --> LJ[Loja]
  L --> M[Montar personagem] --> AT[Ateliê] --> F[Foto] --> CRL[Capa de revista opcional]
  P --> D[Diálogo com o cliente] --> AT2[Ateliê] --> E[Entregar look] --> FA[Receber fama] --> CR[Capa de revista opcional]
  FA --> LJ[Loja]
```

## Modo livre
- Sem objetivo. Sem pedidos.
- Antes do ateliê, o jogador monta o personagem: cor (pele), olhos, boca, orelhas e outros elementos.
- No ateliê veste o look. Depois tira a foto.
- Pode montar uma capa de revista (opcional).

## Modo pedidos
- Cada região tem um pedido principal, marcado por um **ícone de estrela dourada** no mapa ou na lista de regiões.
- Depois de concluir os principais, aparecem **pedidos secundários**, marcados por estrela azul.
- As estrelas são apenas o ícone que indica que há um pedido naquela região. Não são nota.
- Fluxo: diálogo rápido com o cliente, ateliê, entrega, fama, capa de revista opcional.

### Checklist do pedido
Cada cliente faz um pedido, com um ou mais requisitos:
- tipo de peça (ex.: saia, calça, short, camisa);
- cor ou tom;
- textura ou padrão, inclusive de uma região;
- região de origem da peça.

Exemplos: ter amarelo na roupa; ou uma peça da Ásia, uma da América Latina e textura do Norte da África.

Regras:
- O resultado é objetivo: cada item está cumprido ou não, e todos precisam estar cumpridos.
- Cor e textura valem em qualquer peça, a menos que o requisito indique uma peça ou tipo.
- Uma mesma peça pode cumprir mais de um requisito.
- O jogador só entrega quando o checklist está completo **[PROPOSTA]**.
- Todo pedido deve ser possível com as peças disponíveis naquele ponto do jogo. Mantenha uma planilha pedido × peças necessárias.

## Fama e loja
- **Fama** é a moeda do jogo, ganha ao entregar pedidos.
- Na loja, compra-se peças de roupa, acessórios e, possivelmente, tons de pele.
- Valores de fama e preços: **[A PREENCHER]**. Defina em planilha e teste com pessoas.
- Nunca mostrar fama como ranking ou comparação entre jogadores.

## Ateliê
Tela principal de montagem do look.
- Escolha de peça pelos botões Superior, Inferior, Completo, Casaco, Calçado e Acessório, e por coleção.
- **Completo:** veste uma peça superior e uma inferior juntas. Depois cada uma é editada e substituída separadamente.
- **Cor:** paleta de cores aplicada à peça.
- **Textura:** padrões aplicados só sobre a área desenhada da peça.
- Contexto cultural da peça, dentro do jogo, possivelmente no ateliê.
- Ações: foto, limpar, voltar.

## Foto e galeria
- Captura do look e download em PNG.
- Galeria com os looks guardados: abrir no ateliê, baixar, apagar.

## Capa de revista
- Só se sobrar tempo. Opcional para o jogador, nos dois modos.
- Versão base: o look dentro de uma moldura de revista **[A CONFIRMAR]**.
- Se sobrar tempo: texto, cores, filtros e stickers.

## Coleções
1. América do Norte
2. América Latina
3. Norte da África
4. Sul da África
5. Ásia
6. Europa
7. Oceânia

Cada uma com 6 a 8 peças, apresentada por botão com nome ou ícone da região.
