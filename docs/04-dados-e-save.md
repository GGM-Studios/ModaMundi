# 04 · Dados e salvamento

## ItemData (peça) **[PROPOSTA]**
| Campo | Tipo | Observação |
|---|---|---|
| `id` | String | Único, ex.: `asia_top_01` |
| `regiao` | enum | As 6 regiões |
| `tipo` | enum | Superior, inferior, look completo, sapato, acessório, e as peças do personagem |
| `camada` | enum | Ver ordem em [05](05-pipeline-de-arte.md) |
| `texture_path` | String | Caminho do WebP |
| `icon_path` | String | Ícone da grade |
| `formas` | Array | Variantes (arquivos), se houver |
| `nome_key` | String | Chave de tradução |
| `descricao_key` | String | Contexto cultural (chave) |
| `fontes` | String | Fontes da pesquisa cultural |
| `preco_fama` | int | 0 se vier desbloqueada |
| `desbloqueada_inicial` | bool | Peças do começo |

## RequestData (pedido) **[PROPOSTA]**
| Campo | Tipo | Observação |
|---|---|---|
| `id` | String | |
| `tipo` | enum | Principal ou secundário |
| `regiao` | enum | Região onde o ícone aparece |
| `dialogo_key` | String | Fala do cliente |
| `requisitos` | Array | Coleção, tipo de peça, cor, textura |
| `recompensa_fama` | int | |
| `libera_apos` | Array | Pedidos que precisam estar concluídos |

## Save
O progresso fica em um arquivo JSON em `user://`. Na Web, o Godot guarda `user://` no IndexedDB do navegador.

```json
{
  "versao": 1,
  "idioma": "pt_BR",
  "fama": 120,
  "pecas_desbloqueadas": ["asia_top_01", "latam_skirt_02"],
  "pedidos_concluidos": ["main_asia"],
  "personagem": { "pele": "#D9B8A0", "olhos": "olhos_03", "boca": "boca_01" },
  "looks": [
    { "id": "look_001", "camadas": { "superior": { "item_id": "asia_top_01", "cor": "#C2412F", "textura": "tex_01", "forma": 0 } } }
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
func save_game(data: Dictionary) -> void:
    var f := FileAccess.open("user://save.json", FileAccess.WRITE)
    f.store_string(JSON.stringify(data))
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
