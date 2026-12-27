# 08 · Localização

Idiomas: **português (pt_BR) primeiro, inglês (en) depois** **[DECIDIDO]**.

## Regras
- Todo texto de interface usa `tr("CHAVE")`. Nenhum texto fixo no código ou nas cenas.
- Traduções em CSV, importadas pelo Godot. Menus: `data/desk_translations.csv`. Local das demais: `data/i18n/textos.csv` **[PROPOSTA]**.
- Idioma padrão: pt_BR. Opção de trocar em `Options`. O idioma escolhido entra no save.
- **Sem texto dentro das imagens.** Texto na arte não é traduzível. Letras de capa de revista são geradas no jogo.

## Nomes de chaves **[PROPOSTA]**
| Tipo | Padrão | Exemplo |
|---|---|---|
| Interface | `UI_<TELA>_<ELEMENTO>` | `UI_MENU_PLAY` |
| Peça (nome) | `ITEM_<ID>_NAME` | `ITEM_ASIA_TOP_01_NAME` |
| Peça (descrição) | `ITEM_<ID>_DESC` | `ITEM_ASIA_TOP_01_DESC` |
| Pedido (fala) | `ORDER_<ID>_DIALOGUE` | `ORDER_MAIN_ASIA_DIALOGUE` |
| Região | `REGION_<ID>` | `REGION_ASIA` |
| Menus da mesa | `DESK_<ELEMENTO>` (título do jogo: `GAME_TITLE`) | `DESK_PLAY` |

## Formato do CSV
```
keys,pt_BR,en
UI_MENU_PLAY,Jogar,Play
UI_MENU_GALLERY,Galeria,Gallery
```

## Cuidados
- A fonte precisa suportar acentos do português.
- Inglês costuma ser mais curto, mas confira o espaço dos botões nos dois idiomas.
- Revise as descrições culturais nos dois idiomas com a mesma fonte.
- O README tem versão em português e em inglês. A documentação para devs está só em português.
