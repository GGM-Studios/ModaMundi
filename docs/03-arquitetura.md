# 03 · Arquitetura

Tudo aqui é **[PROPOSTA]** até a primeira semana de protótipo confirmar.

## Princípios
- **Orientado a dados:** peças e pedidos são `Resource`. Adicionar uma peça não exige código.
- **Uma cena por tela.** Navegação por um roteador central.
- **Interface não conhece o save.** Ela fala com `GameState`.
- **Carregar sob demanda.** Textura de peça só é carregada quando selecionada.

## Cenas
| Cena | Função |
|---|---|
| `Boot` | Carregamento inicial e idioma |
| `MainMenu` | Jogar, Galeria, Opções, Sobre e créditos |
| `ModeSelect` | Modo livre ou pedidos |
| `CharacterCreator` | Monta personagem (modo livre) |
| `ClientDialogue` | Diálogo do pedido |
| `Atelier` | Montagem do look (cena central) |
| `Shop` | Loja com fama |
| `Photo` | Captura e download |
| `Cover` | Capa de revista opcional |
| `Gallery` | Looks guardados |
| `Options` | Idioma, som |
| `Credits` | Sobre e créditos |

## Autoloads (singletons)
| Nome | Responsabilidade |
|---|---|
| `SceneRouter` | Troca de cena |
| `GameState` | Fama, peças desbloqueadas, pedidos feitos, look atual |
| `SaveManager` | Ler e gravar JSON ([04](04-dados-e-save.md)) |
| `Catalog` | Carrega `ItemData` e `OrderData` |
| `Settings` | Idioma e volume |

## Montagem do look
O look é um dicionário: camada → escolha.

```
look = {
  "superior": { "item_id": "asia_top_01", "cor": "#C2412F", "textura": "tex_01", "forma": 0 },
  "inferior": { ... }
}
```

Cada camada tem um nó `Sprite2D` (ou `TextureRect`) com material de shader ([05](05-pipeline-de-arte.md)). A ordem de desenho segue a lista de camadas do jogo.

Carregamento sob demanda:

```gdscript
func equip(item: ItemData) -> void:
    var tex: Texture2D = load(item.texture_path)   # só quando selecionada
    layers[item.layer].texture = tex

func unequip(layer: StringName) -> void:
    layers[layer].texture = null                   # libera a referência
```

Pontos de atenção:
- Ícones da grade são pequenos e podem ser carregados juntos.
- Se o `load()` travar o quadro no celular, teste carregamento em segundo plano. Em exportação Web sem threads, esse recurso pode se comportar diferente. Valide no protótipo.
- "Look completo" substitui superior e inferior: ao equipá-lo, esconda os dois. Trate no código de montagem.

## Checagem de pedido
`OrderChecker.check(order, look)` devolve uma lista de booleanos, um por requisito. Interface mostra o checklist marcando cada item. Entrega só ativa com tudo `true`.

## Sinais principais
`item_equipped`, `look_changed`, `order_delivered`, `fame_changed`, `item_purchased`, `save_requested`.

## Estrutura de pastas **[PROPOSTA]**
```
/
├── project.godot
├── src/            cenas e scripts
│   ├── autoload/
│   ├── screens/
│   ├── atelier/
│   └── ui/
├── data/
│   ├── items/      ItemData (.tres)
│   ├── orders/     OrderData (.tres)
│   └── i18n/       traduções (CSV)
├── assets/
│   ├── pieces/<regiao>/<tipo>/
│   ├── character/
│   ├── patterns/   texturas para o shader
│   └── ui/
├── docs/
└── export/         builds (fora do Git)
```

## Interface para toque
- Alvos de toque grandes (a partir de cerca de 44 px).
- Use nós `Control` e âncoras. Teste vários tamanhos de tela.
- Stretch mode `canvas_items`, aspecto `expand`. **[PROPOSTA]**
- Orientação principal (retrato ou paisagem): **[A DEFINIR]**.
