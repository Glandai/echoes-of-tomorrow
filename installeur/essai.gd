extends Node
# Un essai du jeu installé, sans écran : le village vit, et le réseau donne un code d'invitation.
func _ready() -> void:
	var w = get_parent()
	for i in 240: await get_tree().process_frame
	print("ESSAI habitants ", w.get_node("people").folk.size())
	Net.it.open(); var t := 0.0
	while t < 30.0 and Net.it.code == "":
		await get_tree().create_timer(0.25).timeout; t += 0.25
	print("ESSAI code de ", Net.it.code.length(), " lettres"); Net.it.stop(); print("ESSAI fini"); get_tree().quit()
