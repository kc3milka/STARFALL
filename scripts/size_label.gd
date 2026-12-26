extends Label
func _process(float):
	set_text("+10% size \n cost: " + str(Global.size_cost))
	if Global.size_cost > 5:
		$".".set_text("MAX")
	if Global.size_cost > 1:
		var star = get_node("../../size_constellation/size" + str(Global.size_cost-1))
		for i in range(Global.size_cost-1):
			star = get_node("../../size_constellation/size" + str(i+1))
			star.visible = true
