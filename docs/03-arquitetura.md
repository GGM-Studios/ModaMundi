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

## Autoloads (singletons) **[PROPOSTA, ainda não existem]**
| Nome | Responsabilidade |
|---|---|
| `EstadoJogo` | Fama, peças desbloqueadas, pedidos feitos, look atual |
| `GerenciadorSave` | Ler e gravar JSON ([04](04-dados-e-save.md)) |
| `Catalogo` | Carrega `DadosPeca`, `DadosConjunto`, `DadosTextura` e `DadosPedido` |
| `Configuracoes` | Idioma e volume |

## Montagem do look
A classe `Visual` (`src/data/visual.gd`) guarda uma peça por camada:

```gdscript
var camadas: Dictionary = {}  # { camada: { "peca", "cor", "textura" } }
```

- `vestir(peca, cor)`: substitui a peça da mesma camada.
- `vestir_conjunto(conjunto, pecas)`: botão Completo, veste superior e inferior.
- `pintar(camada, cor)` e `aplicar_textura(camada, textura)`: a camada precisa estar vestida.
- `em_ordem()`: itens de trás para frente, pelo valor do enum `DadosPeca.Camada`.

A arte é carregada por `load(peca.caminho_arte)` só quando a peça é desenhada. Hoje isso acontece em `src/teste/teste_dados.gd`, que ainda não aplica cor nem textura na tela. O shader está em [05](05-pipeline-de-arte.md).

Pontos de atenção:
- Ícones da grade são pequenos e podem ser carregados juntos.
- Se o `load()` travar o quadro no celular, teste carregamento em segundo plano. Em exportação Web sem threads, esse recurso pode se comportar diferente. Valide no protótipo.

## Checagem de pedido
`VerificadorPedido.verificar(pedido, visual, texturas)` devolve uma lista de booleanos, um por requisito. A interface marca cada item. Entrega só ativa com tudo `true`.

## Sinais principais **[PROPOSTA]**
Hoje existem `navegar`, `jogo_solicitado` e `secao_solicitada`. Planejados:

`peca_vestida`, `visual_alterado`, `pedido_entregue`, `fama_alterada`, `peca_comprada`, `salvamento_solicitado`.

## Estrutura de pastas
```
/
├── project.godot
├── export_presets.cfg
├── README.md · README.en.md · AGENTS.md
├── docs/               documentação para devs
├── src/
│   ├── principal.tscn  cena principal e troca de telas
│   ├── mesa/           menus (mesa única e seções)
│   ├── telas/          modo livre, pedidos e loja
│   ├── data/           classes dos dados e checagem de pedido
│   └── teste/          cena de teste dos dados
├── data/
│   ├── pecas/          <regiao>/<tipo>/*.tres
│   ├── conjuntos/      botão Completo
│   ├── pedidos/        DadosPedido (.tres)
│   ├── texturas/       DadosTextura (.tres)
│   └── traducoes/      mesa.csv, jogo.csv
├── assets/
│   ├── pecas/          <regiao>/<tipo>/*.webp
│   ├── personagem/     boca, cabeca, corpo, cabelo_frente, cabelo_tras, nariz, olho, orelha
│   └── interface/      arte da interface
└── export/             builds (fora do Git)
```

`src/data/` guarda o código das classes. `data/` guarda o conteúdo (`.tres` e CSV). `BibliotecaDados.carregar(pasta)` lê `res://data/<pasta>` com as subpastas.

**[PROPOSTA]** Pastas futuras: `src/autoload/`, `src/atelie/`, `src/iu/` e `assets/patterns/`.

## Interface para toque
- Alvos de toque grandes (a partir de cerca de 44 px).
- Use nós `Control` e âncoras. Teste vários tamanhos de tela.
- Stretch mode `canvas_items` e aspecto `expand` já configurados em `project.godot`. Resolução base 1280×720 **[PROPOSTA]**.
- Orientação no celular: paisagem. **[DECIDIDO]**