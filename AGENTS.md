# AGENTS.md — Moda Mundi (nome provisório)

Guia direto para agentes de IA. Leia antes de gerar código, texto ou conteúdo.

## Projeto
Jogo 2D de moda (dress-up) para navegador, feito em Godot 4.8 com exportação Web. Android e iOS se der. Idioma do jogo: pt-BR primeiro, en depois. Portfólio de estudantes de gamedev e de moda. Prazo: 20/12/2026 até a 1ª semana de fev/2027.

## Regras que não podem ser quebradas
1. **Sem notas, estrelas de avaliação, rankings ou score de looks.** Pedido tem checklist objetivo (cumpriu ou não). As estrelas dourada e azul são apenas o ícone de que há um pedido na região.
2. **Sem telemetria, login ou envio de dados.** O save é local.
3. **Renderer Compatibility.** Não use recursos que não rodam em Web.
4. **Texto de interface só via `tr()`** (CSV de traduções pt_BR e en). Sem string fixa na UI.
5. **Não invente assets.** Sem arte, use placeholder (forma colorida, em cores suaves) com o mesmo `ItemData`.
6. **Conteúdo cultural é sensível.** Não invente descrição, origem ou significado de peça. Use `[A PREENCHER]` e peça fonte.
7. **Não adicione dependências ou addons** sem pedir.
8. **Sem "forma".** O CTF do projeto é só **cor e textura**. Não crie opção de forma (formato de rosto, formato de peça) no ateliê, nos dados, no save ou na loja.

## Modos
- **Livre:** monta personagem (cor, olhos, boca, orelhas etc.), ateliê, foto, capa de revista opcional.
- **Pedidos:** diálogo com cliente, ateliê, entrega, fama, capa de revista opcional.
  - 6 pedidos principais (um por região). Pedidos secundários liberam depois.
  - Checklist por: coleção, tipo de peça, cor, textura.
- **Fama:** moeda. Compra peças, acessórios e, talvez, tons de pele na loja.

Fluxo: Menu inicial → Menu (Jogar, Galeria, Opções, Sobre/Créditos) → Jogar (Livre, Pedidos).

## Direção de arte e interface
Decidido com a equipe. Vale para menus, ateliê, placeholders e telas finais.

- **Estética artesanal.** Menus e elementos de interface são feitos de folhas de papel, materiais de arte e itens parecidos, como se tudo estivesse sobre uma bancada de trabalho. Evite interface digital lisa. Lista de materiais: `[A DEFINIR]`.
- **Clima tranquilo.** Cores suaves. Sem cores fortes ou vibrantes em excesso, nem nos placeholders. Paleta: `[A DEFINIR]`.
- **Sensação de obra de arte.** Criar o personagem e combinar roupas deve passar a sensação de criar uma pequena obra de arte. O manequim (ou personagem) montado fica sobre um papel com textura, uma tela ou algo parecido.
- **Navegação como nos menus de The Binding of Isaac: Rebirth.** Tudo fica em uma única mesa de trabalho. Uma câmera se move sobre o plano da mesa, de seção em seção (menu inicial, menu, jogar, galeria, opções, sobre/créditos, ateliê). Não há troca de tela por corte. Implementação em Convenções.
- **Layout do ateliê:**
  - Manequim centralizado.
  - Esquerda: opções de edição do corpo, só no modo Livre.
  - Direita: roupas, nos dois modos, apresentadas como notas de um fichário (ou algo do gênero).
  - Detalhes do fichário (abas, argolas, divisão por coleção ou tipo de peça): `[A DEFINIR]`.
- Orientação da tela no celular (retrato ou paisagem), já que o ateliê tem painéis nos dois lados: `[A DEFINIR]`.

## Coleções
6 coleções, 6 a 8 peças cada: América do Norte, América Latina, Norte da África, Sul da África, Ásia, Oceânia. O jogo deve funcionar com qualquer número de coleções completas (dados vêm de `ItemData`).

## Arte e camadas
- Peças desenhadas à mão, escaneadas, **em tons de cinza**. Cor e textura entram por shader.
- Canvas: 1488×2104 px, fundo transparente. É a folha escaneada (1654×2339) cortada a 90%, sem redimensionar. Todas as peças no mesmo canvas, posição (0,0). Sem ajuste por peça.
- Formato: WebP transparente.
- Ordem das camadas, de trás para frente: cabelo trás, corpo, orelha, cabelo frente, boca, nariz, olhos, sapato, inferior, superior, look completo (substitui inferior e superior), acessórios.
- **Memória:** WebP reduz arquivo, mas cada camada ainda vale cerca de 12,5 MB de VRAM. Carregue a peça só quando for selecionada, mais os ícones. Nunca carregue todas.
- Pastas: `assets/pieces/<regiao>/<tipo>/`. Nomes: `[A DEFINIR]`.

## Dados `[PROPOSTA]`
`ItemData` (Resource): `id`, `nome` (chave de tradução), `regiao`, `tipo`, `camada`, `textura`, `descricao` (chave), `fonte_cultural`, `preco_fama`, `desbloqueada`.
`Pedido`: `id`, `tipo` (principal ou secundário), `regiao`, `dialogo` (chave), `requisitos` (coleção, tipo, cor, textura), `recompensa_fama`.

## Save
- JSON em `user://` (IndexedDB na Web). Campo `versao` obrigatório.
- Guarda: fama, peças desbloqueadas, pedidos feitos, looks (listas de IDs com cor e textura, nunca imagem) e opções.
- Salvar ao concluir pedido e ao comprar. Não só ao sair.
- Backup por arquivo ou código: `[A CONFIRMAR]`.

## Estrutura
`src/` cenas e scripts · `data/` ItemData, pedidos, textos · `assets/` arte · `docs/` documentação para devs (comece por `docs/README.md`) · `export/` builds (fora do Git). `[PROPOSTA]`

## Convenções
- Código e identificadores em inglês. Textos de jogo em chaves traduzíveis.
- A interface é uma única mesa de trabalho: uma cena (`Desk`) com uma `Camera2D` que se move entre as seções. Cada seção é uma subcena instanciada na mesa. Um script `Main` (ou autoload) controla a câmera e o estado do jogo. `[PROPOSTA]`
- Seção não carrega arte pesada ao entrar: peças só quando selecionadas (ver Memória).
- Mudanças pequenas e testáveis. Teste no navegador e no celular antes de dar por pronto.

## Sprints
3 sprints de 2 semanas, com folga no fim. Datas e escopo de cada uma em `SPRINTS.md`. Trabalhe só no escopo da sprint atual, a menos que peçam outro.

## Prioridade
1. Um pedido completo com peças placeholder, fama, desbloqueio e save, rodando em Web.
2. Ateliê (cor e textura) com o layout de Direção de arte e interface, personagem e pedidos.
3. Coleções reais e loja.
4. Foto, galeria e capa de revista simples.
5. Se sobrar tempo: capa editável, reações (💓 👍 😝 😄), efeitos sonoros e visuais.

## Fora do escopo
Telemetria, login, ranking e nota, forma (formato de rosto ou de peça), gerador procedural de pedidos.

## Pendências (não invente)
Nome final, licenças, paleta de cores suaves, lista de materiais e estilo da interface, como a arte da interface será feita e entrará no jogo, detalhes do fichário, orientação da tela no celular, nomes de arquivo, links da equipe, fontes tipográficas, sons e músicas, regra de desbloqueio de peças `[A CONFIRMAR]`, quais coleções entram no primeiro lote de peças reais.
