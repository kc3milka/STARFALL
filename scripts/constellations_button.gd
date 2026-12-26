extends TextureButton

func _on_pressed() -> void:
	$AudioStreamPlayer.play()
	scale = Vector2(0.8,0.8)
	await get_tree().create_timer(0.1).timeout
	scale = Vector2(1,1)
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://scenes/upgrade_scene.tscn")
