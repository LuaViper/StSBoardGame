class_name GameplayLoop

func update()->void:
	print("!!")
	Globals.game_action_manager.update()
	# PlayerActionManager will return immediately if GameActionManager isn't empty
	Globals.player_action_manager.update()
	
