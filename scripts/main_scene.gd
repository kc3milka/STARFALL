extends Node2D
@onready var star = preload("res://scenes/star.tscn")

func spawn_star():
	
	var new_star = star.instantiate()
	new_star.position.x = randi_range(150,1200)
	new_star.position.y = position.y
	new_star.star_collected.connect(_on_star_collected)
	get_parent().add_child(new_star)

func _on_timer_timeout() -> void:
	$Timer.set_wait_time(Global.stars)
	spawn_star()

func _on_star_collected():
	Global.score += 1
