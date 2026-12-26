# Moda Mundi (nome provisório)

> Jogo 2D de moda para navegador, sobre liberdade criativa na montagem de looks femininos que combinam a cultura de diferentes regiões do mundo.

🇧🇷 Português · [🇺🇸 English](README.en.md)

[Se você está trabalhando no projeto, clique aqui](docs/README.md)

<!-- ![Capa do jogo](docs/img/capa.png) <!-- [A PREENCHER] -->

## Sobre

**Moda Mundi** é um jogo indie de moda no estilo *dress-up*, feito para ser leve, rápido e visual, principalmente no celular. O jogador monta looks misturando peças de seis coleções inspiradas em culturas de diferentes regiões, e experimenta **cor e textura**, num visual artesanal e tranquilo.

O projeto também é **portfólio** de estudantes de desenvolvimento de jogos e de design de moda.

**Público:** pessoas interessadas em moda, meninas de 8 a 15 anos e jogadores casuais que buscam entretenimento leve e rápido no smartphone.

### Princípios

- Sem notas, rankings ou avaliação dos looks. Os pedidos têm checklist objetivo: cumpriu ou não cumpriu.
- Liberdade criativa em primeiro lugar.
- Diversidade cultural com contextualização e respeito.
- Clima tranquilo: cores suaves, sem cores fortes ou vibrantes em excesso.
- Estética artesanal: montar um look deve passar a sensação de criar uma pequena obra de arte.
- As estrelas (douradas e azuis) são apenas o ícone de que há um pedido naquela região. Não são nota.

## Status

🚧 **Em preparação.** Desenvolvimento previsto de 20/12/2026 até a primeira semana de fevereiro de 2027 (6 semanas).
<!--
## Jogue

| Onde | Link |
|---|---|
| Navegador (Vercel ou Cloudflare) | [A PREENCHER] |
| itch.io | [A PREENCHER] |
| Android | [A PREENCHER] (se der) |
| iOS | [A PREENCHER] (se der) |
-->

## Como o jogo funciona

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
  L --> M[Montar personagem] --> AT[Ateliê] --> F[Foto e Galeria]
  P --> D[Diálogo com o cliente] --> AT2[Ateliê] --> E[Entregar look] --> FA[Receber fama]
  FA --> LJ
