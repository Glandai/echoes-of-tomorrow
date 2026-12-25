extends Node
# Un essai du jeu installé, sans écran : le village vit, le réseau donne un code d'invitation, et le jeu se ferme proprement.
# essai=seul : sans réseau. essai=reseau : avec. essai=attend, essai=coupe : pour chercher pourquoi une fermeture se passe mal.
func _ready() -> void:
	var w = get_parent(); var mode := "reseau"
	for a in OS.get_cmdline_user_args(): if a.begins_with("essai="): mode = a.substr(6)
	for i in 240: await get_tree().process_frame
	print("ESSAI habitants ", w.get_node("people").folk.size())
	if mode != "seul":
		Net.it.open(); var t := 0.0
		while t < 30.0 and Net.it.code == "":
			await get_tree().create_timer(0.25).timeout; t += 0.25
		print("ESSAI code de ", Net.it.code.length(), " lettres"); Net.it.stop()
	if mode == "attend": await get_tree().create_timer(5.0).timeout
	print("ESSAI fini")
	if mode == "coupe": OS.kill(OS.get_process_id())
	get_tree().quit()
