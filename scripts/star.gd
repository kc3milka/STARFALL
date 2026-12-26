extends Area2D
signal star_collected
func _physics_process(delta: float) -> void:
	rotation += 5*delta
	position.x -= 60*delta
	position.y += 180*delta
	if position.y >= 700:
		queue_free()

func _on_body_entered(body) -> void:
	if body.name == "player":
		$AudioStreamPlayer.play()
		$CollisionShape2D.set_deferred("disabled", true)
		visible = false
		star_collected.emit()
		await get_tree().create_timer(1).timeout
		queue_free()
