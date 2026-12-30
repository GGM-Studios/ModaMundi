# AGENTS.md — Moda Mundi (nome provisório)

Guia direto para agentes de IA. Leia antes de gerar código, texto ou conteúdo.

## Projeto
Jogo 2D de moda (dress-up) para navegador, feito em Godot 4.8 com exportação Web. Android e iOS se der. Idioma do jogo: pt-BR primeiro, en depois. Portfólio de estudantes de gamedev e de moda. Prazo: 20/12/2026 até a 1ª semana de fev/2027.

## Regras que não podem ser quebradas
1. **Sem notas, estrelas de avaliação, rankings ou score de looks.** Pedido tem checklist objetivo (cumpriu ou não). As estrelas dourada e azul são apenas o ícone de que há um pedido na região.
2. **Sem telemetria, login ou envio de dados.** O save é local.
3. **Renderer Compatibility.** Não use recursos que não rodam em Web.
4. **Texto de interface só via `tr()`** (CSV de traduções pt_BR e en). Sem string fixa na UI.
5. **Não invente assets.** Sem arte, use placeholder (forma colorida, em cores suaves) com o mesmo `DadosPeca`.
6. **Conteúdo cultural é sensível.** Não invente descrição, origem ou significado de peça. Use `[A PREENCHER]` e peça fonte.
7. **Não adicione dependências ou addons** sem pedir.
8. **Sem "forma" nas roupas.** Peças de roupa só mudam **cor e textura**: sem variação de forma no ateliê, nos dados, no save ou na loja. Elementos do rosto e do personagem podem variar de forma.

## Modos
- **Livre:** monta personagem (cor, olhos, boca, orelhas etc.), ateliê, foto e galeria.
- **Pedidos:** diálogo com cliente no balcão, ateliê, entrega, fama (com atalho direto para a Loja e opção de foto).
- **Loja:** acessível tanto pelo menu **Jogar** quanto após ganhar fama em um pedido. Usa **fama** para comprar novas peças, acessórios e, possivelmente, tons de pele.
- **Fama:** moeda ganha ao concluir pedidos, usada na Loja.

Fluxo: Menu inicial → Menu (Jogar, Galeria, Opções, Sobre/Créditos) → Jogar (Modo livre, Pedidos, Loja).

## Direção de arte e interface
Decidido com a equipe. Vale para menus, ateliê, placeholders e telas finais.

- **Estética artesanal.** Menus e elementos de interface são feitos de folhas de papel, materiais de arte e itens parecidos, como se tudo estivesse sobre uma bancada de trabalho. Evite interface digital lisa. Lista de materiais: papel cartão envelhecido, papel kraft, tinta nanquim/sépia, lacre de cera, madeira de carvalho, latão, recortes fotográficos e pintura em aquarela.
- **Clima tranquilo.** Cores suaves. Sem cores fortes ou vibrantes em excesso, nem nos placeholders. Paleta: Tons de bege (`#F2E8D5`, `#D5C2A5`), marrons (`#7D5333`, `#463020`, `#382E28`), verde oliva (`#6F7D5C`) e vermelho terracota (`#B8523B`, `#C97A63`).
- **Sensação de obra de arte.** Criar o personagem e combinar roupas deve passar a sensação de criar uma pequena obra de arte. O manequim (ou personagem) montado fica sobre um papel com textura, uma tela ou algo parecido.

- **Navegação de Menus vs. Gameplay:**
  - **Menus (estilo *The Binding of Isaac: Rebirth*):** Tela inicial, Menu, Jogar (Modo livre, Pedidos, Loja), Galeria, Opções e Sobre/Créditos ficam em uma única cena de mesa de trabalho, onde uma `Camera2D` desliza de seção em seção sem troca por corte.
  - **Cenas de Gameplay:** Ao entrar em **Modo livre**, **Pedidos** ou **Loja**, o jogo carrega uma cena dedicada com ambientação própria (diferente da mesa dos menus), mantendo a lógica visual tátil.
- **Fluxo de Câmera em Pedidos (Balcão):**
  - O modo **Pedidos** é o único momento em que a câmera sai da visão superior da bancada de trabalho.
  - Ao iniciar o pedido, a câmera foca no **cliente atrás de um balcão** (visão frontal/de atendimento) exibindo as linhas de diálogo e requisitos.
  - Após receber o pedido, a câmera volta para a visão da bancada de trabalho do ateliê para a montagem do look.

- **Layout do ateliê:**
  - Manequim centralizado.
  - Esquerda: opções de edição do corpo, só no modo Livre. Personalizar cores, como o tom da pele deve possuir o seletor de cores em formato de uma godê de aquarela. Diferentes tipos de olhos, narizes, bocas e afim devem ser representados num fichário ou livro.
  - Direita: roupas, nos dois modos, apresentadas como notas de um fichário de fotos, onde cada peça se encontra numa fotografia polaroid dentro do álbum e as divisões entre tipos de roupa e regiões, separadas por post-its e marcadores de página do fichário.
  - Detalhes do fichário (abas, argolas, divisão por coleção ou tipo de peça): `[A DEFINIR]`.
- Orientação da tela no celular: paisagem.

