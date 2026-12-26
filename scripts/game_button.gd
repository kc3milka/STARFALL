extends TextureButton

func _on_pressed() -> void:
	$AudioStreamPlayer.play()
	scale = Vector2(0.1,0.1)
	await get_tree().create_timer(0.1).timeout
	scale = Vector2(0.15,0.15)
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://scenes/main_scene.tscn")
	
