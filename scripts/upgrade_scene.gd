extends Node2D

func _on_speed_button_pressed() -> void:
	$speed_button/AudioStreamPlayer.play()
	$speed_button.scale = Vector2(0.8,0.8)
	await get_tree().create_timer(0.1).timeout
	$speed_button.scale = Vector2(1,1)
	if Global.score >= Global.speed_cost and Global.speed < 500:
		Global.score -= Global.speed_cost
		Global.speed_cost += 1
		Global.speed += 50
	if Global.speed_cost == 8:
		$AudioStreamPlayer.play()
		for star in %speed_constellation.get_children():
			star_shine(star, 0.05, 0.01)
			await get_tree().create_timer(0.1).timeout


func _on_size_button_pressed() -> void:
	$size_button/AudioStreamPlayer.play()
	$size_button.scale = Vector2(0.8,0.8)
	await get_tree().create_timer(0.1).timeout
	$size_button.scale = Vector2(1,1)
	if Global.score >= Global.size_cost and Global.size < 1.5:
		Global.score -= Global.size_cost
		Global.size_cost += 1
		Global.size += 0.1
	if Global.size_cost == 6:
		$AudioStreamPlayer.play()
		for star in %size_constellation.get_children():
			star_shine(star, 0.125, 0.01)
			await get_tree().create_timer(0.1).timeout

func _on_stars_button_pressed() -> void:
	$stars_button/AudioStreamPlayer.play()
	$stars_button.scale = Vector2(0.8,0.8)
	await get_tree().create_timer(0.1).timeout
	$stars_button.scale = Vector2(1,1)
	if Global.score >= Global.stars_cost and Global.stars > 0.5:
		Global.score -= Global.stars_cost
		Global.stars_cost += 1
		Global.stars -= 0.1
	if Global.stars_cost == 7:
		$AudioStreamPlayer.play()
		for star in %stars_constellation.get_children():
			star_shine(star, 0.125, 0.01)
			await get_tree().create_timer(0.1).timeout
	
func star_shine(star, scale, amount):
	for i in range(10):
		star.set_scale(Vector2(scale+amount,scale+amount))
		scale += amount
		await get_tree().create_timer(0.005).timeout
		if not is_instance_valid(self) or not is_inside_tree():
			return
	for i in range(10):
		star.set_scale(Vector2(scale-amount,scale-amount))
		scale -= amount
		await get_tree().create_timer(0.005).timeout
		if not is_instance_valid(self) or not is_inside_tree():
			return

#for i in range(10):
		#star.set_scale(Vector2(Global.scale+0.01,Global.scale+0.01))
		#Global.scale += 0.01
		#await get_tree().create_timer(0.005).timeout
#for i in range(10):
		#star.set_scale(Vector2(Global.scale-0.01,Global.scale-0.01))
		#Global.scale -= 0.01
		#await get_tree().create_timer(0.005).timeout
