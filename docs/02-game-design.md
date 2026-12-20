# 02 · Game design

## Fluxo das telas **[DECIDIDO]**

```mermaid
flowchart TD
  A[Tela inicial] --> B[Menu]
  B --> C[Jogar]
  B --> G[Galeria]
  B --> O[Opções]
  B --> S[Sobre e créditos]
  C --> L[Modo livre]
  C --> P[Modo pedidos]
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
O pedido pede um conjunto de requisitos, entre estes:
- coleção(ões) da qual as peças devem ser;
- tipo de peça específico (calça ou saia, camisa ou vestido);
- cor;
- textura.

Regras:
- O resultado é objetivo: cada item está cumprido ou não.
- O jogador só entrega quando o checklist está completo **[PROPOSTA]**.
- Todo pedido deve ser possível com as peças disponíveis naquele ponto do jogo. Mantenha uma planilha pedido × peças necessárias.
- Os pedidos devem incentivar misturar culturas, cores e padrões.

## Fama e loja
- **Fama** é a moeda do jogo, ganha ao entregar pedidos.
- Na loja, compra-se peças de roupa, acessórios e, talvez, formatos de rosto e tons de pele.
- Valores de fama e preços: **[A PREENCHER]**. Defina em planilha e teste com pessoas.
- Nunca mostrar fama como ranking ou comparação entre jogadores.

## Ateliê
Tela principal de montagem do look.
- Escolha de peça por categoria e por coleção.
- **Cor:** paleta de cores aplicada à peça.
- **Textura:** padrões aplicados à peça.
- **Forma:** variações da peça (por exemplo, comprimento ou decote) **[A CONFIRMAR quantas por peça]**.
- Contexto cultural da peça, dentro do jogo, possivelmente no ateliê.
- Ações: foto, limpar, voltar.

## Foto e galeria
- Captura do look e download em PNG.
- Galeria com os looks guardados: abrir no ateliê, baixar, apagar.

## Capa de revista
- Opcional, nos dois modos.
- Versão base: o look dentro de uma moldura de revista **[A CONFIRMAR]**.
- Se sobrar tempo: texto, cores, filtros e stickers.

## Coleções
1. América do Norte
2. América Latina
3. Norte da África
4. Sul da África
5. Ásia
6. Oceânia

Cada uma com 6 a 8 peças, apresentada por botão com nome ou ícone da região.

## Extras (se sobrar tempo)
- Reações curtas (💓 👍 😝 😄) ao vestir uma peça. Devem ser simples e não funcionar como avaliação.
- Efeitos sonoros e visuais.
