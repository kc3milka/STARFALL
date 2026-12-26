extends CharacterBody2D

func _physics_process(delta: float) -> void:
	scale = Vector2(Global.size, Global.size)
	$AnimatedSprite2D.speed_scale = Global.speed/150
	position.y = 550 - Global.size*20
	if Input.is_action_pressed("left") and position.x >= 10:
		position.x -= Global.speed*delta
		$AnimatedSprite2D.play("walk")
		$AnimatedSprite2D.flip_h = true
	elif Input.is_action_pressed("right") and position.x <= 1140:
		position.x += Global.speed*delta
		$AnimatedSprite2D.play("walk")
		$AnimatedSprite2D.flip_h = false
	else:
		position.y += 25
		$AnimatedSprite2D.play("default")
		scale -= scale*0.25
	move_and_slide()
	

	
