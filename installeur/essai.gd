extends Node
# Un essai du jeu installé : le village vit, le réseau donne un code d'invitation, et le jeu se ferme proprement.
# essai=seul : sans réseau. essai=reseau : avec. essai=image : avec une fenêtre, et une petite image écrite dans le journal.
func _ready() -> void:
	var w = get_parent(); var mode := "seul"
	for a in OS.get_cmdline_user_args(): if a.begins_with("essai="): mode = a.substr(6)
	for i in (25 if mode == "image" else 240): await get_tree().process_frame
	print("ESSAI habitants ", w.get_node("people").folk.size())
	if mode == "reseau":
		Net.it.open(); var t := 0.0
		while t < 30.0 and Net.it.code == "":
			await get_tree().create_timer(0.25).timeout; t += 0.25
		print("ESSAI code de ", Net.it.code.length(), " lettres"); Net.it.stop()
	if mode == "image":
		await RenderingServer.frame_post_draw; var i := get_viewport().get_texture().get_image(); i.convert(Image.FORMAT_RGB8); i.resize(320, 180, Image.INTERPOLATE_LANCZOS)
		print("ESSAI carte ", RenderingServer.get_video_adapter_name(), " / ", RenderingServer.get_current_rendering_driver_name()); print("ESSAI image ", Marshalls.raw_to_base64(i.save_webp_to_buffer(true, 0.6)))
	print("ESSAI fini"); get_tree().quit()
