# 03 · Arquitetura

Tudo aqui é **[PROPOSTA]** até a primeira semana de protótipo confirmar, exceto o que estiver marcado como **[DECIDIDO]**.

## Princípios
- **Orientado a dados:** peças e pedidos são `Resource`. Adicionar uma peça não exige código.
- **Menus em cena única, gameplay em cenas dedicadas.** `src/principal.gd` faz a troca. **[DECIDIDO]**
- **Interface não conhece o save.** Ela fala com `EstadoJogo`.
- **Carregar sob demanda.** Textura de peça só é carregada quando selecionada.

## Cenas e navegação

### Menus [DECIDIDO]
`src/mesa/mesa.tscn`: mesa única com `Camera2D`. Seções: inicial, menu, jogar, galeria, opções e sobre/créditos. Cada uma é uma subcena em `src/mesa/secoes/`, baseada em `secao_mesa.tscn`. A posição na mesa é definida em `mesa.tscn`.

### Gameplay
Cenas dedicadas em `src/telas/`, que pedem navegação pelo sinal `navegar`.

| Cena | Função |
|---|---|
| `modo_livre` | Modo livre |
| `modo_pedidos` | Pedidos |
| `loja` | Loja (placeholder) |

### Planejadas [PROPOSTA]
| Cena | Função |
|---|---|
| `Inicializacao` | Carregamento inicial e idioma |
| `CriadorPersonagem` | Monta personagem (modo livre) |
| `DialogoCliente` | Diálogo do pedido no balcão |
| `Atelie` | Montagem do look |
| `Foto` | Captura e download |
| `Capa` | Capa de revista opcional |

## Autoloads (singletons)
| Nome | Responsabilidade |
|---|---|
| `EstadoJogo` | Fama, peças desbloqueadas, pedidos feitos, look atual |
| `GerenciadorSave` | Ler e gravar JSON ([04](04-dados-e-save.md)) |
| `Catalogo` | Carrega `DadosPeca`, `DadosConjunto`, `DadosTextura` e `DadosPedido` |
| `Configuracoes` | Idioma e volume |

## Montagem do look
O look é um dicionário: camada → escolha.

```
visual = {
  "superior": { "peca_id": "asia/superior/camisa_lisa_01", "cor": "#B8523B", "textura": "listras_01" },
  "inferior": { ... }
}
```

Cada camada tem um nó `Sprite2D` (ou `TextureRect`) com material de shader ([05](05-pipeline-de-arte.md)). Vestir uma peça substitui a da mesma camada. O botão Completo veste duas peças (superior e inferior).

Carregamento sob demanda:

```gdscript
func vestir(peca: DadosPeca) -> void:
    camadas[peca.camada].texture = load(peca.caminho_arte)  # só quando selecionada

func tirar(camada: StringName) -> void:
    camadas[camada].texture = null
```

Pontos de atenção:
- Ícones da grade são pequenos e podem ser carregados juntos.
- Se o `load()` travar o quadro no celular, teste carregamento em segundo plano. Em exportação Web sem threads, esse recurso pode se comportar diferente. Valide no protótipo.

## Checagem de pedido
`VerificadorPedido.verificar(pedido, visual)` devolve uma lista de booleanos, um por requisito. A interface marca cada item. Entrega só ativa com tudo `true`.

## Sinais principais
`peca_vestida`, `visual_alterado`, `pedido_entregue`, `fama_alterada`, `peca_comprada`, `salvamento_solicitado`.

## Estrutura de pastas **[PROPOSTA]**
```
/
├── project.godot
├── src/            cenas e scripts
│   ├── autoload/
│   ├── telas/
│   ├── atelie/
│   └── iu/
├── data/
│   ├── pecas/      DadosPeca (.tres)
│   ├── pedidos/    DadosPedido (.tres)
│   └── traducoes/  traduções (CSV)
├── assets/
│   ├── pecas/<regiao>/<tipo>/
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