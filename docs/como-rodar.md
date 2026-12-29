# Como rodar o Moda Mundi

**Pasta do projeto** é a pasta que tem o arquivo `project.godot`.

## Jogar no Godot
1. Abra o projeto no Godot.
2. Aperte **F5**.

## Testar peças e pedidos
1. No painel **Sistema de Arquivos**, abra `src/teste/teste_dados.tscn`.
2. Aperte **F6** (executar a cena atual).

## Jogar no navegador (jeito mais fácil)
1. No Godot, abra **Projeto > Exportar…** e confira se o preset **Web** existe e está como **Executável**.
2. Feche a janela.
3. No canto superior direito, clique no ícone de **execução remota** e escolha a opção Web.

Não precisa de terminal.

## Fazer o Godot ignorar a pasta `export`
Faça uma vez. Repita se a pasta `export` for apagada.

1. No Explorador de Arquivos, abra a pasta do projeto e depois a pasta `export`.
2. Abra o **Bloco de Notas** e deixe o texto vazio.
3. Clique em **Arquivo > Salvar como** e escolha a pasta `export`.
4. Em **Tipo**, escolha **Todos os arquivos**.
5. Em **Nome**, digite `.gdignore` (com o ponto no começo) e salve.

Para conferir: no Explorador, ative **Exibir > Mostrar > Extensões de nomes de arquivos**. O nome deve ser `.gdignore`, sem `.txt`.

## Exportar para Web
1. No Godot, **Projeto > Exportar…**, preset **Web**.
2. **Exportar Projeto…**, pasta `export/web`, nome `index.html`. O preset salvo no repositório ainda aponta para `moda-maker.html`: troque o nome ao exportar.

Não abra o `index.html` com duplo clique: dá o erro "Failed to fetch".

## Opcional: servidor local com terminal
Use só se precisar. Requer Python instalado.

1. No Explorador, abra a pasta do projeto.
2. Clique com o botão direito num espaço vazio e escolha **Abrir no Terminal**.
3. Digite o comando abaixo e aperte **Enter**:

```
python -m http.server 8000 -d export/web
```

4. Deu certo se aparecer `Serving HTTP`. Deixe a janela aberta.
5. No navegador, acesse `http://localhost:8000`.
6. Para parar, volte ao terminal e aperte **Ctrl+C**.

Se `python` não funcionar, tente `py` no lugar. Se continuar, use o jeito mais fácil.
