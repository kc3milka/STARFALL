extends Label
func _process(float):
	set_text("+25% stars \n cost: " + str(Global.stars_cost))
	if Global.stars_cost > 6:
		set_text("MAX")
	if Global.stars_cost > 1:
		var star = get_node("../../stars_constellation/stars" + str(Global.stars_cost-1))
		for i in range(Global.stars_cost-1):
			star = get_node("../../stars_constellation/stars" + str(i+1))
			star.visible = true
		
