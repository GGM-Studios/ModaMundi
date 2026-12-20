# 06 · Exportação e hospedagem

Confirme nas documentações oficiais antes de decidir. Limites mudam.

## Web **[DECIDIDO como principal]**
- Godot 4 exporta para Web só com o renderer **Compatibility** (WebGL 2.0). Forward+ e Mobile não rodam na Web.
- Exporte **sem suporte a threads**. É o padrão desde o Godot 4.3 e é compatível com itch.io, sem exigir cabeçalhos especiais de isolamento entre origens.
- Nome do arquivo principal: `index.html`.
- Não renomeie os arquivos exportados depois da exportação, porque o Godot espera os nomes originais.
- Para testar, sirva a pasta por HTTP (por exemplo, o botão de execução do editor ou um servidor local). Abrir o `.html` direto no disco não funciona.
- Recursos como a área de transferência só funcionam em HTTPS.
- O navegador pausa o jogo quando a aba não está ativa.
- Se usar compressão de textura VRAM, ative a opção para as plataformas de destino. **[A TESTAR]** Arte 2D com traço fino pode perder qualidade.
- Safari tem mais problemas com WebGL 2.0 do que Chrome e Firefox. Teste cedo.

## Hospedagem
Escolha uma como principal e use as outras como espelho **[A DECIDIR]**.

| Opção | Pontos de atenção |
|---|---|
| **Cloudflare Pages** | Cada arquivo do site tem limite de **25 MiB** (plano gratuito, confira a documentação atual). O `.wasm` e o `.pck` do Godot podem passar disso. Meça o export antes de escolher. Arquivos maiores podem ir para o R2. |
| **Vercel** | **[A CONFIRMAR]** limites atuais de arquivo e de banda do plano gratuito. |
| **itch.io** | Roda o HTML5 dentro de um iframe, então cookies de terceiros bloqueados podem impedir o save. Bom para divulgação. **[A CONFIRMAR]** limites de tamanho do envio. |

Passo a passo mínimo **[PROPOSTA]**:
1. Exportar para `export/web/` com nome `index.html`.
2. Conferir o tamanho de cada arquivo.
3. Subir para a hospedagem.
4. Testar no celular, no navegador, em aba normal.
5. Testar salvar, fechar e reabrir.

## Android **[se der]**
- Exportação exige configurar o SDK do Android, o JDK e uma chave de assinatura no Godot. Siga a documentação oficial.
- Caminho de salvamento de fotos precisa ser tratado.
- Alternativa mais barata: abrir o jogo web no celular e "adicionar à tela inicial".

## iOS **[se der]**
- Exige Mac, Xcode e conta de desenvolvedor da Apple.
- Alternativa: o jogo Web já roda no Safari do iPhone, com ressalvas de WebGL.
- Deixe para o fim do cronograma e só se o resto estiver estável.

## Progressive Web App
O Godot oferece opção de exportar como PWA, que ajuda a "instalar" o jogo pela tela inicial. **[A TESTAR]** como opção barata para Android e iOS.

## Áudio
Desde o Godot 4.3, o áudio na Web usa a Web Audio API. Alguns efeitos de áudio não são suportados. Teste cedo se usar efeitos.

## Checklist antes de publicar
- [ ] Export em `index.html`, sem renomear.
- [ ] Tamanho de cada arquivo dentro do limite da hospedagem.
- [ ] Testado em celular, em aba normal.
- [ ] Salvar, fechar e reabrir funciona.
- [ ] Idioma pt_BR e en funcionam.
- [ ] Créditos e licenças no jogo.