```

### Modo livre
Sem objetivos. O jogador monta o personagem (cor, olhos, boca, orelhas e mais), veste o look no ateliê, tira a foto e salva na galeria.

### Modo pedidos
Um cliente pede um look em um diálogo rápido. O jogador monta o look no ateliê, entrega e recebe **fama** (com opção de fotografar o look e acessar a loja em seguida).

- **6 pedidos principais** (estrela dourada), um por região.
- **Pedidos secundários** (estrela azul), liberados depois dos principais.
- **Checklist:** coleção(ões), tipo de peça (calça ou saia, camisa ou vestido), cor e textura.
- A graça está em misturar peças de culturas, cores e padrões diferentes.

### Fama e loja
**Fama** é a moeda do jogo. Com ela o jogador compra na loja novas peças, acessórios e, possivelmente, tons de pele.

### Ateliê
Montagem do look com **cor e textura**. O contexto cultural de cada peça aparece no jogo, possivelmente dentro do ateliê.

- O manequim fica centralizado, sobre um papel com textura ou uma tela.
- À esquerda ficam as opções de edição do corpo (só no modo Livre).
- À direita ficam as roupas (nos dois modos), apresentadas como notas de um fichário ou algo do gênero.

### Visual e navegação
Os menus iniciais ficam em uma única mesa de trabalho artesanal, onde folhas, documentos e materiais de arte estão espalhados. A navegação entre eles lembra a de *The Binding of Isaac: Rebirth*: uma câmera se move suavemente de seção em seção (Tela inicial, Menu, Jogar, Galeria, Opções e Sobre/Créditos).

Ao iniciar uma atividade (**Modo livre**, **Pedidos** ou **Loja**), o jogo transiciona para uma nova cena com ambientação própria:
- **Ateliê (Modo livre e Pedidos):** mantém a estrutura de bancada com ambientação renovada (manequim centralizado, opções da personagem à esquerda e fichário de roupas à direita).
- **Balcão de Pedidos:** no início do modo Pedidos, a câmera sai da bancada de trabalho para mostrar o cliente atrás de um balcão, apresentando seu pedido por meio de linhas de diálogo. Assim que o pedido é aceito, a câmera retorna à bancada para o jogador montar o look.


### Foto e galeria
Captura do look, download em PNG e galeria dos looks salvos.

## Coleções

6 coleções, cada uma com 6 a 8 peças (36 a 48 no total). Cada coleção é um botão com o nome ou ícone da região.

1. América do Norte
2. América Latina
3. Norte da África
4. Sul da África
5. Ásia
6. Oceânia

## Funcionalidades

**Versão 1**
- Modo livre e modo pedidos
- Montagem de personagem (modo livre)
- Montagem de look por cor e textura
- Menus artesanais em mesa única com câmera e cenas dedicadas para ateliê, balcão e loja
- 6 coleções, com contexto cultural
- Pedidos com checklist, fama e loja
- Foto com download de PNG e galeria
- Salvamento local, sem login
- Português e inglês
- Web, e Android/iOS se der

**Se sobrar tempo**
- **Capa de revista (opcional):** recurso extra para decorar a foto final (texto, cores, filtros e stickers). Não é obrigatória para concluir o look — o jogador pode tirar a foto e salvar direto na galeria sem criar uma capa.
- Reações ao vestir uma peça (💓 👍 😝 😄)
- Efeitos sonoros e visuais


**Fora do escopo**
- Telemetria
- Forma (formato de rosto ou de peça)
- Cadastro e login
- Notas, rankings e avaliação

## Plataformas

| Plataforma | Situação |
|---|---|
| Web (HTML5) | Principal |
| Android | Se der |
| iOS | Se der (exige Mac e Xcode) |

Navegadores e aparelhos testados: [A PREENCHER].

## Tecnologia

- **Engine:** Godot 4.8
- **Exportação:** Web (HTML5), Android e iOS (se der)
- **Hospedagem:** Vercel ou Cloudflare, e itch.io
- **Renderer:** Compatibility (necessário para Web)
- **Navegação:** cena de mesa (`Desk`) com `Camera2D` para os menus iniciais, transitando para cenas dedicadas de gameplay (Ateliê/Balcão e Loja).
- **Salvamento:** JSON em `user://` (IndexedDB no navegador)
- **Cor e textura:** shader sobre peças em tons de cinza
- **Dados das peças:** `ItemData` (Resource do Godot) `[A CONFIRMAR]`
- **Dependências e plugins:** [A PREENCHER]

### Como rodar

1. Instale o **Godot 4.8**.
2. Clone o repositório.
3. Abra `project.godot` no Godot.
4. Para jogar: aperte F5.
5. Para exportar para Web: `Projeto > Exportar > Web`. Teste servindo a pasta exportada por HTTP, sem abrir o `.html` direto.

### Estrutura do repositório `[PROPOSTA]`

```
/
├── project.godot
├── README.md
├── README.en.md
├── AGENTS.md
├── docs/            documentação para desenvolvedores
├── src/             cenas e scripts
├── data/            ItemData, pedidos e textos
├── assets/
│   ├── pieces/      <regiao>/<tipo>/ (superior, inferior, ...)
│   ├── character/   corpo, cabelo, olhos, boca, orelha, nariz
│   └── ui/
└── export/          builds (fora do Git)
```

## Arte

Feita à mão e digitalizada.

1. Um manequim base com linhas de referência é impresso em folhas A4.
2. Sabs e Hynak4 desenham as peças por cima.
3. As folhas são escaneadas (1654×2339 px) e cortadas a 90%, sem redimensionar a arte.
4. As peças são tratadas digitalmente, comprimidas em WebP transparente e entram no jogo **em tons de cinza**, para o shader aplicar cor e textura.

