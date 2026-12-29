# 04 · Dados e salvamento

As classes abaixo estão implementadas em `src/data/`. Os campos ainda podem mudar.

## DadosPeca
| Campo | Tipo | Observação |
|---|---|---|
| `id` | String | `<regiao>/<tipo>/<nome>`. Não muda depois de salvo |
| `nome_chave` | String | Chave de tradução |
| `regiao` | StringName | Ex.: `&"asia"` |
| `tipo` | enum | superior, inferior, casaco, calcado, acessorio |
| `subtipo` | StringName | camisa, saia, calca, short etc. Usado nos pedidos |
| `camada` | enum | Ver ordem em [05](05-pipeline-de-arte.md) |
| `caminho_arte` | String | Caminho do WebP |
| `caminho_icone` | String | Ícone da grade |
| `textura` | String | ID da textura padrão. Vazio = lisa |
| `descricao_chave` | String | Contexto cultural |
| `fonte_cultural` | String | Fontes da pesquisa |
| `preco_fama` | int | 0 se vier desbloqueada |
| `desbloqueada_inicial` | bool | Peças do começo |

## DadosConjunto (botão Completo)
`id`, `nome_chave`, `superior_id`, `inferior_id`.

## DadosTextura
`id`, `nome_chave`, `regiao`, `caminho_imagem`, `fonte_cultural`.

## DadosPedido
| Campo | Tipo | Observação |
|---|---|---|
| `id` | String | |
| `tipo` | enum | principal ou secundario |
| `regiao` | StringName | Região onde o ícone aparece |
| `fala_chave` | String | Fala do cliente |
| `requisitos` | Array[Requisito] | Todos precisam ser cumpridos |
| `recompensa_fama` | int | |
| `libera_apos` | Array[String] | Pedidos que precisam estar concluídos |

## Requisito
`descricao_chave` é o texto do item no checklist. Campos opcionais (vazio, ou `tipo` = -1, é ignorado): `tipo`, `subtipo`, `regiao`, `cor`, `textura`, `regiao_textura`. Os campos preenchidos de um requisito valem para a mesma peça. Requisitos diferentes podem ser cumpridos por peças diferentes. Uma mesma peça pode cumprir mais de um requisito.

## Save **[PROPOSTA, ainda não implementado]**
Hoje o código trata `cor` como um nome (`StringName`, ex.: `amarelo`). O exemplo abaixo usa hexadecimal. Formato final: **[A DEFINIR]**.

O progresso fica em um arquivo JSON em `user://`. Na Web, o Godot guarda `user://` no IndexedDB do navegador.

```json
{
  "versao": 1,
  "idioma": "pt_BR",
  "fama": 120,
  "pecas_desbloqueadas": ["asia/superior/camisa_lisa_01", "america_latina/inferior/saia_longa_01"],
  "pedidos_concluidos": ["principal_asia"],
  "personagem": { "pele": "#D9B8A0", "olhos": "olhos_03", "boca": "boca_01" },
  "looks": [
    { "id": "look_001", "camadas": { "superior": { "peca_id": "asia/superior/camisa_lisa_01", "cor": "#C2412F", "textura": "listras_01" } } }
  ]
}
```

Regras:
- Campo `versao` obrigatório. Ao mudar o formato, escreva uma migração da versão anterior.
- Um look guarda **IDs e escolhas**, nunca imagem.
- Ao carregar, ignore IDs que não existem mais. Não falhe.
- Salve ao concluir pedido, ao comprar e ao guardar look. Não só ao sair.
- Se o arquivo estiver corrompido, não apague: renomeie e comece um novo.

Exemplo de gravação:

```gdscript
func salvar_jogo(dados: Dictionary) -> void:
    var f := FileAccess.open("user://save.json", FileAccess.WRITE)
    f.store_string(JSON.stringify(dados))
```

## Limites do salvamento no navegador
Conforme a documentação do Godot para Web:
- O jogador precisa permitir cookies (IndexedDB) para o `user://` persistir.
- Aba anônima ou privada não persiste.
- Se o jogo roda em iframe (como no itch.io), cookies de terceiros também precisam estar permitidos.
- O navegador pode apagar dados se faltar espaço.
- `OS.is_userfs_persistent()` indica se o salvamento persiste, mas pode dar falso positivo. Use para avisar o jogador, sem confiar cegamente.

## Backup do save **[A CONFIRMAR]**
- **Exportar arquivo:** baixa o JSON (no navegador, `JavaScriptBridge.download_buffer`). No celular, o jogador guarda o arquivo.
- **Importar arquivo:** lê o JSON e valida a versão.
- **Código de save (opcional):** JSON em base64, para copiar e colar.

## Foto
Capturar o viewport, converter para PNG e baixar:

```gdscript
var img := get_viewport().get_texture().get_image()
var bytes := img.save_png_to_buffer()
JavaScriptBridge.download_buffer(bytes, "look.png", "image/png")  # só na Web
```
Em Android e iOS, o caminho de salvamento precisa ser tratado separadamente. **[A DEFINIR]**
