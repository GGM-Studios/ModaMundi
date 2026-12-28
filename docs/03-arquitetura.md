# 03 · Arquitetura

Tudo aqui é **[PROPOSTA]** até a primeira semana de protótipo confirmar, exceto o que estiver marcado como **[DECIDIDO]**.

## Princípios
- **Orientado a dados:** peças e pedidos são `Resource`. Adicionar uma peça não exige código.
- **Menus em cena única, gameplay em cenas dedicadas.** `src/main.gd` faz a troca. **[DECIDIDO]**
- **Interface não conhece o save.** Ela fala com `GameState`.
- **Carregar sob demanda.** Textura de peça só é carregada quando selecionada.

## Cenas e navegação

### Menus [DECIDIDO]
`src/desk/desk.tscn`: mesa única com `Camera2D`. Seções: inicial, menu, jogar, galeria, opções e sobre/créditos. Cada uma é uma subcena em `src/desk/sections/`, baseada em `desk_section.tscn`. A posição na mesa é definida em `desk.tscn`.

### Gameplay
Cenas dedicadas em `src/screens/`, que pedem navegação pelo sinal `navigate`.

| Cena | Função |
|---|---|
| `free_mode` | Modo livre |
| `requests_mode` | Pedidos |
| `shop` | Loja (placeholder) |

### Planejadas [PROPOSTA]
| Cena | Função |
|---|---|
| `Boot` | Carregamento inicial e idioma |
| `CharacterCreator` | Monta personagem (modo livre) |
| `ClientDialogue` | Diálogo do pedido no balcão |
| `Atelier` | Montagem do look |
| `Photo` | Captura e download |
| `Cover` | Capa de revista opcional |

## Autoloads (singletons)
| Nome | Responsabilidade |
|---|---|
| `GameState` | Fama, peças desbloqueadas, pedidos feitos, look atual |
| `SaveManager` | Ler e gravar JSON ([04](04-dados-e-save.md)) |
| `Catalog` | Carrega `ItemData` e `RequestData` |
| `Settings` | Idioma e volume |

## Montagem do look
O look é um dicionário: camada → escolha.

```
look = {
  "superior": { "item_id": "asia_top_01", "cor": "#B8523B", "textura": "tex_01" },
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
`RequestChecker.check(request, look)` devolve uma lista de booleanos, um por requisito. Interface mostra o checklist marcando cada item. Entrega só ativa com tudo `true`.

## Sinais principais
`item_equipped`, `look_changed`, `request_delivered`, `fame_changed`, `item_purchased`, `save_requested`.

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
│   ├── requests/     RequestData (.tres)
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
- Resolução base 1280×720, stretch mode `canvas_items`, aspecto `expand`. **[PROPOSTA]**
- Orientação no celular: paisagem. **[DECIDIDO]**