**Canvas:** 1488×2104 px. É a folha escaneada (1654×2339 px) cortada a 90%, sem redimensionar a arte.

**Ordem das camadas (de trás para frente):**

1. Cabelo (trás)
2. Corpo
3. Orelha
4. Cabelo (frente)
5. Boca
6. Nariz
7. Olhos
8. Sapato
9. Inferior
10. Superior
11. Look completo (opção que substitui inferior e superior exibindo uma combinação predeterminada e editável)
12. Acessórios

**Ferramentas:** Krita, paint.net, scanner, Canva e material de desenho físico.

Estilo visual: artesanal, clima tranquilo, cores suaves. Paleta: Tons de bege (`#F2E8D5`, `#D5C2A5`), marrons (`#7D5333`, `#463020`, `#382E28`), verde oliva (`#6F7D5C`) e vermelho terracota (`#B8523B`, `#C97A63`).

## Salvamento e privacidade

- O progresso é salvo no próprio aparelho, em JSON. Nada é enviado a servidores.
- O jogo **não coleta dados** e não tem login.
- Limpar os dados do site, usar aba anônima ou trocar de aparelho pode apagar o progresso.
- Backup por exportação de arquivo (download no celular) ou código de save: [A CONFIRMAR]

## Pontos de atenção

- O WebP reduz o tamanho dos arquivos, mas na memória de vídeo cada camada de 1488×2104 ainda ocupa cerca de 12,5 MB. Por isso o jogo só carrega a peça quando ela é selecionada.
- iOS exige Mac, Xcode e conta de desenvolvedor.
- Problemas conhecidos: [A PREENCHER durante o desenvolvimento]

## Processo de desenvolvimento

Este projeto documenta o caminho, e não só o resultado.

| Semana | Período | Foco | Registro |
|---|---|---|---|
| 1 | 20/12 a 26/12 | Planejamento e pré-produção | [A PREENCHER] |
| 2 | 27/12 a 02/01 | Estrutura técnica e protótipo | [A PREENCHER] |
| 3 | 03/01 a 09/01 | Montagem de looks | [A PREENCHER] |
| 4 | 10/01 a 16/01 | Pedidos, coleções e CTF | [A PREENCHER] |
| 5 | 17/01 a 23/01 | Fama, loja, foto e salvamento | [A PREENCHER] |
| 6 | 24/01 a 30/01 | Testes, correções e entrega | [A PREENCHER] |

Rascunhos, croquis, moodboards e devlog ficam em [`docs/processo/`](docs/processo/README.md).

## Roadmap `[PROPOSTA]`

- **v1:** o escopo da seção Funcionalidades.
- **v1.5:** capa de revista editável, reações e efeitos sonoros e visuais.
- **v2:** `[A DEFINIR]` (ex.: novos tons de pele, mais pedidos e coleções)

## Equipe

| Pessoa | Função | Links |
|---|---|---|
| GGM | Programação, arquitetura, interface e gestão | [A PREENCHER] |
| Sabs | Direção de arte, roupas e coleções | [A PREENCHER] |
| Hynak4 | Personagens, poses, olhos, bocas e expressões | [A PREENCHER] |
| Gabs | Apoio de programação e interfaces | [A PREENCHER] |

Projeto independente, feito por conta própria.

## Feedback e contribuições

Sugestões e bugs são bem-vindos, vindos de amigos e de comunidades de desenvolvimento de jogos. Canal: [A PREENCHER].

## Licença

- Código: [A DEFINIR]
- Arte: [A DEFINIR]

## Créditos e referências

- Referências culturais e fontes de pesquisa: [A PREENCHER]
- Fontes tipográficas, sons e músicas: [A PREENCHER]

## Documentação

Documentação para desenvolvedores em [`docs/`](docs/README.md).
