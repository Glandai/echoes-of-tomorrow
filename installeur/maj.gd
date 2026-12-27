extends Node
# Le jeu installé se croit vieux, et va chercher l'installeur donné par maj.ps1 sur cette machine.
func _ready() -> void:
	Fresh.version = "0.0.1"; Fresh.page = "http://127.0.0.1:8123/page.json"; Fresh.shelf = "http://127.0.0.1:8123/"
	var t = get_parent().ui.title; t.begin(); await get_tree().create_timer(3.0).timeout
	await t.fresh.look(); print("MAJ vue ", t.fresh.state, " ", t.fresh.tag); t.fresh.press(); await get_tree().create_timer(60.0).timeout; print("MAJ rate ", t.fresh.state); get_tree().quit(1)
