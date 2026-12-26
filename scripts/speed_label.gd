extends Label

func _process(float):
	set_text("+50 speed \n cost: " + str(Global.speed_cost))
	if Global.speed == 500:
		set_text("MAX")
	if Global.speed_cost > 1:
		var star = get_node("../../speed_constellation/speed" + str(Global.speed_cost-1))
		for i in range(Global.speed_cost-1):
			star = get_node("../../speed_constellation/speed" + str(i+1))
			star.visible = true
