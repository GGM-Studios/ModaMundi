class_name BibliotecaDados
extends RefCounted
# Carrega os Resources de data/, incluindo subpastas. Retorna { id: Resource }.


static func carregar(pasta: String) -> Dictionary:
	var resultado := {}
	_ler_pasta("res://data".path_join(pasta), resultado)
	return resultado


static func _ler_pasta(pasta: String, resultado: Dictionary) -> void:
	# list_directory funciona no build exportado. Subpastas terminam em "/".
	for nome in ResourceLoader.list_directory(pasta):
		var caminho := pasta.path_join(nome)
		if nome.ends_with("/"):
			_ler_pasta(caminho.trim_suffix("/"), resultado)
		elif nome.ends_with(".tres") or nome.ends_with(".res"):
			var recurso := load(caminho)
			if recurso == null or recurso.id == "" or resultado.has(recurso.id):
				push_error("Recurso inválido ou id repetido: " + caminho)
			else:
				resultado[recurso.id] = recurso
