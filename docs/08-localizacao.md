# 08 · Localização

Idiomas: **português (pt_BR) primeiro, inglês (en) depois** **[DECIDIDO]**.

## Regras
- Todo texto de interface usa `tr("CHAVE")`. Nenhum texto fixo no código ou nas cenas.
- Traduções em CSV, importadas pelo Godot. Menus: `data/traducoes/mesa.csv`. Demais textos: `data/traducoes/jogo.csv`.
- Idioma padrão: pt_BR. Opção de trocar em `Opcoes`. O idioma escolhido entra no save.
- **Sem texto dentro das imagens.** Texto na arte não é traduzível. Letras de capa de revista são geradas no jogo.

## Nomes de chaves **[PROPOSTA]**
| Tipo | Padrão | Exemplo |
|---|---|---|
| Interface | `IU_<TELA>_<ELEMENTO>` | `IU_MENU_JOGAR` |
| Peça (nome) | `PECA_<ID>_NOME` (barras do ID viram `_`) | `PECA_ASIA_SUPERIOR_CAMISA_LISA_01_NOME` |
| Peça (descrição) | `PECA_<ID>_DESC` | `PECA_ASIA_SUPERIOR_CAMISA_LISA_01_DESC` |
| Pedido (fala) | `PEDIDO_<ID>_FALA` | `PEDIDO_PRINCIPAL_ASIA_FALA` |
| Região | `REGION_<ID>` | `REGION_ASIA` |
| Interface comum | `IU_COMUM_<ELEMENTO>` | `IU_COMUM_BACK` |

As chaves `TELA_MODO_LIVRE` e `TELA_MODO_PEDIDOS` ainda não seguem o padrão.

## Formato do CSV
```
keys,pt_BR,en
IU_MENU_JOGAR,Jogar,Play
IU_MENU_GALERIA,Galeria,Gallery
```

## Cuidados
- A fonte precisa suportar acentos do português.
- Inglês costuma ser mais curto, mas confira o espaço dos botões nos dois idiomas.
- Revise as descrições culturais nos dois idiomas com a mesma fonte.
- O README tem versão em português e em inglês. A documentação para devs está só em português.