## Coleções
7 coleções, 6 a 8 peças cada: América do Norte, América Latina, Norte da África, Sul da África, Ásia, Europa, Oceania. O jogo deve funcionar com qualquer número de coleções completas (dados vêm de `DadosPeca`).

## Arte e camadas
- Peças desenhadas à mão, escaneadas, **em tons de cinza**. Cor e textura entram por shader.
- Canvas: 1488×2104 px, fundo transparente. É a folha escaneada (1654×2339) cortada a 90%, sem redimensionar. Todas as peças no mesmo canvas, posição (0,0). Sem ajuste por peça.
- Formato: WebP transparente.
- Ordem das camadas, de trás para frente: cabelo trás, corpo, cabeça (formato do rosto), orelha, boca, nariz, olhos, cabelo frente (cobre o rosto), calçado, inferior, superior, casaco, acessório.
- **Corpo:** manequim fixo, sem variação de forma, para as roupas encaixarem. A cabeça (formato do rosto) pode variar.
- **Botões de roupa:** Superior, Inferior, Completo (veste uma peça superior e uma inferior juntas), Casaco (também moletons, ternos, sobretudos etc.), Calçado e Acessório. Depois de vestidas, as peças são individuais: cada uma é editada e substituída separadamente.
- **Cor e textura:** a textura (padrão ou estampa) é aplicada sobre a área desenhada da peça e nunca passa para a área transparente.
- **Memória:** WebP reduz arquivo, mas cada camada ainda vale cerca de 12,5 MB de VRAM. Carregue a peça só quando for selecionada, mais os ícones. Nunca carregue todas.
- Pastas: `assets/pecas/<regiao>/<tipo>/`. Nome: `<reg>_<peca>_<variante>_<nn>.webp`. ID: `<regiao>/<tipo>/<nome>`. Detalhes em `docs/05-pipeline-de-arte.md`.
- Sigla da região (`<reg>`): `ano`, `ala`, `naf`, `saf`, `asi`, `eur`, `oce`.

## Dados
`DadosPeca`, `DadosConjunto`, `DadosTextura`, `DadosPedido` e `Requisito` (Resources). Campos em `docs/04-dados-e-save.md`.

## Pedidos
- Cada cliente faz um pedido, com um ou mais requisitos. Todos precisam ser cumpridos.
- Um requisito pode ser amplo (ter amarelo na roupa) ou específico (peça da Ásia, peça da América Latina, textura do Norte da África).
- Cor e textura valem em qualquer peça, a menos que o requisito indique uma peça ou tipo (ex.: um acessório).

## Save
- JSON em `user://` (IndexedDB na Web). Campo `versao` obrigatório.
- Guarda: fama, peças desbloqueadas, pedidos feitos, looks (listas de IDs com cor e textura, nunca imagem) e opções.
- Salvar ao concluir pedido e ao comprar. Não só ao sair.
- No navegador, deve haver backup por arquivo ou código: `[A CONFIRMAR]`.
- No mobile, deve haver backup por arquivo ou código: `[A CONFIRMAR]`.

## Estrutura
`src/` cenas e scripts (`mesa/`, `telas/`, `data/` classes, `teste/`) · `data/` Resources (`pecas/`, `conjuntos/`, `pedidos/`, `texturas/`) e `traducoes/` · `assets/` arte (`pecas/`, `personagem/`, `interface/`) · `docs/` documentação para devs (comece por `docs/README.md`) · `export/` builds (fora do Git). Árvore completa em `docs/03-arquitetura.md`.

## Convenções
- Todos os identificadores e campos em **português**, sem acento (`regiao`, `calcado`). Exceção: as pastas principais `src/`, `data/` e `assets/`. Nomes da própria Godot ficam como são. Textos de jogo em chaves traduzíveis.
- **Arquitetura de Cenas:** Os menus operam em uma cena única (`Mesa`) com `Camera2D` navegando entre subcenas. Ao iniciar o gameplay (**Modo livre**, **Pedidos** ou **Loja**), o gerenciador (`Principal` ou autoload) faz a transição para a cena correspondente de jogo (Ateliê/Balcão ou Loja).
- Seção não carrega arte pesada ao entrar: peças só quando selecionadas (ver Memória).
- Mudanças pequenas e testáveis. Teste no navegador e no celular antes de dar por pronto.

## Sprints
3 sprints de 2 semanas, com folga no fim. Datas e escopo de cada uma em `SPRINTS.md`. Trabalhe só no escopo da sprint atual, a menos que peçam outro.

## Prioridade
1. Um pedido completo com peças placeholder, fama, desbloqueio e save, rodando em Web.
2. Ateliê (cor e textura) com o layout de Direção de arte e interface, personagem e pedidos.
3. Coleções reais e loja.
4. Foto (download PNG) e galeria.
5. **Se sobrar tempo:** capa de revista editável e opcional (o jogador pode salvar o look na galeria sem passar por ela), reações (💓 👍 😝 😄), efeitos sonoros e visuais.

## Fora do escopo
Telemetria, login, ranking e nota, forma de peças de roupa, gerador procedural de pedidos.

## Pendências (não invente)
Nome final, licenças, como a arte da interface será feita e entrará no jogo, detalhes do fichário, links da equipe, fontes tipográficas, sons e músicas, regra de desbloqueio de peças `[A CONFIRMAR]`, quais coleções entram no primeiro lote de peças reais.
