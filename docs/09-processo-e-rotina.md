# 09 · Processo e rotina

## Cronograma
Início em 20/12/2026. Entrega na primeira semana de fevereiro de 2027. Datas aproximadas.

| Semana | Período | Foco | Pronto quando |
|---|---|---|---|
| 1 | 20/12 a 26/12 | Planejamento, manequim, ficha de arte, protótipo técnico | Peça piloto no ateliê e export Web no celular |
| 2 | 27/12 a 02/01 | Estrutura técnica, ateliê base e salvamento | Equipar, trocar cor e salvar funcionam |
| 3 | 03/01 a 09/01 | Montagem de looks, personagem, 1ª coleção | Uma coleção completa jogável |
| 4 | 10/01 a 16/01 | Pedidos, checklist, mais coleções, textura e forma | Pedidos principais funcionam |
| 5 | 17/01 a 23/01 | Fama, loja, foto, galeria, capa de revista | Ciclo completo do modo pedidos |
| 6 | 24/01 a 30/01 | Testes, correções, publicação | Versão publicada e testada |

Natal e Ano Novo reduzem o ritmo nas duas primeiras semanas. Mantenha uma semana de folga se possível.

## Prioridade (se o tempo apertar)
1. Um pedido completo com peças placeholder, fama, desbloqueio e save, rodando na Web.
2. Ateliê com cor, textura e forma, e personagem.
3. Coleções reais e loja.
4. Foto, galeria e capa de revista simples.
5. Se sobrar tempo: capa editável, reações, efeitos.

Regra de corte: se a arte não chegar até o fim da semana 3, congele o que existe. Entregue menos coleções, bem feitas, em vez de todas pela metade.

## Responsabilidades
| Pessoa | Entrega |
|---|---|
| GGM | Arquitetura, ateliê, pedidos, salvamento, gestão |
| Sabs | Direção de arte, roupas, coleções |
| Hynak4 | Personagem, poses, expressões, pesquisa cultural |
| Gabs | Telas e interfaces auxiliares, apoio de programação |

A disponibilidade varia. Dê a cada pessoa tarefas pequenas e independentes, e use placeholders para não bloquear ninguém.

## Rotina
- **Reunião semanal:** dia e horário **[A DEFINIR]**.
- **Sexta dos registros:** 30 minutos, toda sexta. Cada pessoa guarda seus materiais da semana e atualiza o diário ([processo/](processo/README.md)).
- **Kanban:** Miro. Colunas sugeridas: A fazer, Fazendo, Revisão, Pronto. Só a semana atual e a próxima detalhadas.

## Git
- Branch principal: `main`. Funcionalidades em branches `feat/<assunto>` e correções em `fix/<assunto>`. **[PROPOSTA]**
- Commits curtos, no imperativo, em português ou inglês (escolham um).
- Tag a cada marco: `v0.1-prototipo`, `v0.3-ateliê`, `v1.0`.
- Arquivos de arte finais (WebP) vão para o Git. Arquivos de trabalho (scans originais, Krita, Canva) ficam em pasta compartilhada fora do Git.
- Se o repositório crescer demais, considere Git LFS para os WebP.
- `.gitignore` do Godot, incluindo `export/`.

## O que guardar para o portfólio
Todo esse material alimenta o case study depois.
- Croquis, rascunhos e moodboards (com fonte).
- Fotos das folhas desenhadas antes e depois do tratamento.
- Prints e GIFs de cada semana.
- Decisões e motivos (por que cortou ou mudou). Veja [11-decisoes.md](11-decisoes.md).
- Testes com pessoas: o que travou.
- Versões marcadas com tag.
- Créditos de cada pessoa e data.
- Licença e origem de cada fonte, som e música.

## Comunicação
- Canal único para a equipe: **[A DEFINIR]**.
- Decisões importantes vão para [11-decisoes.md](11-decisoes.md), e não só para o chat.
