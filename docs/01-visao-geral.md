# 01 · Visão geral e escopo

## O que é
Moda Mundi (nome provisório) é um jogo 2D de moda para navegador. O jogador monta looks femininos misturando peças inspiradas em culturas de seis regiões do mundo, com liberdade criativa e sem avaliação.

É também portfólio de estudantes de desenvolvimento de jogos e de design de moda.

## Público
- Pessoas interessadas em moda.
- Meninas de 8 a 15 anos.
- Jogadores casuais que buscam entretenimento leve, rápido e visual no smartphone.

Consequências: interface pensada para toque, sessões curtas, nenhum dado pessoal coletado.

## Princípios
1. Sem notas, rankings ou avaliação dos looks.
2. Liberdade criativa antes de desafio.
3. Diversidade cultural com contexto e respeito.
4. Leve e rápido de abrir: o jogo carrega no navegador sem instalação.

## Plataformas
| Plataforma | Situação |
|---|---|
| Web (HTML5) | Principal **[DECIDIDO]** |
| Android | Se der **[DECIDIDO]** |
| iOS | Se der. Exige Mac, Xcode e conta de desenvolvedor **[DECIDIDO]** |

## Equipe
| Pessoa | Responsabilidade |
|---|---|
| GGM | Programação, arquitetura, interface, gestão |
| Sabs | Direção de arte, roupas, coleções |
| Hynak4 | Personagens, poses, olhos, bocas, expressões. Preferência para pesquisa cultural, junto de Sabs |
| Gabs | Apoio de programação e interfaces |

## Escopo da versão 1
**Dentro**
- Modo livre (com criação de personagem) e modo pedidos.
- Montagem de look por cor, textura e forma.
- 6 coleções com 6 a 8 peças cada, com contexto cultural.
- 6 pedidos principais (um por região) e pedidos secundários.
- Fama como moeda e loja.
- Foto com download de PNG e galeria.
- Capa de revista opcional, nos dois modos (versão simples).
- Salvamento local.
- Português e inglês.

**Se sobrar tempo**
- Capa de revista editável: texto, cores, filtros e stickers.
- Reações ao vestir (💓 👍 😝 😄).
- Efeitos sonoros e visuais.

**Fora do escopo**
- Telemetria, cadastro e login.
- Notas, rankings, avaliação.
- Gerador procedural de pedidos.

## Prazo
Início em 20/12/2026. Entrega na primeira semana de fevereiro de 2027. Cronograma em [09](09-processo-e-rotina.md).

## Riscos principais
| Risco | Mitigação |
|---|---|
| Arte feita à mão atrasa (36 a 48 peças) | Uma coleção completa primeiro. Jogo funciona com qualquer número de coleções completas. Placeholders até a arte chegar. |
| Memória no celular | Carregar a peça só quando selecionada. Ver [05](05-pipeline-de-arte.md). |
| Hospedagem limita tamanho de arquivo | Verificar tamanho do export cedo. Ver [06](06-exportacao-e-hospedagem.md). |
| Pouca disponibilidade de parte da equipe | Tarefas pequenas, sem bloqueios. Ver [09](09-processo-e-rotina.md). |
| iOS dá problema | iOS é opcional. Web funciona em iOS pelo navegador. |
